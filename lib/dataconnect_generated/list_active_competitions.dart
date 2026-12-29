part of 'generated.dart';

class ListActiveCompetitionsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  ListActiveCompetitionsVariablesBuilder(this._dataConnect, );
  Deserializer<ListActiveCompetitionsData> dataDeserializer = (dynamic json)  => ListActiveCompetitionsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<ListActiveCompetitionsData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<ListActiveCompetitionsData, void> ref() {
    
    return _dataConnect.query("ListActiveCompetitions", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class ListActiveCompetitionsCompetitions {
  final String id;
  final String apiId;
  final String name;
  final String country;
  final DateTime startDate;
  final DateTime endDate;
  final String? logoUrl;
  final String? description;
  final AnyValue? descriptions;
  final String? format;
  ListActiveCompetitionsCompetitions.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  apiId = nativeFromJson<String>(json['apiId']),
  name = nativeFromJson<String>(json['name']),
  country = nativeFromJson<String>(json['country']),
  startDate = nativeFromJson<DateTime>(json['startDate']),
  endDate = nativeFromJson<DateTime>(json['endDate']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  description = json['description'] == null ? null : nativeFromJson<String>(json['description']),
  descriptions = json['descriptions'] == null ? null : AnyValue.fromJson(json['descriptions']),
  format = json['format'] == null ? null : nativeFromJson<String>(json['format']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListActiveCompetitionsCompetitions otherTyped = other as ListActiveCompetitionsCompetitions;
    return id == otherTyped.id && 
    apiId == otherTyped.apiId && 
    name == otherTyped.name && 
    country == otherTyped.country && 
    startDate == otherTyped.startDate && 
    endDate == otherTyped.endDate && 
    logoUrl == otherTyped.logoUrl && 
    description == otherTyped.description && 
    descriptions == otherTyped.descriptions && 
    format == otherTyped.format;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, apiId.hashCode, name.hashCode, country.hashCode, startDate.hashCode, endDate.hashCode, logoUrl.hashCode, description.hashCode, descriptions.hashCode, format.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['apiId'] = nativeToJson<String>(apiId);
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
    if (format != null) {
      json['format'] = nativeToJson<String?>(format);
    }
    return json;
  }

  ListActiveCompetitionsCompetitions({
    required this.id,
    required this.apiId,
    required this.name,
    required this.country,
    required this.startDate,
    required this.endDate,
    this.logoUrl,
    this.description,
    this.descriptions,
    this.format,
  });
}

@immutable
class ListActiveCompetitionsData {
  final List<ListActiveCompetitionsCompetitions> competitions;
  ListActiveCompetitionsData.fromJson(dynamic json):
  
  competitions = (json['competitions'] as List<dynamic>)
        .map((e) => ListActiveCompetitionsCompetitions.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final ListActiveCompetitionsData otherTyped = other as ListActiveCompetitionsData;
    return competitions == otherTyped.competitions;
    
  }
  @override
  int get hashCode => competitions.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['competitions'] = competitions.map((e) => e.toJson()).toList();
    return json;
  }

  ListActiveCompetitionsData({
    required this.competitions,
  });
}

