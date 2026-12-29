part of 'generated.dart';

class ListAllCompetitionsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListAllCompetitionsVariablesBuilder(this._dataConnect, );
  Deserializer<ListAllCompetitionsData> dataDeserializer = (dynamic json)  => ListAllCompetitionsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListAllCompetitionsData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListAllCompetitionsData, void> ref() {
    
    return _dataConnect.query("ListAllCompetitions", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListAllCompetitionsCompetitions {
  final String id;
  final String name;
  final String country;
  final DateTime startDate;
  final DateTime endDate;
  final String? logoUrl;
  final String? description;
  final AnyValue? descriptions;
  final bool isActive;
  final String apiId;
  final String? format;
  final ListAllCompetitionsCompetitionsLastSeasonWinner? lastSeasonWinner;
  ListAllCompetitionsCompetitions.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  country = nativeFromJson<String>(json['country']),
  startDate = nativeFromJson<DateTime>(json['startDate']),
  endDate = nativeFromJson<DateTime>(json['endDate']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  descriptions = json['descriptions'] == null ? null : AnyValue.fromJson(json['descriptions']),
  isActive = nativeFromJson<bool>(json['isActive']),
  apiId = nativeFromJson<String>(json['apiId']),
  format = json['format'] == null ? null : nativeFromJson<String>(json['format']),
  lastSeasonWinner = json['lastSeasonWinner'] == null ? null : ListAllCompetitionsCompetitionsLastSeasonWinner.fromJson(json['lastSeasonWinner']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListAllCompetitionsCompetitions otherTyped = other as ListAllCompetitionsCompetitions;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    country == otherTyped.country && 
    startDate == otherTyped.startDate && 
    endDate == otherTyped.endDate && 
    logoUrl == otherTyped.logoUrl && 
    description == otherTyped.description && 
    descriptions == otherTyped.descriptions && 
    isActive == otherTyped.isActive && 
    apiId == otherTyped.apiId && 
    format == otherTyped.format && 
    lastSeasonWinner == otherTyped.lastSeasonWinner;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, country.hashCode, startDate.hashCode, endDate.hashCode, logoUrl.hashCode, description.hashCode, descriptions.hashCode, isActive.hashCode, apiId.hashCode, format.hashCode, lastSeasonWinner.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['country'] = nativeToJson<String>(country);
    json['startDate'] = nativeToJson<DateTime>(startDate);
    json['endDate'] = nativeToJson<DateTime>(endDate);
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    if (description != null) {
      json['description'] = nativeToJson<String?>(description);
    }
    if (descriptions != null) {
      json['descriptions'] = descriptions!.toJson();
    }
    json['isActive'] = nativeToJson<bool>(isActive);
    json['apiId'] = nativeToJson<String>(apiId);
    if (format != null) {
      json['format'] = nativeToJson<String?>(format);
    }
    if (lastSeasonWinner != null) {
      json['lastSeasonWinner'] = lastSeasonWinner!.toJson();
    }
    return json;
  }

  ListAllCompetitionsCompetitions({
    required this.id,
    required this.name,
    required this.country,
    required this.startDate,
    required this.endDate,
    this.logoUrl,
    this.description,
    this.descriptions,
    required this.isActive,
    required this.apiId,
    this.format,
    this.lastSeasonWinner,
  });
}

@immutable
class ListAllCompetitionsCompetitionsLastSeasonWinner {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  ListAllCompetitionsCompetitionsLastSeasonWinner.fromJson(dynamic json):
  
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

    final ListAllCompetitionsCompetitionsLastSeasonWinner otherTyped = other as ListAllCompetitionsCompetitionsLastSeasonWinner;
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

  ListAllCompetitionsCompetitionsLastSeasonWinner({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class ListAllCompetitionsData {
  final List<ListAllCompetitionsCompetitions> competitions;
  ListAllCompetitionsData.fromJson(dynamic json):
  
  competitions = (json['competitions'] as List<dynamic>)
        .map((e) => ListAllCompetitionsCompetitions.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListAllCompetitionsData otherTyped = other as ListAllCompetitionsData;
    return competitions == otherTyped.competitions;
    
  }
  @override
  int get hashCode => competitions.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['competitions'] = competitions.map((e) => e.toJson()).toList();
    return json;
  }

  ListAllCompetitionsData({
    required this.competitions,
  });
}

