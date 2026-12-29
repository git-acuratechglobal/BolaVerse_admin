import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bola_verse/dataconnect_generated/generated.dart';

/// Same Firebase project as the app. Web app keys are the defaults below.
FirebaseOptions get firebaseOptions {
  const webKey = String.fromEnvironment('FB_API_KEY',
      defaultValue: 'AIzaSyCbNN0Ub6U2Q3cmgVnabheD7eZdjSkDXnU');
  const webApp = String.fromEnvironment('FB_APP_ID',
      defaultValue: '1:16186890173:web:e00db9dc56fbac2344e4d4');
  final android = defaultTargetPlatform == TargetPlatform.android && !kIsWeb;
  return FirebaseOptions(
    apiKey: android ? 'AIzaSyD5o1cmI1EXkAOO4fyy5trWPELSeha65N4' : webKey,
    appId: android ? '1:16186890173:android:9765653d2225f43b44e4d4' : webApp,
    messagingSenderId: '16186890173',
    projectId: 'bolaverse1',
    storageBucket: 'bolaverse1.firebasestorage.app',
    authDomain: 'bolaverse1.firebaseapp.com',
  );
}

BolaverseConnector get db => BolaverseConnector.instance;

final competitionsProvider = FutureProvider((ref) async =>
    (await db.listAllCompetitions().execute()).data.competitions);

final matchdaysProvider = FutureProvider.family<List<String>, String>((ref, id) async {
  final r = await db.listMatchdaysByCompetition(competitionId: id).execute();
  return r.data.matches.map((m) => m.matchday).whereType<String>().toSet().toList();
});

final matchesProvider = FutureProvider.family((ref, ({String competitionId, String matchday}) a) async =>
    (await db
            .listMatchesByCompetitionAndMatchday(competitionId: a.competitionId, matchday: a.matchday)
            .execute())
        .data
        .matches);

typedef LiveLeagueSummary = ({
  String name,
  String id,
  String type,
  String competition,
  String creator,
  String? avatarKey,
  int? max,
  int members,
});

final liveLeaguesProvider = FutureProvider.autoDispose<List<LiveLeagueSummary>>((ref) async {
  final public = (await db.listPublicLeagues().limit(1000).execute()).data.leagues;
  final private = (await db.searchPrivateLeagues(term: '%').limit(1000).execute()).data.leagues;
  final list = <LiveLeagueSummary>[
    for (final l in public)
      (
        name: l.name,
        id: l.id,
        type: l.isGlobal ? 'Global' : 'Public',
        competition: l.competition?.name ?? '-',
        creator: l.creator?.username ?? '-',
        avatarKey: l.avatarKey,
        max: l.maxMembers,
        members: l.leagueMemberships_on_league.firstOrNull?.count_ ?? 0,
      ),
    for (final l in private)
      (
        name: l.name,
        id: l.id,
        type: 'Private',
        competition: l.competition?.name ?? '-',
        creator: l.creator?.username ?? '-',
        avatarKey: l.avatarKey,
        max: l.maxMembers,
        members: l.leagueMemberships_on_league.firstOrNull?.count_ ?? 0,
      ),
  ];
  list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  return list;
});

/// Real-time match update streamed from Firestore `liveMatches`, mirroring
/// the mobile app's `MatchPatchesNotifier`.
class LiveMatchPatch {
  const LiveMatchPatch({
    required this.id,
    required this.status,
    this.homeScore,
    this.awayScore,
    this.minute,
  });

  final String id;
  final String status;
  final int? homeScore;
  final int? awayScore;
  final int? minute;

  static LiveMatchPatch? tryFromFirestore(String id, Map<String, dynamic> data) {
    final status = data['status'];
    if (status is! String) return null;
    return LiveMatchPatch(
      id: id,
      status: status,
      homeScore: (data['homeScore'] as num?)?.toInt(),
      awayScore: (data['awayScore'] as num?)?.toInt(),
      minute: (data['minute'] as num?)?.toInt(),
    );
  }
}

final liveMatchPatchesProvider = StreamProvider.autoDispose<Map<String, LiveMatchPatch>>((ref) {
  return FirebaseFirestore.instance.collection('liveMatches').snapshots().map((snap) {
    final map = <String, LiveMatchPatch>{};
    for (final doc in snap.docs) {
      final patch = LiveMatchPatch.tryFromFirestore(doc.id, doc.data());
      if (patch != null) map[doc.id] = patch;
    }
    return map;
  });
});

final liveUserCountProvider = FutureProvider.autoDispose<int>((ref) async {
  final u = (await db.getUserCount().execute()).data.users;
  return u.isEmpty ? 0 : u.first.count_;
});

final liveOverviewPlayersProvider = FutureProvider.autoDispose((ref) async {
  final users = (await db.searchUsersByUsername(likePrefix: '%').execute()).data.users;
  final take = users.take(5).toList();
  return [
    for (final u in take)
      (
        uid: u.uid,
        username: u.username,
        displayName: u.displayName ?? u.username,
        photoUrl: u.profilePictureUrl ?? '',
      ),
  ];
});

final liveMatchDetailProvider = FutureProvider.family.autoDispose((ref, String matchId) async {
  return (await db.getMatch(matchId: matchId).execute()).data.match;
});
