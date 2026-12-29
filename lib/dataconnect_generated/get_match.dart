part of 'generated.dart';

class GetMatchVariablesBuilder {
  String matchId;

  final FirebaseDataConnect _dataConnect;
  GetMatchVariablesBuilder(this._dataConnect, {required  this.matchId,});
  Deserializer<GetMatchData> dataDeserializer = (dynamic json)  => GetMatchData.fromJson(jsonDecode(json));
  Serializer<GetMatchVariables> varsSerializer = (GetMatchVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetMatchData, GetMatchVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetMatchData, GetMatchVariables> ref() {
    GetMatchVariables vars= GetMatchVariables(matchId: matchId,);
    return _dataConnect.query("GetMatch", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetMatchMatch {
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
  final GetMatchMatchHomeTeam homeTeam;
  final GetMatchMatchAwayTeam awayTeam;
  final GetMatchMatchCompetition competition;
  final int? piaHomeWinPts;
  final int? piaDrawPts;
  final int? piaAwayWinPts;
  final bool piaLocked;
  final bool? piaFallback;
  GetMatchMatch.fromJson(dynamic json):
  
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
  homeTeam = GetMatchMatchHomeTeam.fromJson(json['homeTeam']),
  awayTeam = GetMatchMatchAwayTeam.fromJson(json['awayTeam']),
  competition = GetMatchMatchCompetition.fromJson(json['competition']),
  piaHomeWinPts = json['piaHomeWinPts'] == null ? null : nativeFromJson<int>(json['piaHomeWinPts']),
  piaDrawPts = json['piaDrawPts'] == null ? null : nativeFromJson<int>(json['piaDrawPts']),
  piaAwayWinPts = json['piaAwayWinPts'] == null ? null : nativeFromJson<int>(json['piaAwayWinPts']),
  piaLocked = nativeFromJson<bool>(json['piaLocked']),
  piaFallback = json['piaFallback'] == null ? null : nativeFromJson<bool>(json['piaFallback']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMatchMatch otherTyped = other as GetMatchMatch;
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
    homeTeam == otherTyped.homeTeam && 
    awayTeam == otherTyped.awayTeam && 
    competition == otherTyped.competition && 
    piaHomeWinPts == otherTyped.piaHomeWinPts && 
    piaDrawPts == otherTyped.piaDrawPts && 
    piaAwayWinPts == otherTyped.piaAwayWinPts && 
    piaLocked == otherTyped.piaLocked && 
    piaFallback == otherTyped.piaFallback;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, kickOffTime.hashCode, status.hashCode, homeScore.hashCode, awayScore.hashCode, regulationHomeScore.hashCode, regulationAwayScore.hashCode, venue.hashCode, matchday.hashCode, minute.hashCode, predictionOpen.hashCode, homeTeam.hashCode, awayTeam.hashCode, competition.hashCode, piaHomeWinPts.hashCode, piaDrawPts.hashCode, piaAwayWinPts.hashCode, piaLocked.hashCode, piaFallback.hashCode]);
  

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
    json['homeTeam'] = homeTeam.toJson();
    json['awayTeam'] = awayTeam.toJson();
    json['competition'] = competition.toJson();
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
    return json;
  }

  GetMatchMatch({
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
    required this.homeTeam,
    required this.awayTeam,
    required this.competition,
    this.piaHomeWinPts,
    this.piaDrawPts,
    this.piaAwayWinPts,
    required this.piaLocked,
    this.piaFallback,
  });
}

@immutable
class GetMatchMatchHomeTeam {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  GetMatchMatchHomeTeam.fromJson(dynamic json):
  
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

    final GetMatchMatchHomeTeam otherTyped = other as GetMatchMatchHomeTeam;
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

  GetMatchMatchHomeTeam({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class GetMatchMatchAwayTeam {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  GetMatchMatchAwayTeam.fromJson(dynamic json):
  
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

    final GetMatchMatchAwayTeam otherTyped = other as GetMatchMatchAwayTeam;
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

  GetMatchMatchAwayTeam({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class GetMatchMatchCompetition {
  final String id;
  final String name;
  GetMatchMatchCompetition.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMatchMatchCompetition otherTyped = other as GetMatchMatchCompetition;
    return id == otherTyped.id && 
    name == otherTyped.name;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    return json;
  }

  GetMatchMatchCompetition({
    required this.id,
    required this.name,
  });
}

@immutable
class GetMatchData {
  final GetMatchMatch? match;
  GetMatchData.fromJson(dynamic json):
  
  match = json['match'] == null ? null : GetMatchMatch.fromJson(json['match']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMatchData otherTyped = other as GetMatchData;
    return match == otherTyped.match;
    
  }
  @override
  int get hashCode => match.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (match != null) {
      json['match'] = match!.toJson();
    }
    return json;
  }

  GetMatchData({
    this.match,
  });
}

@immutable
class GetMatchVariables {
  final String matchId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetMatchVariables.fromJson(Map<String, dynamic> json):
  
  matchId = nativeFromJson<String>(json['matchId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMatchVariables otherTyped = other as GetMatchVariables;
    return matchId == otherTyped.matchId;
    
  }
  @override
  int get hashCode => matchId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['matchId'] = nativeToJson<String>(matchId);
    return json;
  }

  GetMatchVariables({
    required this.matchId,
  });
}

