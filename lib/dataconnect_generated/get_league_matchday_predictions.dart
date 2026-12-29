part of 'generated.dart';

class GetLeagueMatchdayPredictionsVariablesBuilder {
  String leagueId;
  String competitionId;
  String matchday;

  final FirebaseDataConnect _dataConnect;
  GetLeagueMatchdayPredictionsVariablesBuilder(this._dataConnect, {required  this.leagueId,required  this.competitionId,required  this.matchday,});
  Deserializer<GetLeagueMatchdayPredictionsData> dataDeserializer = (dynamic json)  => GetLeagueMatchdayPredictionsData.fromJson(jsonDecode(json));
  Serializer<GetLeagueMatchdayPredictionsVariables> varsSerializer = (GetLeagueMatchdayPredictionsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetLeagueMatchdayPredictionsData, GetLeagueMatchdayPredictionsVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetLeagueMatchdayPredictionsData, GetLeagueMatchdayPredictionsVariables> ref() {
    GetLeagueMatchdayPredictionsVariables vars= GetLeagueMatchdayPredictionsVariables(leagueId: leagueId,competitionId: competitionId,matchday: matchday,);
    return _dataConnect.query("GetLeagueMatchdayPredictions", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetLeagueMatchdayPredictionsLeagueMemberships {
  final bool isAdmin;
  final Timestamp joinedAt;
  final GetLeagueMatchdayPredictionsLeagueMembershipsUser user;
  GetLeagueMatchdayPredictionsLeagueMemberships.fromJson(dynamic json):
  
  isAdmin = nativeFromJson<bool>(json['isAdmin']),
  joinedAt = Timestamp.fromJson(json['joinedAt']),
  user = GetLeagueMatchdayPredictionsLeagueMembershipsUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayPredictionsLeagueMemberships otherTyped = other as GetLeagueMatchdayPredictionsLeagueMemberships;
    return isAdmin == otherTyped.isAdmin && 
    joinedAt == otherTyped.joinedAt && 
    user == otherTyped.user;
    
  }
  @override
  int get hashCode => Object.hashAll([isAdmin.hashCode, joinedAt.hashCode, user.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['isAdmin'] = nativeToJson<bool>(isAdmin);
    json['joinedAt'] = joinedAt.toJson();
    json['user'] = user.toJson();
    return json;
  }

  GetLeagueMatchdayPredictionsLeagueMemberships({
    required this.isAdmin,
    required this.joinedAt,
    required this.user,
  });
}

@immutable
class GetLeagueMatchdayPredictionsLeagueMembershipsUser {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  final String? nationality;
  final List<GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictions> matchdayPredictions;
  GetLeagueMatchdayPredictionsLeagueMembershipsUser.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']),
  nationality = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']),
  matchdayPredictions = (json['matchdayPredictions'] as List<dynamic>)
        .map((e) => GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictions.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayPredictionsLeagueMembershipsUser otherTyped = other as GetLeagueMatchdayPredictionsLeagueMembershipsUser;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    nationality == otherTyped.nationality && 
    matchdayPredictions == otherTyped.matchdayPredictions;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode, nationality.hashCode, matchdayPredictions.hashCode]);
  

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
    json['matchdayPredictions'] = matchdayPredictions.map((e) => e.toJson()).toList();
    return json;
  }

  GetLeagueMatchdayPredictionsLeagueMembershipsUser({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
    this.nationality,
    required this.matchdayPredictions,
  });
}

@immutable
class GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictions {
  final int? pointsEarned;
  final GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictionsMatch match;
  GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictions.fromJson(dynamic json):
  
  pointsEarned = json['pointsEarned'] == null ? null : nativeFromJson<int>(json['pointsEarned']),
  match = GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictionsMatch.fromJson(json['match']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictions otherTyped = other as GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictions;
    return pointsEarned == otherTyped.pointsEarned && 
    match == otherTyped.match;
    
  }
  @override
  int get hashCode => Object.hashAll([pointsEarned.hashCode, match.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (pointsEarned != null) {
      json['pointsEarned'] = nativeToJson<int?>(pointsEarned);
    }
    json['match'] = match.toJson();
    return json;
  }

  GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictions({
    this.pointsEarned,
    required this.match,
  });
}

@immutable
class GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictionsMatch {
  final Timestamp kickOffTime;
  GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictionsMatch.fromJson(dynamic json):
  
  kickOffTime = Timestamp.fromJson(json['kickOffTime']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictionsMatch otherTyped = other as GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictionsMatch;
    return kickOffTime == otherTyped.kickOffTime;
    
  }
  @override
  int get hashCode => kickOffTime.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['kickOffTime'] = kickOffTime.toJson();
    return json;
  }

  GetLeagueMatchdayPredictionsLeagueMembershipsUserMatchdayPredictionsMatch({
    required this.kickOffTime,
  });
}

@immutable
class GetLeagueMatchdayPredictionsData {
  final List<GetLeagueMatchdayPredictionsLeagueMemberships> leagueMemberships;
  GetLeagueMatchdayPredictionsData.fromJson(dynamic json):
  
  leagueMemberships = (json['leagueMemberships'] as List<dynamic>)
        .map((e) => GetLeagueMatchdayPredictionsLeagueMemberships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayPredictionsData otherTyped = other as GetLeagueMatchdayPredictionsData;
    return leagueMemberships == otherTyped.leagueMemberships;
    
  }
  @override
  int get hashCode => leagueMemberships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueMemberships'] = leagueMemberships.map((e) => e.toJson()).toList();
    return json;
  }

  GetLeagueMatchdayPredictionsData({
    required this.leagueMemberships,
  });
}

@immutable
class GetLeagueMatchdayPredictionsVariables {
  final String leagueId;
  final String competitionId;
  final String matchday;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetLeagueMatchdayPredictionsVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']),
  competitionId = nativeFromJson<String>(json['competitionId']),
  matchday = nativeFromJson<String>(json['matchday']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayPredictionsVariables otherTyped = other as GetLeagueMatchdayPredictionsVariables;
    return leagueId == otherTyped.leagueId && 
    competitionId == otherTyped.competitionId && 
    matchday == otherTyped.matchday;
    
  }
  @override
  int get hashCode => Object.hashAll([leagueId.hashCode, competitionId.hashCode, matchday.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    json['competitionId'] = nativeToJson<String>(competitionId);
    json['matchday'] = nativeToJson<String>(matchday);
    return json;
  }

  GetLeagueMatchdayPredictionsVariables({
    required this.leagueId,
    required this.competitionId,
    required this.matchday,
  });
}

