part of 'generated.dart';

class ListTeamsVariablesBuilder {
  Optional<List<String>> _teamIds = Optional.optional(listDeserializer(nativeFromJson), listSerializer(nativeToJson));

  final FirebaseDataConnect _dataConnect;
  ListTeamsVariablesBuilder teamIds(List<String>? t) {
   _teamIds.value = t;
   return this;
  }

  ListTeamsVariablesBuilder(this._dataConnect, );
  Deserializer<ListTeamsData> dataDeserializer = (dynamic json)  => ListTeamsData.fromJson(jsonDecode(json));
  Serializer<ListTeamsVariables> varsSerializer = (ListTeamsVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<ListTeamsData, ListTeamsVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListTeamsData, ListTeamsVariables> ref() {
    ListTeamsVariables vars= ListTeamsVariables(teamIds: _teamIds,);
    return _dataConnect.query("ListTeams", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class ListTeamsTeams {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String country;
  ListTeamsTeams.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  shortName = json['shortName'] == null ? null : nativeFromJson<String>(json['shortName']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  country = nativeFromJson<String>(json['country']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTeamsTeams otherTyped = other as ListTeamsTeams;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    shortName == otherTyped.shortName && 
    logoUrl == otherTyped.logoUrl && 
    country == otherTyped.country;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, shortName.hashCode, logoUrl.hashCode, country.hashCode]);
  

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
    json['country'] = nativeToJson<String>(country);
    return json;
  }

  ListTeamsTeams({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    required this.country,
  });
}

@immutable
class ListTeamsData {
  final List<ListTeamsTeams> teams;
  ListTeamsData.fromJson(dynamic json):
  
  teams = (json['teams'] as List<dynamic>)
        .map((e) => ListTeamsTeams.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTeamsData otherTyped = other as ListTeamsData;
    return teams == otherTyped.teams;
    
  }
  @override
  int get hashCode => teams.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['teams'] = teams.map((e) => e.toJson()).toList();
    return json;
  }

  ListTeamsData({
    required this.teams,
  });
}

@immutable
class ListTeamsVariables {
  late final Optional<List<String>>teamIds;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  ListTeamsVariables.fromJson(Map<String, dynamic> json) {
  
  
    teamIds = Optional.optional(listDeserializer(nativeFromJson), listSerializer(nativeToJson));
    teamIds.value = json['teamIds'] == null ? null : (json['teamIds'] as List<dynamic>)
        .map((e) => nativeFromJson<String>(e))
        .toList();
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListTeamsVariables otherTyped = other as ListTeamsVariables;
    return teamIds == otherTyped.teamIds;
    
  }
  @override
  int get hashCode => teamIds.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if(teamIds.state == OptionalState.set) {
      json['teamIds'] = teamIds.toJson();
    }
    return json;
  }

  ListTeamsVariables({
    required this.teamIds,
  });
}

