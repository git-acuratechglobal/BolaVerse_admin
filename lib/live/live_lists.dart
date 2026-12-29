import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:bola_verse/core/theme/app_theme.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_common.dart';
import 'package:bola_verse/features/admin/presentation/widgets/admin_stat_card.dart';
import 'package:bola_verse/live/live_assets.dart';
import 'package:bola_verse/live/live_data.dart';

/// Real data needs a Firebase sign-in; the static password alone has none.
const _signInHint =
    'Real data needs the Firebase admin password. Log out and sign in with it.';

/// Optional Cloud Function endpoint exposing `AdminGetAllUsers` (email, dob,
/// createdAt, etc.) to authenticated admin accounts.
const _adminListUsersUrl =
    'https://us-east4-bolaverse1.cloudfunctions.net/adminListUsersHttp';

final _usersProvider = FutureProvider.autoDispose((ref) async {
  final total = (await db.getUserCount().execute()).data.users;

  // Prefer the admin Cloud Function when deployed (includes email, dob, createdAt).
  try {
    final token = await FirebaseAuth.instance.currentUser?.getIdToken();
    if (token != null) {
      final resp = await http
          .get(
            Uri.parse(_adminListUsersUrl),
            headers: {'Authorization': 'Bearer $token'},
          )
          .timeout(const Duration(seconds: 10));
      if (resp.statusCode == 200) {
        final decoded = jsonDecode(resp.body);
        final list = decoded is List
            ? decoded
            : (decoded is Map ? (decoded['users'] as List? ?? const []) : const []);
        final rows = <_UserRow>[
          for (final item in list)
            if (item is Map)
              (
                username: (item['username'] ?? item['uid'] ?? '').toString(),
                uid: (item['uid'] ?? '').toString(),
                photoUrl: (item['profilePictureUrl'] ?? '').toString(),
                displayName: (item['displayName'] ?? '').toString(),
                email: (item['email'] ?? '').toString(),
                dob: (item['dob'] ?? '').toString(),
                createdAt: (item['createdAt'] ?? '').toString(),
                source: 'Admin API',
              ),
        ]..sort(
            (a, b) => a.username.toLowerCase().compareTo(b.username.toLowerCase()),
          );
        if (rows.isNotEmpty) {
          return (
            total: total.isEmpty ? rows.length : total.first.count_,
            rows: rows,
          );
        }
      }
    }
  } catch (_) {
    // Fall back to client Data Connect + Firestore when the Cloud Function isn't deployed yet.
  }

  // Fallback primary source: Data Connect (matches the mobile app).
  final dcUsers =
      (await db.searchUsersByUsername(likePrefix: '%').execute()).data.users;
  final byUid = <String, _UserRow>{
    for (final u in dcUsers)
      u.uid: (
        username: u.username,
        uid: u.uid,
        photoUrl: u.profilePictureUrl ?? '',
        displayName: u.displayName ?? '',
        email: '',
        dob: '',
        createdAt: '',
        source: 'Data Connect',
      ),
  };

  // Secondary enrichment/fallback: Firestore `chatUsers` public cache.
  try {
    final docs =
        (await FirebaseFirestore.instance.collection('chatUsers').get()).docs;
    for (final d in docs) {
      final data = d.data();
      final existing = byUid[d.id];
      final photo = (data['profilePictureUrl'] ?? '').toString();
      final displayName = (data['displayName'] ?? '').toString();
      final email = (data['email'] ?? '').toString();
      final dob = (data['dob'] ?? '').toString();
      if (existing != null) {
        byUid[d.id] = (
          username: existing.username,
          uid: existing.uid,
          photoUrl: existing.photoUrl.isNotEmpty ? existing.photoUrl : photo,
          displayName: existing.displayName.isNotEmpty
              ? existing.displayName
              : displayName,
          email: email,
          dob: dob,
          createdAt: existing.createdAt,
          source: 'Data Connect',
        );
      } else {
        byUid[d.id] = (
          username: (data['username'] ?? d.id).toString(),
          uid: d.id,
          photoUrl: photo,
          displayName: displayName,
          email: email,
          dob: dob,
          createdAt: '',
          source: 'Firestore',
        );
      }
    }
  } catch (_) {
    // Keep Data Connect rows even if Firestore chatUsers is unavailable.
  }

  final rows = byUid.values.toList()
    ..sort(
      (a, b) => a.username.toLowerCase().compareTo(b.username.toLowerCase()),
    );
  return (total: total.isEmpty ? 0 : total.first.count_, rows: rows);
});

