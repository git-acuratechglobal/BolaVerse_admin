part of 'generated.dart';

class UpsertPredictionVariablesBuilder {
  String matchId;
  int predictedHomeScore;
  int predictedAwayScore;

  final FirebaseDataConnect _dataConnect;
  UpsertPredictionVariablesBuilder(this._dataConnect, {required  this.matchId,required  this.predictedHomeScore,required  this.predictedAwayScore,});
  Deserializer<UpsertPredictionData> dataDeserializer = (dynamic json)  => UpsertPredictionData.fromJson(jsonDecode(json));
  Serializer<UpsertPredictionVariables> varsSerializer = (UpsertPredictionVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpsertPredictionData, UpsertPredictionVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpsertPredictionData, UpsertPredictionVariables> ref() {
    UpsertPredictionVariables vars= UpsertPredictionVariables(matchId: matchId,predictedHomeScore: predictedHomeScore,predictedAwayScore: predictedAwayScore,);
    return _dataConnect.mutation("UpsertPrediction", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpsertPredictionPredictionUpsert {
  final String userUid;
  final String matchId;
  UpsertPredictionPredictionUpsert.fromJson(dynamic json):
  
  userUid = nativeFromJson<String>(json['userUid']),
  matchId = nativeFromJson<String>(json['matchId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertPredictionPredictionUpsert otherTyped = other as UpsertPredictionPredictionUpsert;
    return userUid == otherTyped.userUid && 
    matchId == otherTyped.matchId;
    
  }
  @override
  int get hashCode => Object.hashAll([userUid.hashCode, matchId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userUid'] = nativeToJson<String>(userUid);
    json['matchId'] = nativeToJson<String>(matchId);
    return json;
  }

  UpsertPredictionPredictionUpsert({
    required this.userUid,
    required this.matchId,
  });
}

@immutable
class UpsertPredictionData {
  final UpsertPredictionPredictionUpsert prediction_upsert;
  UpsertPredictionData.fromJson(dynamic json):
  
  prediction_upsert = UpsertPredictionPredictionUpsert.fromJson(json['prediction_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertPredictionData otherTyped = other as UpsertPredictionData;
    return prediction_upsert == otherTyped.prediction_upsert;
    
  }
  @override
  int get hashCode => prediction_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['prediction_upsert'] = prediction_upsert.toJson();
    return json;
  }

  UpsertPredictionData({
    required this.prediction_upsert,
  });
}

@immutable
class UpsertPredictionVariables {
  final String matchId;
  final int predictedHomeScore;
  final int predictedAwayScore;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpsertPredictionVariables.fromJson(Map<String, dynamic> json):
  
  matchId = nativeFromJson<String>(json['matchId']),
  predictedHomeScore = nativeFromJson<int>(json['predictedHomeScore']),
  predictedAwayScore = nativeFromJson<int>(json['predictedAwayScore']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertPredictionVariables otherTyped = other as UpsertPredictionVariables;
    return matchId == otherTyped.matchId && 
    predictedHomeScore == otherTyped.predictedHomeScore && 
    predictedAwayScore == otherTyped.predictedAwayScore;
    
  }
  @override
  int get hashCode => Object.hashAll([matchId.hashCode, predictedHomeScore.hashCode, predictedAwayScore.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['matchId'] = nativeToJson<String>(matchId);
    json['predictedHomeScore'] = nativeToJson<int>(predictedHomeScore);
    json['predictedAwayScore'] = nativeToJson<int>(predictedAwayScore);
    return json;
  }

  UpsertPredictionVariables({
    required this.matchId,
    required this.predictedHomeScore,
    required this.predictedAwayScore,
  });
}

