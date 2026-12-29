part of 'generated.dart';

class GetUserCountVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetUserCountVariablesBuilder(this._dataConnect, );
  Deserializer<GetUserCountData> dataDeserializer = (dynamic json)  => GetUserCountData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetUserCountData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetUserCountData, void> ref() {
    
    return _dataConnect.query("GetUserCount", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetUserCountUsers {
  final int count_;
  GetUserCountUsers.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserCountUsers otherTyped = other as GetUserCountUsers;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  GetUserCountUsers({
    required this.count_,
  });
}

@immutable
class GetUserCountData {
  final List<GetUserCountUsers> users;
  GetUserCountData.fromJson(dynamic json):
  
  users = (json['users'] as List<dynamic>)
        .map((e) => GetUserCountUsers.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetUserCountData otherTyped = other as GetUserCountData;
    return users == otherTyped.users;
    
  }
  @override
  int get hashCode => users.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['users'] = users.map((e) => e.toJson()).toList();
    return json;
  }

  GetUserCountData({
    required this.users,
  });
}