final userProfileProvider = FutureProvider.family.autoDispose((
  ref,
  String uid,
) async {
  return (await db.getUserProfile(uid: uid).execute()).data.user;
});

typedef _UserRow = ({
  String username,
  String uid,
  String photoUrl,
  String displayName,
  String email,
  String dob,
  String createdAt,
  String source,
});

const _white = TextStyle(color: AppColors.textPrimary, fontSize: 13);
const _grey = TextStyle(color: AppColors.textSecondary, fontSize: 13);

class LiveUsersSection extends ConsumerStatefulWidget {
  const LiveUsersSection({super.key});

  @override
  ConsumerState<LiveUsersSection> createState() => _LiveUsersSectionState();
}

class _LiveUsersSectionState extends ConsumerState<LiveUsersSection> {
  _UserRow? _selectedUser;

  @override
  Widget build(BuildContext context) {
    if (FirebaseAuth.instance.currentUser == null) {
      return const _SignInHintCard();
    }
    if (_selectedUser != null) {
      return _UserDetailsScreen(
        user: _selectedUser!,
        onBack: () => setState(() => _selectedUser = null),
      );
    }
    return ref
        .watch(_usersProvider)
        .when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) =>
              Center(child: SelectableText('Could not load users: $e')),
          data: (d) => _Page<_UserRow>(
            heading: 'User Management',
            intro: '${d.total} registered players',
            cardTitle: 'Registered Users',
            hint: 'Search username, name, email or ID',
            all: d.rows,
            matches: (u, q) =>
                '${u.username} ${u.displayName} ${u.email} ${u.uid}'
                    .toLowerCase()
                    .contains(q),
            header: const [
              AdminTableHeaderCell('User', flex: 3),
              AdminTableHeaderCell('Nationality', flex: 2),
              AdminTableHeaderCell('Global Rank', width: 120),
              AdminTableHeaderCell('XP', width: 100),
              AdminTableHeaderCell('Profile', width: 110),
            ],
            onRowTap: (u) => setState(() => _selectedUser = u),
            row: (u) => [
              Expanded(
                flex: 3,
                child: Row(
                  children: [
                    UserAvatarBadge(
                      name: u.username,
                      photoUrl: u.photoUrl,
                      radius: 17,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            u.displayName.isNotEmpty
                                ? u.displayName
                                : u.username,
                            overflow: TextOverflow.ellipsis,
                            style: _white.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            u.email.isNotEmpty
                                ? '@${u.username} • ${u.email}'
                                : '@${u.username}',
                            overflow: TextOverflow.ellipsis,
                            style: _grey,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(flex: 2, child: _UserNationalityCell(uid: u.uid)),
              SizedBox(width: 120, child: _UserRankCell(uid: u.uid)),
              SizedBox(width: 100, child: _UserXpCell(uid: u.uid)),
              SizedBox(
                width: 110,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => setState(() => _selectedUser = u),
                    icon: const Icon(
                      Icons.open_in_new_rounded,
                      size: 15,
                      color: AppColors.accent,
                    ),
                    label: const Text(
                      'Details',
                      style: TextStyle(color: AppColors.accent, fontSize: 12.5),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
  }
}

typedef _League = LiveLeagueSummary;

class LiveLeaguesSection extends ConsumerStatefulWidget {
  const LiveLeaguesSection({super.key});

  @override
  ConsumerState<LiveLeaguesSection> createState() => _LiveLeaguesState();
}

class _LiveLeaguesState extends ConsumerState<LiveLeaguesSection> {
  String type = 'All';

  @override
  Widget build(BuildContext context) {
    if (FirebaseAuth.instance.currentUser == null) {
      return const _SignInHintCard();
    }
    return ref
        .watch(liveLeaguesProvider)
        .when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) =>
              Center(child: SelectableText('Could not load leagues: $e')),
          data: (all) => _Page<_League>(
            heading: 'Leagues & Tournaments',
            intro:
                '${all.length} leagues across Public, Private and Global (challenges not included).',
            cardTitle: 'All leagues',
            hint: 'Search league or competition',
            filter: Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.backgroundInput,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.border),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: type,
                  dropdownColor: AppColors.backgroundCard,
                  icon: const Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: AppColors.textSecondary,
                  ),
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  items: [
                    for (final t in const [
                      'All',
                      'Public',
                      'Private',
                      'Global',
                    ])
                      DropdownMenuItem(value: t, child: Text(t)),
                  ],
                  onChanged: (v) => setState(() => type = v!),
                ),
              ),
            ),
            all: [
              for (final l in all)
                if (type == 'All' || l.type == type) l,
            ],
            matches: (l, q) => '${l.name} ${l.competition} ${l.creator} ${l.id}'
                .toLowerCase()
                .contains(q),
            header: const [
              AdminTableHeaderCell('League Name', flex: 3),
              AdminTableHeaderCell('Type', width: 120),
              AdminTableHeaderCell('Competition', flex: 3),
              AdminTableHeaderCell('Creator', flex: 2),
              AdminTableHeaderCell('Enrolled Users', flex: 2),
              AdminTableHeaderCell('Created', flex: 2),
            ],
            row: (l) => [
              Expanded(
                flex: 3,
                child: Row(
                  children: [
                    LeagueLogoBadge(avatarKey: l.avatarKey, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l.name,
                            overflow: TextOverflow.ellipsis,
                            style: _white,
                          ),
                          // League ID, needed on the Team ranking page.
                          SelectableText(
                            l.id,
                            maxLines: 1,
                            style: const TextStyle(
                              color: AppColors.accent,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 120,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: AdminStatusPill(l.type),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  l.competition,
                  overflow: TextOverflow.ellipsis,
                  style: _white,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  l.creator,
                  overflow: TextOverflow.ellipsis,
                  style: _grey,
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.only(right: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${l.members} / ${l.max ?? '-'}', style: _white),
                      if ((l.max ?? 0) > 0) ...[
                        const SizedBox(height: 5),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: (l.members / l.max!).clamp(0.0, 1.0),
                            color: AppColors.accent,
                            backgroundColor: AppColors.border,
                            minHeight: 5,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const Expanded(flex: 2, child: Text('-', style: _grey)),
            ],
          ),
        );
  }
}

/// The original admin table layout, 50 rows per page.
class _Page<T> extends StatefulWidget {
  const _Page({
    required this.heading,
    required this.intro,
    required this.cardTitle,
    required this.hint,
    required this.all,
    required this.matches,
    required this.header,
    required this.row,
    this.filter,
    this.onRowTap,
  });

  final String heading, intro, cardTitle, hint;
  final List<T> all;
  final bool Function(T, String) matches;
  final List<Widget> header;
  final List<Widget> Function(T) row;
  final Widget? filter;
  final ValueChanged<T>? onRowTap;

  @override
  State<_Page<T>> createState() => _PageState<T>();
}

class _PageState<T> extends State<_Page<T>> {
  String query = '';
  int page = 0;

  @override
  Widget build(BuildContext context) {
    final rows = widget.all.where((r) => widget.matches(r, query)).toList();
    final pages = rows.isEmpty ? 1 : (rows.length / 50).ceil();
    final current = page.clamp(0, pages - 1);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.heading,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 4),
          Text(widget.intro, style: _grey),
          const SizedBox(height: 20),
          AdminSectionCard(
            title: '${widget.cardTitle} (${rows.length})',
            trailing: Wrap(
              spacing: 10,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (widget.filter != null) widget.filter!,
                AdminSearchField(
                  hint: widget.hint,
                  onChanged: (v) => setState(() {
                    query = v.trim().toLowerCase();
                    page = 0;
                  }),
                ),
              ],
            ),
            child: LayoutBuilder(
              builder: (context, box) => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: box.maxWidth > 960 ? box.maxWidth : 960,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                        child: Row(children: widget.header),
                      ),
                      const Divider(color: AppColors.border, height: 1),
                      for (final r in rows.skip(current * 50).take(50)) ...[
                        InkWell(
                          onTap: widget.onRowTap == null
                              ? null
                              : () => widget.onRowTap!(r),
                          hoverColor: AppColors.backgroundInput.withValues(
                            alpha: 0.6,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                            child: Row(children: widget.row(r)),
                          ),
                        ),
                        const Divider(color: AppColors.border, height: 1),
                      ],
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text('Page ${current + 1} of $pages', style: _grey),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: const Icon(Icons.chevron_left_rounded),
                              onPressed: current == 0
                                  ? null
                                  : () => setState(() => page = current - 1),
                            ),
                            IconButton(
                              icon: const Icon(Icons.chevron_right_rounded),
                              onPressed: current >= pages - 1
                                  ? null
                                  : () => setState(() => page = current + 1),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SignInHintCard extends StatelessWidget {
  const _SignInHintCard();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          constraints: const BoxConstraints(maxWidth: 460),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: AppColors.backgroundCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
            boxShadow: AppColors.cardShadow,
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: AppColors.accentSoft,
                child: Icon(
                  Icons.lock_outline_rounded,
                  color: AppColors.accent,
                ),
              ),
              SizedBox(height: 14),
              Text(
                'Firebase sign-in required',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 6),
              Text(
                _signInHint,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final _userDetailStatsProvider = FutureProvider.family.autoDispose((
  ref,
  String uid,
) async {
  final profileFuture = db.getUserProfile(uid: uid).execute();
  final predsFuture = db.getAllMyPredictions(userUid: uid).execute();
  final leagueCountFuture = db.getUserLeagueCount(uid: uid).execute();

  final profile = (await profileFuture).data.user;
  final predictions = (await predsFuture).data.predictions;
  int leagueCount = 0;
  try {
    final lc = (await leagueCountFuture).data.leagueMemberships;
    leagueCount = lc.isEmpty ? 0 : lc.first.count_;
  } catch (_) {}

  return (profile: profile, predictions: predictions, leagueCount: leagueCount);
});

class _UserDetailsScreen extends ConsumerStatefulWidget {
  const _UserDetailsScreen({required this.user, required this.onBack});
  final _UserRow user;
  final VoidCallback onBack;

  @override
  ConsumerState<_UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends ConsumerState<_UserDetailsScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final u = widget.user;
    final async = ref.watch(_userDetailStatsProvider(u.uid));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: widget.onBack,
                icon: const Icon(Icons.arrow_back_rounded, size: 17),
                label: const Text('Back to users'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          async.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 64),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => AdminSectionCard(
              title: 'Could not load user details',
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SelectableText(
                  '$e',
                  style: const TextStyle(color: AppColors.danger, fontSize: 13),
                ),
              ),
            ),
            data: (d) {
              final profile = d.profile;
              final preds = [...d.predictions]
                ..sort(
                  (a, b) => b.submittedAt.toDateTime().compareTo(
                    a.submittedAt.toDateTime(),
                  ),
                );

              bool isFinished(String status) {
                final s = status.toUpperCase();
                return s == 'FINISHED' || s == 'FT';
              }

              final wins = preds.where((p) => (p.pointsEarned ?? 0) > 0).length;
              final losses = preds
                  .where(
                    (p) =>
                        (isFinished(p.match.status) ||
                            p.pointsEarned != null) &&
                        (p.pointsEarned ?? 0) == 0,
                  )
                  .length;
              final pending = preds.length - wins - losses;
              final totalPoints = preds.fold<int>(
                0,
                (acc, p) => acc + (p.pointsEarned ?? 0),
              );
              final compMap = {
                for (final c
                    in ref.watch(competitionsProvider).valueOrNull ?? const [])
                  c.id: c,
              };
              final graded = wins + losses;
              final winRate = graded > 0 ? ((wins / graded) * 100).round() : 0;

              final filtered = preds.where((p) {
                final isWin = (p.pointsEarned ?? 0) > 0;
                final isLoss =
                    (isFinished(p.match.status) || p.pointsEarned != null) &&
                    (p.pointsEarned ?? 0) == 0;
                if (_filter == 'Wins') return isWin;
                if (_filter == 'Losses') return isLoss;
                if (_filter == 'Pending') return !isWin && !isLoss;
                return true;
              }).toList();

              final dateFmt = DateFormat('d MMM y • h:mm a');

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LayoutBuilder(
                    builder: (context, c) {
                      final cols = c.maxWidth > 960
                          ? 4
                          : (c.maxWidth > 480 ? 2 : 1);
                      return GridView(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          mainAxisExtent: 122,
                        ),
                        children: [
                          AdminStatCard(
                            label: 'Total predictions',
                            value: '${preds.length}',
                            icon: Icons.sports_soccer_rounded,
                          ),
                          AdminStatCard(
                            label: 'Wins ($winRate% rate)',
                            value: '$wins',
                            icon: Icons.check_circle_outline_rounded,
                          ),
                          AdminStatCard(
                            label: 'Losses',
                            value: '$losses',
                            icon: Icons.cancel_outlined,
                          ),
                          AdminStatCard(
                            label: 'Pending',
                            value: '$pending',
                            icon: Icons.schedule_rounded,
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  AdminSectionCard(
                    title: 'Profile Information',
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          UserAvatarBadge(
                            name: u.username,
                            photoUrl: profile?.profilePictureUrl ?? u.photoUrl,
                            radius: 36,
                          ),
                          const SizedBox(width: 24),
                          Expanded(
                            child: Wrap(
                              spacing: 32,
                              runSpacing: 12,
                              children: [
                                SizedBox(
                                  width: 260,
                                  child: _profileRow(
                                    'Username',
                                    '@${profile?.username ?? u.username}',
                                  ),
                                ),
                                SizedBox(
                                  width: 260,
                                  child: _profileRow(
                                    'Display name',
                                    profile?.displayName ??
                                        (u.displayName.isNotEmpty
                                            ? u.displayName
                                            : '-'),
                                  ),
                                ),
                                // SizedBox(
                                //   width: 260,
                                //   child: _profileRow(
                                //     'Email',
                                //     u.email.isNotEmpty ? u.email : 'Requires adminListUsersHttp',
                                //   ),
                                // ),
                                // SizedBox(
                                //   width: 260,
                                //   child: _profileRow(
                                //     'Date of birth',
                                //     u.dob.isNotEmpty ? u.dob : 'Requires adminListUsersHttp',
                                //   ),
                                // ),
                                SizedBox(
                                  width: 260,
                                  child: _profileRow(
                                    'Nationality',
                                    profile?.nationality ?? '-',
                                    leading: CountryFlagChip(
                                      country: profile?.nationality,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 260,
                                  child: _profileRow(
                                    'Global rank',
                                    profile?.globalRank != null
                                        ? '#${profile!.globalRank}'
                                        : '-',
                                  ),
                                ),
                                SizedBox(
                                  width: 260,
                                  child: _profileRow(
                                    'Total XP',
                                    '${profile?.totalXp ?? '-'}',
                                  ),
                                ),
                                SizedBox(
                                  width: 260,
                                  child: _profileRow(
                                    'Total points',
                                    '$totalPoints pts',
                                  ),
                                ),
                                SizedBox(
                                  width: 260,
                                  child: _profileRow(
                                    'Leagues joined',
                                    '${d.leagueCount}',
                                  ),
                                ),
                                SizedBox(
                                  width: 260,
                                  child: _profileRow(
                                    'Bio',
                                    (profile?.bio?.isNotEmpty ?? false)
                                        ? profile!.bio!
                                        : '-',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AdminSectionCard(
                    title: 'Prediction History (${filtered.length})',
                    trailing: Wrap(
                      spacing: 6,
                      children: [
                        for (final f in [
                          ('All', preds.length),
                          ('Wins', wins),
                          ('Losses', losses),
                          ('Pending', pending),
                        ])
                          InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: () => setState(() => _filter = f.$1),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: _filter == f.$1
                                    ? AppColors.accent
                                    : AppColors.backgroundInput,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: _filter == f.$1
                                      ? AppColors.accent
                                      : AppColors.border,
                                ),
                              ),
                              child: Text(
                                '${f.$1} (${f.$2})',
                                style: TextStyle(
                                  color: _filter == f.$1
                                      ? AppColors.backgroundDark
                                      : AppColors.textSecondary,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    child: filtered.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.all(28),
                            child: Center(
                              child: Text(
                                'No predictions in this category.',
                                style: _grey,
                              ),
                            ),
                          )
                        : Column(
                            children: [
                              const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 12,
                                ),
                                child: Row(
                                  children: [
                                    AdminTableHeaderCell(
                                      'Competition & Round',
                                      flex: 3,
                                    ),
                                    SizedBox(width: 24),
                                    AdminTableHeaderCell(
                                      'Predicted',
                                      width: 95,
                                    ),
                                    SizedBox(width: 24),
                                    AdminTableHeaderCell(
                                      'Final Score',
                                      width: 95,
                                    ),
                                    SizedBox(width: 24),
                                    AdminTableHeaderCell('Result', width: 95),
                                    SizedBox(width: 24),
                                    AdminTableHeaderCell('Points', width: 95),
                                    SizedBox(width: 24),
                                    SizedBox(
                                      width: 170,
                                      child: Text(
                                        'Submitted',
                                        textAlign: TextAlign.right,
                                        style: TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 0.3,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(color: AppColors.border, height: 1),
                              for (final p in filtered) ...[
                                Builder(
                                  builder: (context) {
                                    final isWin = (p.pointsEarned ?? 0) > 0;
                                    final isLoss =
                                        (isFinished(p.match.status) ||
                                            p.pointsEarned != null) &&
                                        (p.pointsEarned ?? 0) == 0;
                                    final hasFinal =
                                        p.match.regulationHomeScore != null &&
                                        p.match.regulationAwayScore != null;
                                    final resultLabel = isWin
                                        ? 'Win'
                                        : (isLoss ? 'Loss' : 'Pending');
                                    final resultColor = isWin
                                        ? AppColors.gradientStart
                                        : (isLoss
                                              ? AppColors.danger
                                              : AppColors.info);

                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 12,
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 3,
                                            child: Row(
                                              children: [
                                                CompetitionIconBadge(
                                                  country:
                                                      compMap[p
                                                              .match
                                                              .competition
                                                              .id]
                                                          ?.country,
                                                  logoUrl: null,
                                                  size: 26,
                                                ),
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        compMap[p
                                                                    .match
                                                                    .competition
                                                                    .id]
                                                                ?.name ??
                                                            'Match',
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: _white.copyWith(
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                      ),
                                                      Text(
                                                        [
                                                          if (p
                                                                  .match
                                                                  .matchday !=
                                                              null)
                                                            p.match.matchday!,
                                                          p.match.status,
                                                        ].join(' • '),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: _grey.copyWith(
                                                          fontSize: 12,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(width: 24),
                                          SizedBox(
                                            width: 95,
                                            child: Text(
                                              '${p.predictedHomeScore} - ${p.predictedAwayScore}',
                                              style: _white.copyWith(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 24),
                                          SizedBox(
                                            width: 95,
                                            child: Text(
                                              hasFinal
                                                  ? '${p.match.regulationHomeScore} - ${p.match.regulationAwayScore}'
                                                  : '-',
                                              style: _grey,
                                            ),
                                          ),
                                          const SizedBox(width: 24),
                                          SizedBox(
                                            width: 95,
                                            child: Align(
                                              alignment: Alignment.centerLeft,
                                              child: AdminStatusPill(
                                                resultLabel,
                                                color: resultColor,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 24),
                                          SizedBox(
                                            width: 95,
                                            child: Text(
                                              p.pointsEarned != null
                                                  ? '+${p.pointsEarned} pts'
                                                  : '-',
                                              style: TextStyle(
                                                color: isWin
                                                    ? AppColors.gradientStart
                                                    : AppColors.textSecondary,
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 24),
                                          SizedBox(
                                            width: 170,
                                            child: Text(
                                              dateFmt.format(
                                                p.submittedAt
                                                    .toDateTime()
                                                    .toLocal(),
                                              ),
                                              textAlign: TextAlign.right,
                                              overflow: TextOverflow.ellipsis,
                                              style: _grey.copyWith(
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                const Divider(
                                  color: AppColors.border,
                                  height: 1,
                                ),
                              ],
                            ],
                          ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

Widget _profileRow(String label, String value, {Widget? leading}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12.5,
            ),
          ),
        ),
        Expanded(
          child: Row(
            children: [
              if (leading != null) ...[leading, const SizedBox(width: 8)],
              Expanded(
                child: SelectableText(
                  value,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _UserNationalityCell extends ConsumerWidget {
  const _UserNationalityCell({required this.uid});
  final String uid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(userProfileProvider(uid))
        .when(
          loading: () => const Text('…', style: _grey),
          error: (_, __) => const Text('-', style: _grey),
          data: (p) {
            final nat = p?.nationality;
            if (nat == null || nat.trim().isEmpty)
              return const Text('-', style: _grey);
            return Row(
              children: [
                CountryFlagChip(country: nat),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    nat,
                    overflow: TextOverflow.ellipsis,
                    style: _white,
                  ),
                ),
              ],
            );
          },
        );
  }
}

class _UserRankCell extends ConsumerWidget {
  const _UserRankCell({required this.uid});
  final String uid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(userProfileProvider(uid))
        .when(
          loading: () => const Text('…', style: _grey),
          error: (_, __) => const Text('-', style: _grey),
          data: (p) {
            final rank = p?.globalRank;
            if (rank == null) return const Text('-', style: _grey);
            return Text(
              '#$rank',
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            );
          },
        );
  }
}

class _UserXpCell extends ConsumerWidget {
  const _UserXpCell({required this.uid});
  final String uid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref
        .watch(userProfileProvider(uid))
        .when(
          loading: () => const Text('…', style: _grey),
          error: (_, __) => const Text('-', style: _grey),
          data: (p) {
            final xp = p?.totalXp;
            if (xp == null) return const Text('-', style: _grey);
            return Text('$xp XP', style: _white);
          },
        );
  }
}
