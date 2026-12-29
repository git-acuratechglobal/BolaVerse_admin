part of 'generated.dart';

class GetMyLeagueJoinRequestsVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetMyLeagueJoinRequestsVariablesBuilder(this._dataConnect, );
  Deserializer<GetMyLeagueJoinRequestsData> dataDeserializer = (dynamic json)  => GetMyLeagueJoinRequestsData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetMyLeagueJoinRequestsData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetMyLeagueJoinRequestsData, void> ref() {
    
    return _dataConnect.query("GetMyLeagueJoinRequests", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetMyLeagueJoinRequestsLeagueJoinRequests {
  final String id;
  final String leagueId;
  GetMyLeagueJoinRequestsLeagueJoinRequests.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  leagueId = nativeFromJson<String>(json['leagueId']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyLeagueJoinRequestsLeagueJoinRequests otherTyped = other as GetMyLeagueJoinRequestsLeagueJoinRequests;
    return id == otherTyped.id && 
    leagueId == otherTyped.leagueId;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, leagueId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['leagueId'] = nativeToJson<String>(leagueId);
    return json;
  }

  GetMyLeagueJoinRequestsLeagueJoinRequests({
    required this.id,
    required this.leagueId,
  });
}

@immutable
class GetMyLeagueJoinRequestsData {
  final List<GetMyLeagueJoinRequestsLeagueJoinRequests> leagueJoinRequests;
  GetMyLeagueJoinRequestsData.fromJson(dynamic json):
  
  leagueJoinRequests = (json['leagueJoinRequests'] as List<dynamic>)
        .map((e) => GetMyLeagueJoinRequestsLeagueJoinRequests.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyLeagueJoinRequestsData otherTyped = other as GetMyLeagueJoinRequestsData;
    return leagueJoinRequests == otherTyped.leagueJoinRequests;
    
  }
  @override
  int get hashCode => leagueJoinRequests.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueJoinRequests'] = leagueJoinRequests.map((e) => e.toJson()).toList();
    return json;
  }

  GetMyLeagueJoinRequestsData({
    required this.leagueJoinRequests,
  });
}

