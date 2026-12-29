part of 'generated.dart';

class GetLeagueMatchPredictionsVariablesBuilder {
  String leagueId;
  String matchId;

  final FirebaseDataConnect _dataConnect;
  GetLeagueMatchPredictionsVariablesBuilder(this._dataConnect, {required  this.leagueId,required  this.matchId,});
  Deserializer<GetLeagueMatchPredictionsData> dataDeserializer = (dynamic json)  => GetLeagueMatchPredictionsData.fromJson(jsonDecode(json));
  Serializer<GetLeagueMatchPredictionsVariables> varsSerializer = (GetLeagueMatchPredictionsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetLeagueMatchPredictionsData, GetLeagueMatchPredictionsVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetLeagueMatchPredictionsData, GetLeagueMatchPredictionsVariables> ref() {
    GetLeagueMatchPredictionsVariables vars= GetLeagueMatchPredictionsVariables(leagueId: leagueId,matchId: matchId,);
    return _dataConnect.query("GetLeagueMatchPredictions", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetLeagueMatchPredictionsLeagueMemberships {
  final GetLeagueMatchPredictionsLeagueMembershipsUser user;
  GetLeagueMatchPredictionsLeagueMemberships.fromJson(dynamic json):
  
  user = GetLeagueMatchPredictionsLeagueMembershipsUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchPredictionsLeagueMemberships otherTyped = other as GetLeagueMatchPredictionsLeagueMemberships;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user'] = user.toJson();
    return json;
  }

  GetLeagueMatchPredictionsLeagueMemberships({
    required this.user,
  });
}

@immutable
class GetLeagueMatchPredictionsLeagueMembershipsUser {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  final String? nationality;
  final List<GetLeagueMatchPredictionsLeagueMembershipsUserMatchPrediction> matchPrediction;
  GetLeagueMatchPredictionsLeagueMembershipsUser.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']),
  nationality = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']),
  matchPrediction = (json['matchPrediction'] as List<dynamic>)
        .map((e) => GetLeagueMatchPredictionsLeagueMembershipsUserMatchPrediction.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchPredictionsLeagueMembershipsUser otherTyped = other as GetLeagueMatchPredictionsLeagueMembershipsUser;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    nationality == otherTyped.nationality && 
    matchPrediction == otherTyped.matchPrediction;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode, nationality.hashCode, matchPrediction.hashCode]);
  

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
    json['matchPrediction'] = matchPrediction.map((e) => e.toJson()).toList();
    return json;
  }

  GetLeagueMatchPredictionsLeagueMembershipsUser({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
    this.nationality,
    required this.matchPrediction,
  });
}

@immutable
class GetLeagueMatchPredictionsLeagueMembershipsUserMatchPrediction {
  final int predictedHomeScore;
  final int predictedAwayScore;
  final int? pointsEarned;
  GetLeagueMatchPredictionsLeagueMembershipsUserMatchPrediction.fromJson(dynamic json):
  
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

    final GetLeagueMatchPredictionsLeagueMembershipsUserMatchPrediction otherTyped = other as GetLeagueMatchPredictionsLeagueMembershipsUserMatchPrediction;
    return predictedHomeScore == otherTyped.predictedHomeScore && 
    predictedAwayScore == otherTyped.predictedAwayScore && 
    pointsEarned == otherTyped.pointsEarned;
    
  }
  @override
  int get hashCode => Object.hashAll([predictedHomeScore.hashCode, predictedAwayScore.hashCode, pointsEarned.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['predictedHomeScore'] = nativeToJson<int>(predictedHomeScore);
    json['predictedAwayScore'] = nativeToJson<int>(predictedAwayScore);
    if (pointsEarned != null) {
      json['pointsEarned'] = nativeToJson<int?>(pointsEarned);
    }
    return json;
  }

  GetLeagueMatchPredictionsLeagueMembershipsUserMatchPrediction({
    required this.predictedHomeScore,
    required this.predictedAwayScore,
    this.pointsEarned,
  });
}

@immutable
class GetLeagueMatchPredictionsData {
  final List<GetLeagueMatchPredictionsLeagueMemberships> leagueMemberships;
  GetLeagueMatchPredictionsData.fromJson(dynamic json):
  
  leagueMemberships = (json['leagueMemberships'] as List<dynamic>)
        .map((e) => GetLeagueMatchPredictionsLeagueMemberships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchPredictionsData otherTyped = other as GetLeagueMatchPredictionsData;
    return leagueMemberships == otherTyped.leagueMemberships;
    
  }
  @override
  int get hashCode => leagueMemberships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueMemberships'] = leagueMemberships.map((e) => e.toJson()).toList();
    return json;
  }

  GetLeagueMatchPredictionsData({
    required this.leagueMemberships,
  });
}

@immutable
class GetLeagueMatchPredictionsVariables {
  final String leagueId;
  final String matchId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetLeagueMatchPredictionsVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']),
  matchId = nativeFromJson<String>(json['matchId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueMatchPredictionsVariables otherTyped = other as GetLeagueMatchPredictionsVariables;
    return leagueId == otherTyped.leagueId && 
    matchId == otherTyped.matchId;
    
  }
  @override
  int get hashCode => Object.hashAll([leagueId.hashCode, matchId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    json['matchId'] = nativeToJson<String>(matchId);
    return json;
  }

  GetLeagueMatchPredictionsVariables({
    required this.leagueId,
    required this.matchId,
  });
}

