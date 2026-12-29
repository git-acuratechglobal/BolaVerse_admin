part of 'generated.dart';

class GetLeagueMatchdayMatchPredictionsVariablesBuilder {
  String leagueId;
  String competitionId;
  String matchday;

  final FirebaseDataConnect _dataConnect;
  GetLeagueMatchdayMatchPredictionsVariablesBuilder(this._dataConnect, {required  this.leagueId,required  this.competitionId,required  this.matchday,});
  Deserializer<GetLeagueMatchdayMatchPredictionsData> dataDeserializer = (dynamic json)  => GetLeagueMatchdayMatchPredictionsData.fromJson(jsonDecode(json));
  Serializer<GetLeagueMatchdayMatchPredictionsVariables> varsSerializer = (GetLeagueMatchdayMatchPredictionsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetLeagueMatchdayMatchPredictionsData, GetLeagueMatchdayMatchPredictionsVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetLeagueMatchdayMatchPredictionsData, GetLeagueMatchdayMatchPredictionsVariables> ref() {
    GetLeagueMatchdayMatchPredictionsVariables vars= GetLeagueMatchdayMatchPredictionsVariables(leagueId: leagueId,competitionId: competitionId,matchday: matchday,);
    return _dataConnect.query("GetLeagueMatchdayMatchPredictions", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetLeagueMatchdayMatchPredictionsLeagueMemberships {
  final GetLeagueMatchdayMatchPredictionsLeagueMembershipsUser user;
  GetLeagueMatchdayMatchPredictionsLeagueMemberships.fromJson(dynamic json):
  
  user = GetLeagueMatchdayMatchPredictionsLeagueMembershipsUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayMatchPredictionsLeagueMemberships otherTyped = other as GetLeagueMatchdayMatchPredictionsLeagueMemberships;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user'] = user.toJson();
    return json;
  }

  GetLeagueMatchdayMatchPredictionsLeagueMemberships({
    required this.user,
  });
}

@immutable
class GetLeagueMatchdayMatchPredictionsLeagueMembershipsUser {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  final List<GetLeagueMatchdayMatchPredictionsLeagueMembershipsUserMatchdayMatchPredictions> matchdayMatchPredictions;
  GetLeagueMatchdayMatchPredictionsLeagueMembershipsUser.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']),
  matchdayMatchPredictions = (json['matchdayMatchPredictions'] as List<dynamic>)
        .map((e) => GetLeagueMatchdayMatchPredictionsLeagueMembershipsUserMatchdayMatchPredictions.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayMatchPredictionsLeagueMembershipsUser otherTyped = other as GetLeagueMatchdayMatchPredictionsLeagueMembershipsUser;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    matchdayMatchPredictions == otherTyped.matchdayMatchPredictions;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode, matchdayMatchPredictions.hashCode]);
  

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
    json['matchdayMatchPredictions'] = matchdayMatchPredictions.map((e) => e.toJson()).toList();
    return json;
  }

  GetLeagueMatchdayMatchPredictionsLeagueMembershipsUser({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
    required this.matchdayMatchPredictions,
  });
}

@immutable
class GetLeagueMatchdayMatchPredictionsLeagueMembershipsUserMatchdayMatchPredictions {
  final String matchId;
  final int predictedHomeScore;
  final int predictedAwayScore;
  final int? pointsEarned;
  GetLeagueMatchdayMatchPredictionsLeagueMembershipsUserMatchdayMatchPredictions.fromJson(dynamic json):
  
  matchId = nativeFromJson<String>(json['matchId']),
  predictedHomeScore = nativeFromJson<int>(json['predictedHomeScore']),
  predictedAwayScore = nativeFromJson<int>(json['predictedAwayScore']),
  pointsEarned = json['pointsEarned'] == null ? null : nativeFromJson<int>(json['pointsEarned']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayMatchPredictionsLeagueMembershipsUserMatchdayMatchPredictions otherTyped = other as GetLeagueMatchdayMatchPredictionsLeagueMembershipsUserMatchdayMatchPredictions;
    return matchId == otherTyped.matchId && 
    predictedHomeScore == otherTyped.predictedHomeScore && 
    predictedAwayScore == otherTyped.predictedAwayScore && 
    pointsEarned == otherTyped.pointsEarned;
    
  }
  @override
  int get hashCode => Object.hashAll([matchId.hashCode, predictedHomeScore.hashCode, predictedAwayScore.hashCode, pointsEarned.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['matchId'] = nativeToJson<String>(matchId);
    json['predictedHomeScore'] = nativeToJson<int>(predictedHomeScore);
    json['predictedAwayScore'] = nativeToJson<int>(predictedAwayScore);
    if (pointsEarned != null) {
      json['pointsEarned'] = nativeToJson<int?>(pointsEarned);
    }
    return json;
  }

  GetLeagueMatchdayMatchPredictionsLeagueMembershipsUserMatchdayMatchPredictions({
    required this.matchId,
    required this.predictedHomeScore,
    required this.predictedAwayScore,
    this.pointsEarned,
  });
}

@immutable
class GetLeagueMatchdayMatchPredictionsData {
  final List<GetLeagueMatchdayMatchPredictionsLeagueMemberships> leagueMemberships;
  GetLeagueMatchdayMatchPredictionsData.fromJson(dynamic json):
  
  leagueMemberships = (json['leagueMemberships'] as List<dynamic>)
        .map((e) => GetLeagueMatchdayMatchPredictionsLeagueMemberships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchdayMatchPredictionsData otherTyped = other as GetLeagueMatchdayMatchPredictionsData;
    return leagueMemberships == otherTyped.leagueMemberships;
    
  }
  @override
  int get hashCode => leagueMemberships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueMemberships'] = leagueMemberships.map((e) => e.toJson()).toList();
    return json;
  }

  GetLeagueMatchdayMatchPredictionsData({
    required this.leagueMemberships,
  });
}

@immutable
class GetLeagueMatchdayMatchPredictionsVariables {
  final String leagueId;
  final String competitionId;
  final String matchday;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetLeagueMatchdayMatchPredictionsVariables.fromJson(Map<String, dynamic> json):
  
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

    final GetLeagueMatchdayMatchPredictionsVariables otherTyped = other as GetLeagueMatchdayMatchPredictionsVariables;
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

  GetLeagueMatchdayMatchPredictionsVariables({
    required this.leagueId,
    required this.competitionId,
    required this.matchday,
  });
}

