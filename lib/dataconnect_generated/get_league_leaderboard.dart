part of 'generated.dart';

class GetLeagueLeaderboardVariablesBuilder {
  String leagueId;

  final FirebaseDataConnect _dataConnect;
  GetLeagueLeaderboardVariablesBuilder(this._dataConnect, {required  this.leagueId,});
  Deserializer<GetLeagueLeaderboardData> dataDeserializer = (dynamic json)  => GetLeagueLeaderboardData.fromJson(jsonDecode(json));
  Serializer<GetLeagueLeaderboardVariables> varsSerializer = (GetLeagueLeaderboardVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetLeagueLeaderboardData, GetLeagueLeaderboardVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetLeagueLeaderboardData, GetLeagueLeaderboardVariables> ref() {
    GetLeagueLeaderboardVariables vars= GetLeagueLeaderboardVariables(leagueId: leagueId,);
    return _dataConnect.query("GetLeagueLeaderboard", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetLeagueLeaderboardLeagueMemberships {
  final int? rank;
  final int? points;
  final bool isAdmin;
  final GetLeagueLeaderboardLeagueMembershipsUser user;
  GetLeagueLeaderboardLeagueMemberships.fromJson(dynamic json):
  
  rank = json['rank'] == null ? null : nativeFromJson<int>(json['rank']),
  points = json['points'] == null ? null : nativeFromJson<int>(json['points']),
  isAdmin = nativeFromJson<bool>(json['isAdmin']),
  user = GetLeagueLeaderboardLeagueMembershipsUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeaderboardLeagueMemberships otherTyped = other as GetLeagueLeaderboardLeagueMemberships;
    return rank == otherTyped.rank && 
    points == otherTyped.points && 
    isAdmin == otherTyped.isAdmin && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([rank.hashCode, points.hashCode, isAdmin.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (rank != null) {
      json['rank'] = nativeToJson<int?>(rank);
    }
    if (points != null) {
      json['points'] = nativeToJson<int?>(points);
    }
    json['isAdmin'] = nativeToJson<bool>(isAdmin);
    json['user'] = user.toJson();
    return json;
  }

  GetLeagueLeaderboardLeagueMemberships({
    this.rank,
    this.points,
    required this.isAdmin,
    required this.user,
  });
}

@immutable
class GetLeagueLeaderboardLeagueMembershipsUser {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  final String? nationality;
  GetLeagueLeaderboardLeagueMembershipsUser.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']),
  nationality = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeaderboardLeagueMembershipsUser otherTyped = other as GetLeagueLeaderboardLeagueMembershipsUser;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    nationality == otherTyped.nationality;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode, nationality.hashCode]);
  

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
    return json;
  }

  GetLeagueLeaderboardLeagueMembershipsUser({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
    this.nationality,
  });
}

@immutable
class GetLeagueLeaderboardData {
  final List<GetLeagueLeaderboardLeagueMemberships> leagueMemberships;
  GetLeagueLeaderboardData.fromJson(dynamic json):
  
  leagueMemberships = (json['leagueMemberships'] as List<dynamic>)
        .map((e) => GetLeagueLeaderboardLeagueMemberships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeaderboardData otherTyped = other as GetLeagueLeaderboardData;
    return leagueMemberships == otherTyped.leagueMemberships;
    
  }
  @override
  int get hashCode => leagueMemberships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueMemberships'] = leagueMemberships.map((e) => e.toJson()).toList();
    return json;
  }

  GetLeagueLeaderboardData({
    required this.leagueMemberships,
  });
}

@immutable
class GetLeagueLeaderboardVariables {
  final String leagueId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetLeagueLeaderboardVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeaderboardVariables otherTyped = other as GetLeagueLeaderboardVariables;
    return leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => leagueId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  GetLeagueLeaderboardVariables({
    required this.leagueId,
  });
}

