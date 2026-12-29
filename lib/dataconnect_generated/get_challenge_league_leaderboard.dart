part of 'generated.dart';

class GetChallengeLeagueLeaderboardVariablesBuilder {
  String leagueId;

  final FirebaseDataConnect _dataConnect;
  GetChallengeLeagueLeaderboardVariablesBuilder(this._dataConnect, {required  this.leagueId,});
  Deserializer<GetChallengeLeagueLeaderboardData> dataDeserializer = (dynamic json)  => GetChallengeLeagueLeaderboardData.fromJson(jsonDecode(json));
  Serializer<GetChallengeLeagueLeaderboardVariables> varsSerializer = (GetChallengeLeagueLeaderboardVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetChallengeLeagueLeaderboardData, GetChallengeLeagueLeaderboardVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetChallengeLeagueLeaderboardData, GetChallengeLeagueLeaderboardVariables> ref() {
    GetChallengeLeagueLeaderboardVariables vars= GetChallengeLeagueLeaderboardVariables(leagueId: leagueId,);
    return _dataConnect.query("GetChallengeLeagueLeaderboard", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetChallengeLeagueLeaderboardLeagueResults {
  final int? rank;
  final int points;
  final int currentStreak;
  final int currentPerfectStreak;
  final int bestStreak;
  final int bestPerfectStreak;
  final bool? isWinner;
  final GetChallengeLeagueLeaderboardLeagueResultsUser user;
  GetChallengeLeagueLeaderboardLeagueResults.fromJson(dynamic json):
  
  rank = json['rank'] == null ? null : nativeFromJson<int>(json['rank']),
  points = nativeFromJson<int>(json['points']),
  currentStreak = nativeFromJson<int>(json['currentStreak']),
  currentPerfectStreak = nativeFromJson<int>(json['currentPerfectStreak']),
  bestStreak = nativeFromJson<int>(json['bestStreak']),
  bestPerfectStreak = nativeFromJson<int>(json['bestPerfectStreak']),
  isWinner = json['isWinner'] == null ? null : nativeFromJson<bool>(json['isWinner']),
  user = GetChallengeLeagueLeaderboardLeagueResultsUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChallengeLeagueLeaderboardLeagueResults otherTyped = other as GetChallengeLeagueLeaderboardLeagueResults;
    return rank == otherTyped.rank && 
    points == otherTyped.points && 
    currentStreak == otherTyped.currentStreak && 
    currentPerfectStreak == otherTyped.currentPerfectStreak && 
    bestStreak == otherTyped.bestStreak && 
    bestPerfectStreak == otherTyped.bestPerfectStreak && 
    isWinner == otherTyped.isWinner && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([rank.hashCode, points.hashCode, currentStreak.hashCode, currentPerfectStreak.hashCode, bestStreak.hashCode, bestPerfectStreak.hashCode, isWinner.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (rank != null) {
      json['rank'] = nativeToJson<int?>(rank);
    }
    json['points'] = nativeToJson<int>(points);
    json['currentStreak'] = nativeToJson<int>(currentStreak);
    json['currentPerfectStreak'] = nativeToJson<int>(currentPerfectStreak);
    json['bestStreak'] = nativeToJson<int>(bestStreak);
    json['bestPerfectStreak'] = nativeToJson<int>(bestPerfectStreak);
    if (isWinner != null) {
      json['isWinner'] = nativeToJson<bool?>(isWinner);
    }
    json['user'] = user.toJson();
    return json;
  }

  GetChallengeLeagueLeaderboardLeagueResults({
    this.rank,
    required this.points,
    required this.currentStreak,
    required this.currentPerfectStreak,
    required this.bestStreak,
    required this.bestPerfectStreak,
    this.isWinner,
    required this.user,
  });
}

@immutable
class GetChallengeLeagueLeaderboardLeagueResultsUser {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  final String? nationality;
  final List<GetChallengeLeagueLeaderboardLeagueResultsUserMyMembership> myMembership;
  GetChallengeLeagueLeaderboardLeagueResultsUser.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']),
  nationality = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']),
  myMembership = (json['myMembership'] as List<dynamic>)
        .map((e) => GetChallengeLeagueLeaderboardLeagueResultsUserMyMembership.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChallengeLeagueLeaderboardLeagueResultsUser otherTyped = other as GetChallengeLeagueLeaderboardLeagueResultsUser;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    nationality == otherTyped.nationality && 
    myMembership == otherTyped.myMembership;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode, nationality.hashCode, myMembership.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    json['username'] = nativeToJson<String>(username);
    if (displayName != null) {
      json['displayName'] = nativeToJson<String?>(displayName);
    }
    if (profilePictureUrl != null) {
      json['profilePictureUrl'] = nativeToJson<String?>(profilePictureUrl);
    }
    if (nationality != null) {
      json['nationality'] = nativeToJson<String?>(nationality);
    }
    json['myMembership'] = myMembership.map((e) => e.toJson()).toList();
    return json;
  }

  GetChallengeLeagueLeaderboardLeagueResultsUser({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
    this.nationality,
    required this.myMembership,
  });
}

@immutable
class GetChallengeLeagueLeaderboardLeagueResultsUserMyMembership {
  final bool isAdmin;
  GetChallengeLeagueLeaderboardLeagueResultsUserMyMembership.fromJson(dynamic json):
  
  isAdmin = nativeFromJson<bool>(json['isAdmin']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChallengeLeagueLeaderboardLeagueResultsUserMyMembership otherTyped = other as GetChallengeLeagueLeaderboardLeagueResultsUserMyMembership;
    return isAdmin == otherTyped.isAdmin;
    
  }
  @override
  int get hashCode => isAdmin.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['isAdmin'] = nativeToJson<bool>(isAdmin);
    return json;
  }

  GetChallengeLeagueLeaderboardLeagueResultsUserMyMembership({
    required this.isAdmin,
  });
}

@immutable
class GetChallengeLeagueLeaderboardData {
  final List<GetChallengeLeagueLeaderboardLeagueResults> leagueResults;
  GetChallengeLeagueLeaderboardData.fromJson(dynamic json):
  
  leagueResults = (json['leagueResults'] as List<dynamic>)
        .map((e) => GetChallengeLeagueLeaderboardLeagueResults.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChallengeLeagueLeaderboardData otherTyped = other as GetChallengeLeagueLeaderboardData;
    return leagueResults == otherTyped.leagueResults;
    
  }
  @override
  int get hashCode => leagueResults.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueResults'] = leagueResults.map((e) => e.toJson()).toList();
    return json;
  }

  GetChallengeLeagueLeaderboardData({
    required this.leagueResults,
  });
}

@immutable
class GetChallengeLeagueLeaderboardVariables {
  final String leagueId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetChallengeLeagueLeaderboardVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetChallengeLeagueLeaderboardVariables otherTyped = other as GetChallengeLeagueLeaderboardVariables;
    return leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => leagueId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  GetChallengeLeagueLeaderboardVariables({
    required this.leagueId,
  });
}

