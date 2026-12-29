part of 'generated.dart';

class GetAllMyPredictionsVariablesBuilder {
  String userUid;

  final FirebaseDataConnect _dataConnect;
  GetAllMyPredictionsVariablesBuilder(this._dataConnect, {required  this.userUid,});
  Deserializer<GetAllMyPredictionsData> dataDeserializer = (dynamic json)  => GetAllMyPredictionsData.fromJson(jsonDecode(json));
  Serializer<GetAllMyPredictionsVariables> varsSerializer = (GetAllMyPredictionsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetAllMyPredictionsData, GetAllMyPredictionsVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetAllMyPredictionsData, GetAllMyPredictionsVariables> ref() {
    GetAllMyPredictionsVariables vars= GetAllMyPredictionsVariables(userUid: userUid,);
    return _dataConnect.query("GetAllMyPredictions", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetAllMyPredictionsPredictions {
  final GetAllMyPredictionsPredictionsMatch match;
  final int predictedHomeScore;
  final int predictedAwayScore;
  final Timestamp submittedAt;
  final int? pointsEarned;
  GetAllMyPredictionsPredictions.fromJson(dynamic json):
  
  match = GetAllMyPredictionsPredictionsMatch.fromJson(json['match']),
  predictedHomeScore = nativeFromJson<int>(json['predictedHomeScore']),
  predictedAwayScore = nativeFromJson<int>(json['predictedAwayScore']),
  submittedAt = Timestamp.fromJson(json['submittedAt']),
  pointsEarned = json['pointsEarned'] == null ? null : nativeFromJson<int>(json['pointsEarned']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetAllMyPredictionsPredictions otherTyped = other as GetAllMyPredictionsPredictions;
    return match == otherTyped.match && 
    predictedHomeScore == otherTyped.predictedHomeScore && 
    predictedAwayScore == otherTyped.predictedAwayScore && 
    submittedAt == otherTyped.submittedAt && 
    pointsEarned == otherTyped.pointsEarned;
    
  }
  @override
  int get hashCode => Object.hashAll([match.hashCode, predictedHomeScore.hashCode, predictedAwayScore.hashCode, submittedAt.hashCode, pointsEarned.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['match'] = match.toJson();
    json['predictedHomeScore'] = nativeToJson<int>(predictedHomeScore);
    json['predictedAwayScore'] = nativeToJson<int>(predictedAwayScore);
    json['submittedAt'] = submittedAt.toJson();
    if (pointsEarned != null) {
      json['pointsEarned'] = nativeToJson<int?>(pointsEarned);
    }
    return json;
  }

  GetAllMyPredictionsPredictions({
    required this.match,
    required this.predictedHomeScore,
    required this.predictedAwayScore,
    required this.submittedAt,
    this.pointsEarned,
  });
}

@immutable
class GetAllMyPredictionsPredictionsMatch {
  final String id;
  final String apiId;
  final String status;
  final String? matchday;
  final int? regulationHomeScore;
  final int? regulationAwayScore;
  final GetAllMyPredictionsPredictionsMatchCompetition competition;
  GetAllMyPredictionsPredictionsMatch.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  apiId = nativeFromJson<String>(json['apiId']),
  status = nativeFromJson<String>(json['status']),
  matchday = json['matchday'] == null ? null : nativeFromJson<String>(json['matchday']),
  regulationHomeScore = json['regulationHomeScore'] == null ? null : nativeFromJson<int>(json['regulationHomeScore']),
  regulationAwayScore = json['regulationAwayScore'] == null ? null : nativeFromJson<int>(json['regulationAwayScore']),
  competition = GetAllMyPredictionsPredictionsMatchCompetition.fromJson(json['competition']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetAllMyPredictionsPredictionsMatch otherTyped = other as GetAllMyPredictionsPredictionsMatch;
    return id == otherTyped.id && 
    apiId == otherTyped.apiId && 
    status == otherTyped.status && 
    matchday == otherTyped.matchday && 
    regulationHomeScore == otherTyped.regulationHomeScore && 
    regulationAwayScore == otherTyped.regulationAwayScore && 
    competition == otherTyped.competition;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, apiId.hashCode, status.hashCode, matchday.hashCode, regulationHomeScore.hashCode, regulationAwayScore.hashCode, competition.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['apiId'] = nativeToJson<String>(apiId);
    json['status'] = nativeToJson<String>(status);
    if (matchday != null) {
      json['matchday'] = nativeToJson<String?>(matchday);
    }
    if (regulationHomeScore != null) {
      json['regulationHomeScore'] = nativeToJson<int?>(regulationHomeScore);
    }
    if (regulationAwayScore != null) {
      json['regulationAwayScore'] = nativeToJson<int?>(regulationAwayScore);
    }
    json['competition'] = competition.toJson();
    return json;
  }

  GetAllMyPredictionsPredictionsMatch({
    required this.id,
    required this.apiId,
    required this.status,
    this.matchday,
    this.regulationHomeScore,
    this.regulationAwayScore,
    required this.competition,
  });
}

@immutable
class GetAllMyPredictionsPredictionsMatchCompetition {
  final String id;
  GetAllMyPredictionsPredictionsMatchCompetition.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetAllMyPredictionsPredictionsMatchCompetition otherTyped = other as GetAllMyPredictionsPredictionsMatchCompetition;
    return id == otherTyped.id;
    
  }
  @override
  int get hashCode => id.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    return json;
  }

  GetAllMyPredictionsPredictionsMatchCompetition({
    required this.id,
  });
}

@immutable
class GetAllMyPredictionsData {
  final List<GetAllMyPredictionsPredictions> predictions;
  GetAllMyPredictionsData.fromJson(dynamic json):
  
  predictions = (json['predictions'] as List<dynamic>)
        .map((e) => GetAllMyPredictionsPredictions.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetAllMyPredictionsData otherTyped = other as GetAllMyPredictionsData;
    return predictions == otherTyped.predictions;
    
  }
  @override
  int get hashCode => predictions.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['predictions'] = predictions.map((e) => e.toJson()).toList();
    return json;
  }

  GetAllMyPredictionsData({
    required this.predictions,
  });
}

@immutable
class GetAllMyPredictionsVariables {
  final String userUid;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetAllMyPredictionsVariables.fromJson(Map<String, dynamic> json):
  
  userUid = nativeFromJson<String>(json['userUid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetAllMyPredictionsVariables otherTyped = other as GetAllMyPredictionsVariables;
    return userUid == otherTyped.userUid;
    
  }
  @override
  int get hashCode => userUid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userUid'] = nativeToJson<String>(userUid);
    return json;
  }

  GetAllMyPredictionsVariables({
    required this.userUid,
  });
}

