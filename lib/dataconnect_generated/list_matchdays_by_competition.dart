part of 'generated.dart';

class ListMatchdaysByCompetitionVariablesBuilder {
  String competitionId;

  final FirebaseDataConnect _dataConnect;
  ListMatchdaysByCompetitionVariablesBuilder(this._dataConnect, {required  this.competitionId,});
  Deserializer<ListMatchdaysByCompetitionData> dataDeserializer = (dynamic json)  => ListMatchdaysByCompetitionData.fromJson(jsonDecode(json));
  Serializer<ListMatchdaysByCompetitionVariables> varsSerializer = (ListMatchdaysByCompetitionVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListMatchdaysByCompetitionData, ListMatchdaysByCompetitionVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListMatchdaysByCompetitionData, ListMatchdaysByCompetitionVariables> ref() {
    ListMatchdaysByCompetitionVariables vars= ListMatchdaysByCompetitionVariables(competitionId: competitionId,);
    return _dataConnect.query("ListMatchdaysByCompetition", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListMatchdaysByCompetitionMatches {
  final String? matchday;
  final Timestamp kickOffTime;
  final String status;
  final bool? predictionOpen;
  ListMatchdaysByCompetitionMatches.fromJson(dynamic json):
  
  matchday = json['matchday'] == null ? null : nativeFromJson<String>(json['matchday']),
  kickOffTime = Timestamp.fromJson(json['kickOffTime']),
  status = nativeFromJson<String>(json['status']),
  predictionOpen = json['predictionOpen'] == null ? null : nativeFromJson<bool>(json['predictionOpen']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchdaysByCompetitionMatches otherTyped = other as ListMatchdaysByCompetitionMatches;
    return matchday == otherTyped.matchday && 
    kickOffTime == otherTyped.kickOffTime && 
    status == otherTyped.status && 
    predictionOpen == otherTyped.predictionOpen;
    
  }
  @override
  int get hashCode => Object.hashAll([matchday.hashCode, kickOffTime.hashCode, status.hashCode, predictionOpen.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (matchday != null) {
      json['matchday'] = nativeToJson<String?>(matchday);
    }
    json['kickOffTime'] = kickOffTime.toJson();
    json['status'] = nativeToJson<String>(status);
    if (predictionOpen != null) {
      json['predictionOpen'] = nativeToJson<bool?>(predictionOpen);
    }
    return json;
  }

  ListMatchdaysByCompetitionMatches({
    this.matchday,
    required this.kickOffTime,
    required this.status,
    this.predictionOpen,
  });
}

@immutable
class ListMatchdaysByCompetitionData {
  final List<ListMatchdaysByCompetitionMatches> matches;
  ListMatchdaysByCompetitionData.fromJson(dynamic json):
  
  matches = (json['matches'] as List<dynamic>)
        .map((e) => ListMatchdaysByCompetitionMatches.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchdaysByCompetitionData otherTyped = other as ListMatchdaysByCompetitionData;
    return matches == otherTyped.matches;
    
  }
  @override
  int get hashCode => matches.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['matches'] = matches.map((e) => e.toJson()).toList();
    return json;
  }

  ListMatchdaysByCompetitionData({
    required this.matches,
  });
}

@immutable
class ListMatchdaysByCompetitionVariables {
  final String competitionId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListMatchdaysByCompetitionVariables.fromJson(Map<String, dynamic> json):
  
  competitionId = nativeFromJson<String>(json['competitionId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchdaysByCompetitionVariables otherTyped = other as ListMatchdaysByCompetitionVariables;
    return competitionId == otherTyped.competitionId;
    
  }
  @override
  int get hashCode => competitionId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['competitionId'] = nativeToJson<String>(competitionId);
    return json;
  }

  ListMatchdaysByCompetitionVariables({
    required this.competitionId,
  });
}

