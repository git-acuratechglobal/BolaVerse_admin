part of 'generated.dart';

class GetMyLeaguesVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetMyLeaguesVariablesBuilder(this._dataConnect, );
  Deserializer<GetMyLeaguesData> dataDeserializer = (dynamic json)  => GetMyLeaguesData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetMyLeaguesData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetMyLeaguesData, void> ref() {
    
    return _dataConnect.query("GetMyLeagues", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetMyLeaguesLeagueMemberships {
  final int? points;
  final int? rank;
  final bool isAdmin;
  final Timestamp joinedAt;
  final GetMyLeaguesLeagueMembershipsLeague league;
  GetMyLeaguesLeagueMemberships.fromJson(dynamic json):
  
  points = json['points'] == null ? null : nativeFromJson<int>(json['points']),
  rank = json['rank'] == null ? null : nativeFromJson<int>(json['rank']),
  isAdmin = nativeFromJson<bool>(json['isAdmin']),
  joinedAt = Timestamp.fromJson(json['joinedAt']),
  league = GetMyLeaguesLeagueMembershipsLeague.fromJson(json['league']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyLeaguesLeagueMemberships otherTyped = other as GetMyLeaguesLeagueMemberships;
    return points == otherTyped.points && 
    rank == otherTyped.rank && 
    isAdmin == otherTyped.isAdmin && 
    joinedAt == otherTyped.joinedAt && 
    league == otherTyped.league;
    
  }
  @override
  int get hashCode => Object.hashAll([points.hashCode, rank.hashCode, isAdmin.hashCode, joinedAt.hashCode, league.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (points != null) {
      json['points'] = nativeToJson<int?>(points);
    }
    if (rank != null) {
      json['rank'] = nativeToJson<int?>(rank);
    }
    json['isAdmin'] = nativeToJson<bool>(isAdmin);
    json['joinedAt'] = joinedAt.toJson();
    json['league'] = league.toJson();
    return json;
  }

  GetMyLeaguesLeagueMemberships({
    this.points,
    this.rank,
    required this.isAdmin,
    required this.joinedAt,
    required this.league,
  });
}

@immutable
class GetMyLeaguesLeagueMembershipsLeague {
  final String id;
  final String name;
  final String? joinCode;
  final bool isPublic;
  final bool isGlobal;
  final String? avatarKey;
  final int? maxMembers;
  final List<GetMyLeaguesLeagueMembershipsLeagueLeagueMembershipsOnLeague> leagueMemberships_on_league;
  final GetMyLeaguesLeagueMembershipsLeagueCompetition? competition;
  GetMyLeaguesLeagueMembershipsLeague.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  joinCode = json['joinCode'] == null ? null : nativeFromJson<String>(json['joinCode']),
  isPublic = nativeFromJson<bool>(json['isPublic']),
  isGlobal = nativeFromJson<bool>(json['isGlobal']),
  avatarKey = json['avatarKey'] == null ? null : nativeFromJson<String>(json['avatarKey']),
  maxMembers = json['maxMembers'] == null ? null : nativeFromJson<int>(json['maxMembers']),
  leagueMemberships_on_league = (json['leagueMemberships_on_league'] as List<dynamic>)
        .map((e) => GetMyLeaguesLeagueMembershipsLeagueLeagueMembershipsOnLeague.fromJson(e))
        .toList(),
  competition = json['competition'] == null ? null : GetMyLeaguesLeagueMembershipsLeagueCompetition.fromJson(json['competition']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyLeaguesLeagueMembershipsLeague otherTyped = other as GetMyLeaguesLeagueMembershipsLeague;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    joinCode == otherTyped.joinCode && 
    isPublic == otherTyped.isPublic && 
    isGlobal == otherTyped.isGlobal && 
    avatarKey == otherTyped.avatarKey && 
    maxMembers == otherTyped.maxMembers && 
    leagueMemberships_on_league == otherTyped.leagueMemberships_on_league && 
    competition == otherTyped.competition;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, joinCode.hashCode, isPublic.hashCode, isGlobal.hashCode, avatarKey.hashCode, maxMembers.hashCode, leagueMemberships_on_league.hashCode, competition.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (joinCode != null) {
      json['joinCode'] = nativeToJson<String?>(joinCode);
    }
    json['isPublic'] = nativeToJson<bool>(isPublic);
    json['isGlobal'] = nativeToJson<bool>(isGlobal);
    if (avatarKey != null) {
      json['avatarKey'] = nativeToJson<String?>(avatarKey);
    }
    if (maxMembers != null) {
      json['maxMembers'] = nativeToJson<int?>(maxMembers);
    }
    json['leagueMemberships_on_league'] = leagueMemberships_on_league.map((e) => e.toJson()).toList();
    if (competition != null) {
      json['competition'] = competition!.toJson();
    }
    return json;
  }

  GetMyLeaguesLeagueMembershipsLeague({
    required this.id,
    required this.name,
    this.joinCode,
    required this.isPublic,
    required this.isGlobal,
    this.avatarKey,
    this.maxMembers,
    required this.leagueMemberships_on_league,
    this.competition,
  });
}

@immutable
class GetMyLeaguesLeagueMembershipsLeagueLeagueMembershipsOnLeague {
  final int count_;
  GetMyLeaguesLeagueMembershipsLeagueLeagueMembershipsOnLeague.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyLeaguesLeagueMembershipsLeagueLeagueMembershipsOnLeague otherTyped = other as GetMyLeaguesLeagueMembershipsLeagueLeagueMembershipsOnLeague;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  GetMyLeaguesLeagueMembershipsLeagueLeagueMembershipsOnLeague({
    required this.count_,
  });
}

@immutable
class GetMyLeaguesLeagueMembershipsLeagueCompetition {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  GetMyLeaguesLeagueMembershipsLeagueCompetition.fromJson(dynamic json):
  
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

    final GetMyLeaguesLeagueMembershipsLeagueCompetition otherTyped = other as GetMyLeaguesLeagueMembershipsLeagueCompetition;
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

  GetMyLeaguesLeagueMembershipsLeagueCompetition({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
  });
}

@immutable
class GetMyLeaguesData {
  final List<GetMyLeaguesLeagueMemberships> leagueMemberships;
  GetMyLeaguesData.fromJson(dynamic json):
  
  leagueMemberships = (json['leagueMemberships'] as List<dynamic>)
        .map((e) => GetMyLeaguesLeagueMemberships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyLeaguesData otherTyped = other as GetMyLeaguesData;
    return leagueMemberships == otherTyped.leagueMemberships;
    
  }
  @override
  int get hashCode => leagueMemberships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueMemberships'] = leagueMemberships.map((e) => e.toJson()).toList();
    return json;
  }

  GetMyLeaguesData({
    required this.leagueMemberships,
  });
}

