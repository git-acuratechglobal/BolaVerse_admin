part of 'generated.dart';

class GetLeagueVariablesBuilder {
  String leagueId;

  final FirebaseDataConnect _dataConnect;
  GetLeagueVariablesBuilder(this._dataConnect, {required  this.leagueId,});
  Deserializer<GetLeagueData> dataDeserializer = (dynamic json)  => GetLeagueData.fromJson(jsonDecode(json));
  Serializer<GetLeagueVariables> varsSerializer = (GetLeagueVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetLeagueData, GetLeagueVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetLeagueData, GetLeagueVariables> ref() {
    GetLeagueVariables vars= GetLeagueVariables(leagueId: leagueId,);
    return _dataConnect.query("GetLeague", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetLeagueLeague {
  final String id;
  final String name;
  final bool isPublic;
  final bool isGlobal;
  final String? joinCode;
  final int? maxMembers;
  final String? avatarKey;
  final String? description;
  final Timestamp createdAt;
  final List<GetLeagueLeagueLeagueMembershipsOnLeague> leagueMemberships_on_league;
  final GetLeagueLeagueCompetition? competition;
  final GetLeagueLeagueCreator? creator;
  final GetLeagueLeagueLeagueRules? leagueRules;
  GetLeagueLeague.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  isPublic = nativeFromJson<bool>(json['isPublic']),
  isGlobal = nativeFromJson<bool>(json['isGlobal']),
  joinCode = json['joinCode'] == null ? null : nativeFromJson<String>(json['joinCode']),
  maxMembers = json['maxMembers'] == null ? null : nativeFromJson<int>(json['maxMembers']),
  avatarKey = json['avatarKey'] == null ? null : nativeFromJson<String>(json['avatarKey']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  leagueMemberships_on_league = (json['leagueMemberships_on_league'] as List<dynamic>)
        .map((e) => GetLeagueLeagueLeagueMembershipsOnLeague.fromJson(e))
        .toList(),
  competition = json['competition'] == null ? null : GetLeagueLeagueCompetition.fromJson(json['competition']),
  creator = json['creator'] == null ? null : GetLeagueLeagueCreator.fromJson(json['creator']),
  leagueRules = json['leagueRules'] == null ? null : GetLeagueLeagueLeagueRules.fromJson(json['leagueRules']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeague otherTyped = other as GetLeagueLeague;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    isPublic == otherTyped.isPublic && 
    isGlobal == otherTyped.isGlobal && 
    joinCode == otherTyped.joinCode && 
    maxMembers == otherTyped.maxMembers && 
    avatarKey == otherTyped.avatarKey && 
    description == otherTyped.description && 
    createdAt == otherTyped.createdAt && 
    leagueMemberships_on_league == otherTyped.leagueMemberships_on_league && 
    competition == otherTyped.competition && 
    creator == otherTyped.creator && 
    leagueRules == otherTyped.leagueRules;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, isPublic.hashCode, isGlobal.hashCode, joinCode.hashCode, maxMembers.hashCode, avatarKey.hashCode, description.hashCode, createdAt.hashCode, leagueMemberships_on_league.hashCode, competition.hashCode, creator.hashCode, leagueRules.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['isPublic'] = nativeToJson<bool>(isPublic);
    json['isGlobal'] = nativeToJson<bool>(isGlobal);
    if (joinCode != null) {
      json['joinCode'] = nativeToJson<String?>(joinCode);
    }
    if (maxMembers != null) {
      json['maxMembers'] = nativeToJson<int?>(maxMembers);
    }
    if (avatarKey != null) {
      json['avatarKey'] = nativeToJson<String?>(avatarKey);
    }
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    json['createdAt'] = createdAt.toJson();
    json['leagueMemberships_on_league'] = leagueMemberships_on_league.map((e) => e.toJson()).toList();
    if (competition != null) {
      json['competition'] = competition!.toJson();
    }
    if (creator != null) {
      json['creator'] = creator!.toJson();
    }
    if (leagueRules != null) {
      json['leagueRules'] = leagueRules!.toJson();
    }
    return json;
  }

  GetLeagueLeague({
    required this.id,
    required this.name,
    required this.isPublic,
    required this.isGlobal,
    this.joinCode,
    this.maxMembers,
    this.avatarKey,
    this.description,
    required this.createdAt,
    required this.leagueMemberships_on_league,
    this.competition,
    this.creator,
    this.leagueRules,
  });
}

@immutable
class GetLeagueLeagueLeagueMembershipsOnLeague {
  final int count_;
  GetLeagueLeagueLeagueMembershipsOnLeague.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeagueLeagueMembershipsOnLeague otherTyped = other as GetLeagueLeagueLeagueMembershipsOnLeague;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  GetLeagueLeagueLeagueMembershipsOnLeague({
    required this.count_,
  });
}

@immutable
class GetLeagueLeagueCompetition {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  final DateTime startDate;
  final DateTime endDate;
  final String? description;
  final AnyValue? descriptions;
  final String? format;
  final bool isActive;
  final GetLeagueLeagueCompetitionLastSeasonWinner? lastSeasonWinner;
  GetLeagueLeagueCompetition.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  country = nativeFromJson<String>(json['country']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  startDate = nativeFromJson<DateTime>(json['startDate']),
  endDate = nativeFromJson<DateTime>(json['endDate']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  descriptions = json['descriptions'] == null ? null : AnyValue.fromJson(json['descriptions']),
  format = json['format'] == null ? null : nativeFromJson<String>(json['format']),
  isActive = nativeFromJson<bool>(json['isActive']),
  lastSeasonWinner = json['lastSeasonWinner'] == null ? null : GetLeagueLeagueCompetitionLastSeasonWinner.fromJson(json['lastSeasonWinner']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeagueCompetition otherTyped = other as GetLeagueLeagueCompetition;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    country == otherTyped.country && 
    logoUrl == otherTyped.logoUrl && 
    startDate == otherTyped.startDate && 
    endDate == otherTyped.endDate && 
    description == otherTyped.description && 
    descriptions == otherTyped.descriptions && 
    format == otherTyped.format && 
    isActive == otherTyped.isActive && 
    lastSeasonWinner == otherTyped.lastSeasonWinner;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, country.hashCode, logoUrl.hashCode, startDate.hashCode, endDate.hashCode, description.hashCode, descriptions.hashCode, format.hashCode, isActive.hashCode, lastSeasonWinner.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['country'] = nativeToJson<String>(country);
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    json['startDate'] = nativeToJson<DateTime>(startDate);
    json['endDate'] = nativeToJson<DateTime>(endDate);
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    if (descriptions != null) {
      json['descriptions'] = descriptions!.toJson();
    }
    if (format != null) {
      json['format'] = nativeToJson<String?>(format);
    }
    json['isActive'] = nativeToJson<bool>(isActive);
    if (lastSeasonWinner != null) {
      json['lastSeasonWinner'] = lastSeasonWinner!.toJson();
    }
    return json;
  }

  GetLeagueLeagueCompetition({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
    required this.startDate,
    required this.endDate,
    this.description,
    this.descriptions,
    this.format,
    required this.isActive,
    this.lastSeasonWinner,
  });
}

@immutable
class GetLeagueLeagueCompetitionLastSeasonWinner {
  final String id;
  final String name;
  final String? logoUrl;
  final String? flagUrl;
  GetLeagueLeagueCompetitionLastSeasonWinner.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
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

    final GetLeagueLeagueCompetitionLastSeasonWinner otherTyped = other as GetLeagueLeagueCompetitionLastSeasonWinner;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    logoUrl == otherTyped.logoUrl && 
    flagUrl == otherTyped.flagUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, logoUrl.hashCode, flagUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    if (flagUrl != null) {
      json['flagUrl'] = nativeToJson<String?>(flagUrl);
    }
    return json;
  }

  GetLeagueLeagueCompetitionLastSeasonWinner({
    required this.id,
    required this.name,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class GetLeagueLeagueCreator {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  GetLeagueLeagueCreator.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeagueCreator otherTyped = other as GetLeagueLeagueCreator;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode]);
  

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
    return json;
  }

  GetLeagueLeagueCreator({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class GetLeagueLeagueLeagueRules {
  final String id;
  final String type;
  final String? matchday;
  final String? status;
  final GetLeagueLeagueLeagueRulesCompetition? competition;
  GetLeagueLeagueLeagueRules.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  type = nativeFromJson<String>(json['type']),
  matchday = json['matchday'] == null ? null : nativeFromJson<String>(json['matchday']),
  status = json['status'] == null ? null : nativeFromJson<String>(json['status']),
  competition = json['competition'] == null ? null : GetLeagueLeagueLeagueRulesCompetition.fromJson(json['competition']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeagueLeagueRules otherTyped = other as GetLeagueLeagueLeagueRules;
    return id == otherTyped.id && 
    type == otherTyped.type && 
    matchday == otherTyped.matchday && 
    status == otherTyped.status && 
    competition == otherTyped.competition;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, type.hashCode, matchday.hashCode, status.hashCode, competition.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['type'] = nativeToJson<String>(type);
    if (matchday != null) {
      json['matchday'] = nativeToJson<String?>(matchday);
    }
    if (status != null) {
      json['status'] = nativeToJson<String?>(status);
    }
    if (competition != null) {
      json['competition'] = competition!.toJson();
    }
    return json;
  }

  GetLeagueLeagueLeagueRules({
    required this.id,
    required this.type,
    this.matchday,
    this.status,
    this.competition,
  });
}

@immutable
class GetLeagueLeagueLeagueRulesCompetition {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  GetLeagueLeagueLeagueRulesCompetition.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  country = nativeFromJson<String>(json['country']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueLeagueLeagueRulesCompetition otherTyped = other as GetLeagueLeagueLeagueRulesCompetition;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    country == otherTyped.country && 
    logoUrl == otherTyped.logoUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, country.hashCode, logoUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['country'] = nativeToJson<String>(country);
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    return json;
  }

  GetLeagueLeagueLeagueRulesCompetition({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
  });
}

@immutable
class GetLeagueData {
  final GetLeagueLeague? league;
  GetLeagueData.fromJson(dynamic json):
  
  league = json['league'] == null ? null : GetLeagueLeague.fromJson(json['league']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueData otherTyped = other as GetLeagueData;
    return league == otherTyped.league;
    
  }
  @override
  int get hashCode => league.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (league != null) {
      json['league'] = league!.toJson();
    }
    return json;
  }

  GetLeagueData({
    this.league,
  });
}

@immutable
class GetLeagueVariables {
  final String leagueId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetLeagueVariables.fromJson(Map<String, dynamic> json):
  
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueVariables otherTyped = other as GetLeagueVariables;
    return leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => leagueId.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  GetLeagueVariables({
    required this.leagueId,
  });
}

