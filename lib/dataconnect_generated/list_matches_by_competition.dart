part of 'generated.dart';

class ListMatchesByCompetitionVariablesBuilder {
  String competitionId;
  Optional<int> _limit = Optional.optional(nativeFromJson, nativeToJson);
  Optional<int> _offset = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  ListMatchesByCompetitionVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }
  ListMatchesByCompetitionVariablesBuilder offset(int? t) {
   _offset.value = t;
   return this;
  }

  ListMatchesByCompetitionVariablesBuilder(this._dataConnect, {required  this.competitionId,});
  Deserializer<ListMatchesByCompetitionData> dataDeserializer = (dynamic json)  => ListMatchesByCompetitionData.fromJson(jsonDecode(json));
  Serializer<ListMatchesByCompetitionVariables> varsSerializer = (ListMatchesByCompetitionVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListMatchesByCompetitionData, ListMatchesByCompetitionVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListMatchesByCompetitionData, ListMatchesByCompetitionVariables> ref() {
    ListMatchesByCompetitionVariables vars= ListMatchesByCompetitionVariables(competitionId: competitionId,limit: _limit,offset: _offset,);
    return _dataConnect.query("ListMatchesByCompetition", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListMatchesByCompetitionMatches {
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
  final ListMatchesByCompetitionMatchesHomeTeam homeTeam;
  final ListMatchesByCompetitionMatchesAwayTeam awayTeam;
  final List<ListMatchesByCompetitionMatchesMyPrediction> myPrediction;
  ListMatchesByCompetitionMatches.fromJson(dynamic json):
  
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
  homeTeam = ListMatchesByCompetitionMatchesHomeTeam.fromJson(json['homeTeam']),
  awayTeam = ListMatchesByCompetitionMatchesAwayTeam.fromJson(json['awayTeam']),
  myPrediction = (json['myPrediction'] as List<dynamic>)
        .map((e) => ListMatchesByCompetitionMatchesMyPrediction.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchesByCompetitionMatches otherTyped = other as ListMatchesByCompetitionMatches;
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
    homeTeam == otherTyped.homeTeam && 
    awayTeam == otherTyped.awayTeam && 
    myPrediction == otherTyped.myPrediction;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, kickOffTime.hashCode, status.hashCode, homeScore.hashCode, awayScore.hashCode, regulationHomeScore.hashCode, regulationAwayScore.hashCode, venue.hashCode, matchday.hashCode, minute.hashCode, predictionOpen.hashCode, piaHomeWinPts.hashCode, piaDrawPts.hashCode, piaAwayWinPts.hashCode, piaLocked.hashCode, homeTeam.hashCode, awayTeam.hashCode, myPrediction.hashCode]);
  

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
    json['homeTeam'] = homeTeam.toJson();
    json['awayTeam'] = awayTeam.toJson();
    json['myPrediction'] = myPrediction.map((e) => e.toJson()).toList();
    return json;
  }

  ListMatchesByCompetitionMatches({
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
    required this.homeTeam,
    required this.awayTeam,
    required this.myPrediction,
  });
}

@immutable
class ListMatchesByCompetitionMatchesHomeTeam {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  ListMatchesByCompetitionMatchesHomeTeam.fromJson(dynamic json):
  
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

    final ListMatchesByCompetitionMatchesHomeTeam otherTyped = other as ListMatchesByCompetitionMatchesHomeTeam;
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

  ListMatchesByCompetitionMatchesHomeTeam({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class ListMatchesByCompetitionMatchesAwayTeam {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  ListMatchesByCompetitionMatchesAwayTeam.fromJson(dynamic json):
  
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

    final ListMatchesByCompetitionMatchesAwayTeam otherTyped = other as ListMatchesByCompetitionMatchesAwayTeam;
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

  ListMatchesByCompetitionMatchesAwayTeam({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class ListMatchesByCompetitionMatchesMyPrediction {
  final int predictedHomeScore;
  final int predictedAwayScore;
  ListMatchesByCompetitionMatchesMyPrediction.fromJson(dynamic json):
  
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

    final ListMatchesByCompetitionMatchesMyPrediction otherTyped = other as ListMatchesByCompetitionMatchesMyPrediction;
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

  ListMatchesByCompetitionMatchesMyPrediction({
    required this.predictedHomeScore,
    required this.predictedAwayScore,
  });
}

@immutable
class ListMatchesByCompetitionData {
  final List<ListMatchesByCompetitionMatches> matches;
  ListMatchesByCompetitionData.fromJson(dynamic json):
  
  matches = (json['matches'] as List<dynamic>)
        .map((e) => ListMatchesByCompetitionMatches.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchesByCompetitionData otherTyped = other as ListMatchesByCompetitionData;
    return matches == otherTyped.matches;
    
  }
  @override
  int get hashCode => matches.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['matches'] = matches.map((e) => e.toJson()).toList();
    return json;
  }

  ListMatchesByCompetitionData({
    required this.matches,
  });
}

@immutable
class ListMatchesByCompetitionVariables {
  final String competitionId;
  late final Optional<int>limit;
  late final Optional<int>offset;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListMatchesByCompetitionVariables.fromJson(Map<String, dynamic> json):
  
  competitionId = nativeFromJson<String>(json['competitionId']) {
  
  
  
    limit = Optional.optional(nativeFromJson, nativeToJson);
    limit.value = json['limit'] == null ? null : nativeFromJson<int>(json['limit']);
  
  
    offset = Optional.optional(nativeFromJson, nativeToJson);
    offset.value = json['offset'] == null ? null : nativeFromJson<int>(json['offset']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListMatchesByCompetitionVariables otherTyped = other as ListMatchesByCompetitionVariables;
    return competitionId == otherTyped.competitionId && 
    limit == otherTyped.limit && 
    offset == otherTyped.offset;
    
  }
  @override
  int get hashCode => Object.hashAll([competitionId.hashCode, limit.hashCode, offset.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['competitionId'] = nativeToJson<String>(competitionId);
    if(limit.state == OptionalState.set) {
      json['limit'] = limit.toJson();
    }
    if(offset.state == OptionalState.set) {
      json['offset'] = offset.toJson();
    }
    return json;
  }

  ListMatchesByCompetitionVariables({
    required this.competitionId,
    required this.limit,
    required this.offset,
  });
}

