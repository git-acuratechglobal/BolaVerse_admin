part of 'generated.dart';

class GetLeagueByJoinCodeVariablesBuilder {
  String joinCode;

  final FirebaseDataConnect _dataConnect;
  GetLeagueByJoinCodeVariablesBuilder(this._dataConnect, {required  this.joinCode,});
  Deserializer<GetLeagueByJoinCodeData> dataDeserializer = (dynamic json)  => GetLeagueByJoinCodeData.fromJson(jsonDecode(json));
  Serializer<GetLeagueByJoinCodeVariables> varsSerializer = (GetLeagueByJoinCodeVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetLeagueByJoinCodeData, GetLeagueByJoinCodeVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetLeagueByJoinCodeData, GetLeagueByJoinCodeVariables> ref() {
    GetLeagueByJoinCodeVariables vars= GetLeagueByJoinCodeVariables(joinCode: joinCode,);
    return _dataConnect.query("GetLeagueByJoinCode", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetLeagueByJoinCodeLeague {
  final String id;
  final String name;
  final bool isPublic;
  final bool isGlobal;
  final String? joinCode;
  final int? maxMembers;
  final String? description;
  final String? avatarKey;
  final Timestamp createdAt;
  final List<GetLeagueByJoinCodeLeagueLeagueMembershipsOnLeague> leagueMemberships_on_league;
  final GetLeagueByJoinCodeLeagueCompetition? competition;
  final GetLeagueByJoinCodeLeagueCreator? creator;
  GetLeagueByJoinCodeLeague.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  isPublic = nativeFromJson<bool>(json['isPublic']),
  isGlobal = nativeFromJson<bool>(json['isGlobal']),
  joinCode = json['joinCode'] == null ? null : nativeFromJson<String>(json['joinCode']),
  maxMembers = json['maxMembers'] == null ? null : nativeFromJson<int>(json['maxMembers']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  avatarKey = json['avatarKey'] == null ? null : nativeFromJson<String>(json['avatarKey']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  leagueMemberships_on_league = (json['leagueMemberships_on_league'] as List<dynamic>)
        .map((e) => GetLeagueByJoinCodeLeagueLeagueMembershipsOnLeague.fromJson(e))
        .toList(),
  competition = json['competition'] == null ? null : GetLeagueByJoinCodeLeagueCompetition.fromJson(json['competition']),
  creator = json['creator'] == null ? null : GetLeagueByJoinCodeLeagueCreator.fromJson(json['creator']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueByJoinCodeLeague otherTyped = other as GetLeagueByJoinCodeLeague;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    isPublic == otherTyped.isPublic && 
    isGlobal == otherTyped.isGlobal && 
    joinCode == otherTyped.joinCode && 
    maxMembers == otherTyped.maxMembers && 
    description == otherTyped.description && 
    avatarKey == otherTyped.avatarKey && 
    createdAt == otherTyped.createdAt && 
    leagueMemberships_on_league == otherTyped.leagueMemberships_on_league && 
    competition == otherTyped.competition && 
    creator == otherTyped.creator;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, isPublic.hashCode, isGlobal.hashCode, joinCode.hashCode, maxMembers.hashCode, description.hashCode, avatarKey.hashCode, createdAt.hashCode, leagueMemberships_on_league.hashCode, competition.hashCode, creator.hashCode]);
  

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
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    if (avatarKey != null) {
      json['avatarKey'] = nativeToJson<String?>(avatarKey);
    }
    json['createdAt'] = createdAt.toJson();
    json['leagueMemberships_on_league'] = leagueMemberships_on_league.map((e) => e.toJson()).toList();
    if (competition != null) {
      json['competition'] = competition!.toJson();
    }
    if (creator != null) {
      json['creator'] = creator!.toJson();
    }
    return json;
  }

  GetLeagueByJoinCodeLeague({
    required this.id,
    required this.name,
    required this.isPublic,
    required this.isGlobal,
    this.joinCode,
    this.maxMembers,
    this.description,
    this.avatarKey,
    required this.createdAt,
    required this.leagueMemberships_on_league,
    this.competition,
    this.creator,
  });
}

@immutable
class GetLeagueByJoinCodeLeagueLeagueMembershipsOnLeague {
  final int count_;
  GetLeagueByJoinCodeLeagueLeagueMembershipsOnLeague.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueByJoinCodeLeagueLeagueMembershipsOnLeague otherTyped = other as GetLeagueByJoinCodeLeagueLeagueMembershipsOnLeague;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  GetLeagueByJoinCodeLeagueLeagueMembershipsOnLeague({
    required this.count_,
  });
}

@immutable
class GetLeagueByJoinCodeLeagueCompetition {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  GetLeagueByJoinCodeLeagueCompetition.fromJson(dynamic json):
  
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

    final GetLeagueByJoinCodeLeagueCompetition otherTyped = other as GetLeagueByJoinCodeLeagueCompetition;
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

  GetLeagueByJoinCodeLeagueCompetition({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
  });
}

@immutable
class GetLeagueByJoinCodeLeagueCreator {
  final String uid;
  final String username;
  GetLeagueByJoinCodeLeagueCreator.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueByJoinCodeLeagueCreator otherTyped = other as GetLeagueByJoinCodeLeagueCreator;
    return uid == otherTyped.uid && 
    username == otherTyped.username;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    json['username'] = nativeToJson<String>(username);
    return json;
  }

  GetLeagueByJoinCodeLeagueCreator({
    required this.uid,
    required this.username,
  });
}

@immutable
class GetLeagueByJoinCodeData {
  final GetLeagueByJoinCodeLeague? league;
  GetLeagueByJoinCodeData.fromJson(dynamic json):
  
  league = json['league'] == null ? null : GetLeagueByJoinCodeLeague.fromJson(json['league']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueByJoinCodeData otherTyped = other as GetLeagueByJoinCodeData;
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

  GetLeagueByJoinCodeData({
    this.league,
  });
}

@immutable
class GetLeagueByJoinCodeVariables {
  final String joinCode;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetLeagueByJoinCodeVariables.fromJson(Map<String, dynamic> json):
  
  joinCode = nativeFromJson<String>(json['joinCode']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetLeagueByJoinCodeVariables otherTyped = other as GetLeagueByJoinCodeVariables;
    return joinCode == otherTyped.joinCode;
    
  }
  @override
  int get hashCode => joinCode.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['joinCode'] = nativeToJson<String>(joinCode);
    return json;
  }

  GetLeagueByJoinCodeVariables({
    required this.joinCode,
  });
}

