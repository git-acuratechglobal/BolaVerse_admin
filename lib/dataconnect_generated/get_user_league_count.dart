part of 'generated.dart';

class GetUserLeagueCountVariablesBuilder {
  String uid;

  final FirebaseDataConnect _dataConnect;
  GetUserLeagueCountVariablesBuilder(this._dataConnect, {required  this.uid,});
  Deserializer<GetUserLeagueCountData> dataDeserializer = (dynamic json)  => GetUserLeagueCountData.fromJson(jsonDecode(json));
  Serializer<GetUserLeagueCountVariables> varsSerializer = (GetUserLeagueCountVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<GetUserLeagueCountData, GetUserLeagueCountVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetUserLeagueCountData, GetUserLeagueCountVariables> ref() {
    GetUserLeagueCountVariables vars= GetUserLeagueCountVariables(uid: uid,);
    return _dataConnect.query("GetUserLeagueCount", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class GetUserLeagueCountLeagueMemberships {
  final int count_;
  GetUserLeagueCountLeagueMemberships.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserLeagueCountLeagueMemberships otherTyped = other as GetUserLeagueCountLeagueMemberships;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  GetUserLeagueCountLeagueMemberships({
    required this.count_,
  });
}

@immutable
class GetUserLeagueCountData {
  final List<GetUserLeagueCountLeagueMemberships> leagueMemberships;
  GetUserLeagueCountData.fromJson(dynamic json):
  
  leagueMemberships = (json['leagueMemberships'] as List<dynamic>)
        .map((e) => GetUserLeagueCountLeagueMemberships.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserLeagueCountData otherTyped = other as GetUserLeagueCountData;
    return leagueMemberships == otherTyped.leagueMemberships;
    
  }
  @override
  int get hashCode => leagueMemberships.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['leagueMemberships'] = leagueMemberships.map((e) => e.toJson()).toList();
    return json;
  }

  GetUserLeagueCountData({
    required this.leagueMemberships,
  });
}

@immutable
class GetUserLeagueCountVariables {
  final String uid;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  GetUserLeagueCountVariables.fromJson(Map<String, dynamic> json):
  
  uid = nativeFromJson<String>(json['uid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserLeagueCountVariables otherTyped = other as GetUserLeagueCountVariables;
    return uid == otherTyped.uid;
    
  }
  @override
  int get hashCode => uid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    return json;
  }

  GetUserLeagueCountVariables({
    required this.uid,
  });
}

