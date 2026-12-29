part of 'generated.dart';

class ListMatchesByCompetitionAndMatchdayVariablesBuilder {
  String competitionId;
  String matchday;

  final FirebaseDataConnect _dataConnect;
  ListMatchesByCompetitionAndMatchdayVariablesBuilder(this._dataConnect, {required  this.competitionId,required  this.matchday,});
  Deserializer<ListMatchesByCompetitionAndMatchdayData> dataDeserializer = (dynamic json)  => ListMatchesByCompetitionAndMatchdayData.fromJson(jsonDecode(json));
  Serializer<ListMatchesByCompetitionAndMatchdayVariables> varsSerializer = (ListMatchesByCompetitionAndMatchdayVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListMatchesByCompetitionAndMatchdayData, ListMatchesByCompetitionAndMatchdayVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListMatchesByCompetitionAndMatchdayData, ListMatchesByCompetitionAndMatchdayVariables> ref() {
    ListMatchesByCompetitionAndMatchdayVariables vars= ListMatchesByCompetitionAndMatchdayVariables(competitionId: competitionId,matchday: matchday,);
    return _dataConnect.query("ListMatchesByCompetitionAndMatchday", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListMatchesByCompetitionAndMatchdayMatches {
  final String id;
  final Timestamp kickOffTime;
  final String status;
  final int? homeScore;
  final int? awayScore;
  final int? regulationHomeScore;
  final int? regulationAwayScore;
  final String? venue;
  final String? matchday;
  final int? minute;
  final bool? predictionOpen;
  final int? piaHomeWinPts;
  final int? piaDrawPts;
  final int? piaAwayWinPts;
  final bool piaLocked;
  final bool? piaFallback;
  final ListMatchesByCompetitionAndMatchdayMatchesHomeTeam homeTeam;
  final ListMatchesByCompetitionAndMatchdayMatchesAwayTeam awayTeam;
  final List<ListMatchesByCompetitionAndMatchdayMatchesGwPrediction> gwPrediction;
  ListMatchesByCompetitionAndMatchdayMatches.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  kickOffTime = Timestamp.fromJson(json['kickOffTime']),
  status = nativeFromJson<String>(json['status']),
  homeScore = json['homeScore'] == null ? null : nativeFromJson<int>(json['homeScore']),
  awayScore = json['awayScore'] == null ? null : nativeFromJson<int>(json['awayScore']),
  regulationHomeScore = json['regulationHomeScore'] == null ? null : nativeFromJson<int>(json['regulationHomeScore']),
  regulationAwayScore = json['regulationAwayScore'] == null ? null : nativeFromJson<int>(json['regulationAwayScore']),
  venue = json['venue'] == null ? null : nativeFromJson<String>(json['venue']),
  matchday = json['matchday'] == null ? null : nativeFromJson<String>(json['matchday']),
  minute = json['minute'] == null ? null : nativeFromJson<int>(json['minute']),
  predictionOpen = json['predictionOpen'] == null ? null : nativeFromJson<bool>(json['predictionOpen']),
  piaHomeWinPts = json['piaHomeWinPts'] == null ? null : nativeFromJson<int>(json['piaHomeWinPts']),
  piaDrawPts = json['piaDrawPts'] == null ? null : nativeFromJson<int>(json['piaDrawPts']),
  piaAwayWinPts = json['piaAwayWinPts'] == null ? null : nativeFromJson<int>(json['piaAwayWinPts']),
  piaLocked = nativeFromJson<bool>(json['piaLocked']),
  piaFallback = json['piaFallback'] == null ? null : nativeFromJson<bool>(json['piaFallback']),
  homeTeam = ListMatchesByCompetitionAndMatchdayMatchesHomeTeam.fromJson(json['homeTeam']),
  awayTeam = ListMatchesByCompetitionAndMatchdayMatchesAwayTeam.fromJson(json['awayTeam']),
  gwPrediction = (json['gwPrediction'] as List<dynamic>)
        .map((e) => ListMatchesByCompetitionAndMatchdayMatchesGwPrediction.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchesByCompetitionAndMatchdayMatches otherTyped = other as ListMatchesByCompetitionAndMatchdayMatches;
    return id == otherTyped.id && 
    kickOffTime == otherTyped.kickOffTime && 
    status == otherTyped.status && 
    homeScore == otherTyped.homeScore && 
    awayScore == otherTyped.awayScore && 
    regulationHomeScore == otherTyped.regulationHomeScore && 
    regulationAwayScore == otherTyped.regulationAwayScore && 
    venue == otherTyped.venue && 
    matchday == otherTyped.matchday && 
    minute == otherTyped.minute && 
    predictionOpen == otherTyped.predictionOpen && 
    piaHomeWinPts == otherTyped.piaHomeWinPts && 
    piaDrawPts == otherTyped.piaDrawPts && 
    piaAwayWinPts == otherTyped.piaAwayWinPts && 
    piaLocked == otherTyped.piaLocked && 
    piaFallback == otherTyped.piaFallback && 
    homeTeam == otherTyped.homeTeam && 
    awayTeam == otherTyped.awayTeam && 
    gwPrediction == otherTyped.gwPrediction;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, kickOffTime.hashCode, status.hashCode, homeScore.hashCode, awayScore.hashCode, regulationHomeScore.hashCode, regulationAwayScore.hashCode, venue.hashCode, matchday.hashCode, minute.hashCode, predictionOpen.hashCode, piaHomeWinPts.hashCode, piaDrawPts.hashCode, piaAwayWinPts.hashCode, piaLocked.hashCode, piaFallback.hashCode, homeTeam.hashCode, awayTeam.hashCode, gwPrediction.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['kickOffTime'] = kickOffTime.toJson();
    json['status'] = nativeToJson<String>(status);
    if (homeScore != null) {
      json['homeScore'] = nativeToJson<int?>(homeScore);
    }
    if (awayScore != null) {
      json['awayScore'] = nativeToJson<int?>(awayScore);
    }
    if (regulationHomeScore != null) {
      json['regulationHomeScore'] = nativeToJson<int?>(regulationHomeScore);
    }
    if (regulationAwayScore != null) {
      json['regulationAwayScore'] = nativeToJson<int?>(regulationAwayScore);
    }
    if (venue != null) {
      json['venue'] = nativeToJson<String?>(venue);
    }
    if (matchday != null) {
      json['matchday'] = nativeToJson<String?>(matchday);
    }
    if (minute != null) {
      json['minute'] = nativeToJson<int?>(minute);
    }
    if (predictionOpen != null) {
      json['predictionOpen'] = nativeToJson<bool?>(predictionOpen);
    }
    if (piaHomeWinPts != null) {
      json['piaHomeWinPts'] = nativeToJson<int?>(piaHomeWinPts);
    }
    if (piaDrawPts != null) {
      json['piaDrawPts'] = nativeToJson<int?>(piaDrawPts);
    }
    if (piaAwayWinPts != null) {
      json['piaAwayWinPts'] = nativeToJson<int?>(piaAwayWinPts);
    }
    json['piaLocked'] = nativeToJson<bool>(piaLocked);
    if (piaFallback != null) {
      json['piaFallback'] = nativeToJson<bool?>(piaFallback);
    }
    json['homeTeam'] = homeTeam.toJson();
    json['awayTeam'] = awayTeam.toJson();
    json['gwPrediction'] = gwPrediction.map((e) => e.toJson()).toList();
    return json;
  }

  ListMatchesByCompetitionAndMatchdayMatches({
    required this.id,
    required this.kickOffTime,
    required this.status,
    this.homeScore,
    this.awayScore,
    this.regulationHomeScore,
    this.regulationAwayScore,
    this.venue,
    this.matchday,
    this.minute,
    this.predictionOpen,
    this.piaHomeWinPts,
    this.piaDrawPts,
    this.piaAwayWinPts,
    required this.piaLocked,
    this.piaFallback,
    required this.homeTeam,
    required this.awayTeam,
    required this.gwPrediction,
  });
}

@immutable
class ListMatchesByCompetitionAndMatchdayMatchesHomeTeam {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  ListMatchesByCompetitionAndMatchdayMatchesHomeTeam.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  shortName = json['shortName'] == null ? null : nativeFromJson<String>(json['shortName']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  flagUrl = json['flagUrl'] == null ? null : nativeFromJson<String>(json['flagUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchesByCompetitionAndMatchdayMatchesHomeTeam otherTyped = other as ListMatchesByCompetitionAndMatchdayMatchesHomeTeam;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    shortName == otherTyped.shortName && 
    logoUrl == otherTyped.logoUrl && 
    flagUrl == otherTyped.flagUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, shortName.hashCode, logoUrl.hashCode, flagUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (shortName != null) {
      json['shortName'] = nativeToJson<String?>(shortName);
    }
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    if (flagUrl != null) {
      json['flagUrl'] = nativeToJson<String?>(flagUrl);
    }
    return json;
  }

  ListMatchesByCompetitionAndMatchdayMatchesHomeTeam({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class ListMatchesByCompetitionAndMatchdayMatchesAwayTeam {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  ListMatchesByCompetitionAndMatchdayMatchesAwayTeam.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  shortName = json['shortName'] == null ? null : nativeFromJson<String>(json['shortName']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  flagUrl = json['flagUrl'] == null ? null : nativeFromJson<String>(json['flagUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchesByCompetitionAndMatchdayMatchesAwayTeam otherTyped = other as ListMatchesByCompetitionAndMatchdayMatchesAwayTeam;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    shortName == otherTyped.shortName && 
    logoUrl == otherTyped.logoUrl && 
    flagUrl == otherTyped.flagUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, shortName.hashCode, logoUrl.hashCode, flagUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (shortName != null) {
      json['shortName'] = nativeToJson<String?>(shortName);
    }
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    if (flagUrl != null) {
      json['flagUrl'] = nativeToJson<String?>(flagUrl);
    }
    return json;
  }

  ListMatchesByCompetitionAndMatchdayMatchesAwayTeam({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class ListMatchesByCompetitionAndMatchdayMatchesGwPrediction {
  final int predictedHomeScore;
  final int predictedAwayScore;
  ListMatchesByCompetitionAndMatchdayMatchesGwPrediction.fromJson(dynamic json):
  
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

    final ListMatchesByCompetitionAndMatchdayMatchesGwPrediction otherTyped = other as ListMatchesByCompetitionAndMatchdayMatchesGwPrediction;
    return predictedHomeScore == otherTyped.predictedHomeScore && 
    predictedAwayScore == otherTyped.predictedAwayScore;
    
  }
  @override
  int get hashCode => Object.hashAll([predictedHomeScore.hashCode, predictedAwayScore.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['predictedHomeScore'] = nativeToJson<int>(predictedHomeScore);
    json['predictedAwayScore'] = nativeToJson<int>(predictedAwayScore);
    return json;
  }

  ListMatchesByCompetitionAndMatchdayMatchesGwPrediction({
    required this.predictedHomeScore,
    required this.predictedAwayScore,
  });
}

@immutable
class ListMatchesByCompetitionAndMatchdayData {
  final List<ListMatchesByCompetitionAndMatchdayMatches> matches;
  ListMatchesByCompetitionAndMatchdayData.fromJson(dynamic json):
  
  matches = (json['matches'] as List<dynamic>)
        .map((e) => ListMatchesByCompetitionAndMatchdayMatches.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchesByCompetitionAndMatchdayData otherTyped = other as ListMatchesByCompetitionAndMatchdayData;
    return matches == otherTyped.matches;
    
  }
  @override
  int get hashCode => matches.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['matches'] = matches.map((e) => e.toJson()).toList();
    return json;
  }

  ListMatchesByCompetitionAndMatchdayData({
    required this.matches,
  });
}

@immutable
class ListMatchesByCompetitionAndMatchdayVariables {
  final String competitionId;
  final String matchday;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListMatchesByCompetitionAndMatchdayVariables.fromJson(Map<String, dynamic> json):
  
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

    final ListMatchesByCompetitionAndMatchdayVariables otherTyped = other as ListMatchesByCompetitionAndMatchdayVariables;
    return competitionId == otherTyped.competitionId && 
    matchday == otherTyped.matchday;
    
  }
  @override
  int get hashCode => Object.hashAll([competitionId.hashCode, matchday.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['competitionId'] = nativeToJson<String>(competitionId);
    json['matchday'] = nativeToJson<String>(matchday);
    return json;
  }

  ListMatchesByCompetitionAndMatchdayVariables({
    required this.competitionId,
    required this.matchday,
  });
}

