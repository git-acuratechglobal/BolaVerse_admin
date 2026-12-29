part of 'generated.dart';

class GetMyCompetitionRanksVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetMyCompetitionRanksVariablesBuilder(this._dataConnect, );
  Deserializer<GetMyCompetitionRanksData> dataDeserializer = (dynamic json)  => GetMyCompetitionRanksData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetMyCompetitionRanksData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetMyCompetitionRanksData, void> ref() {
    
    return _dataConnect.query("GetMyCompetitionRanks", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetMyCompetitionRanksCompetitions {
  final String id;
  final String name;
  final String country;
  final String? logoUrl;
  final bool isActive;
  final List<GetMyCompetitionRanksCompetitionsMyRank> myRank;
  final List<GetMyCompetitionRanksCompetitionsCompetitionRanksOnCompetition> competitionRanks_on_competition;
  GetMyCompetitionRanksCompetitions.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  country = nativeFromJson<String>(json['country']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  isActive = nativeFromJson<bool>(json['isActive']),
  myRank = (json['myRank'] as List<dynamic>)
        .map((e) => GetMyCompetitionRanksCompetitionsMyRank.fromJson(e))
        .toList(),
  competitionRanks_on_competition = (json['competitionRanks_on_competition'] as List<dynamic>)
        .map((e) => GetMyCompetitionRanksCompetitionsCompetitionRanksOnCompetition.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyCompetitionRanksCompetitions otherTyped = other as GetMyCompetitionRanksCompetitions;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    country == otherTyped.country && 
    logoUrl == otherTyped.logoUrl && 
    isActive == otherTyped.isActive && 
    myRank == otherTyped.myRank && 
    competitionRanks_on_competition == otherTyped.competitionRanks_on_competition;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, country.hashCode, logoUrl.hashCode, isActive.hashCode, myRank.hashCode, competitionRanks_on_competition.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    json['country'] = nativeToJson<String>(country);
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    json['isActive'] = nativeToJson<bool>(isActive);
    json['myRank'] = myRank.map((e) => e.toJson()).toList();
    json['competitionRanks_on_competition'] = competitionRanks_on_competition.map((e) => e.toJson()).toList();
    return json;
  }

  GetMyCompetitionRanksCompetitions({
    required this.id,
    required this.name,
    required this.country,
    this.logoUrl,
    required this.isActive,
    required this.myRank,
    required this.competitionRanks_on_competition,
  });
}

@immutable
class GetMyCompetitionRanksCompetitionsMyRank {
  final int points;
  final int rank;
  GetMyCompetitionRanksCompetitionsMyRank.fromJson(dynamic json):
  
  points = nativeFromJson<int>(json['points']),
  rank = nativeFromJson<int>(json['rank']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyCompetitionRanksCompetitionsMyRank otherTyped = other as GetMyCompetitionRanksCompetitionsMyRank;
    return points == otherTyped.points && 
    rank == otherTyped.rank;
    
  }
  @override
  int get hashCode => Object.hashAll([points.hashCode, rank.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['points'] = nativeToJson<int>(points);
    json['rank'] = nativeToJson<int>(rank);
    return json;
  }

  GetMyCompetitionRanksCompetitionsMyRank({
    required this.points,
    required this.rank,
  });
}

@immutable
class GetMyCompetitionRanksCompetitionsCompetitionRanksOnCompetition {
  final int count_;
  GetMyCompetitionRanksCompetitionsCompetitionRanksOnCompetition.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyCompetitionRanksCompetitionsCompetitionRanksOnCompetition otherTyped = other as GetMyCompetitionRanksCompetitionsCompetitionRanksOnCompetition;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  GetMyCompetitionRanksCompetitionsCompetitionRanksOnCompetition({
    required this.count_,
  });
}

@immutable
class GetMyCompetitionRanksData {
  final List<GetMyCompetitionRanksCompetitions> competitions;
  GetMyCompetitionRanksData.fromJson(dynamic json):
  
  competitions = (json['competitions'] as List<dynamic>)
        .map((e) => GetMyCompetitionRanksCompetitions.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyCompetitionRanksData otherTyped = other as GetMyCompetitionRanksData;
    return competitions == otherTyped.competitions;
    
  }
  @override
  int get hashCode => competitions.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['competitions'] = competitions.map((e) => e.toJson()).toList();
    return json;
  }

  GetMyCompetitionRanksData({
    required this.competitions,
  });
}

