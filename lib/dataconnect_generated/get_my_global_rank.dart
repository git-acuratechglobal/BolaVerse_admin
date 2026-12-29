part of 'generated.dart';

class GetMyGlobalRankVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  GetMyGlobalRankVariablesBuilder(this._dataConnect, );
  Deserializer<GetMyGlobalRankData> dataDeserializer = (dynamic json)  => GetMyGlobalRankData.fromJson(jsonDecode(json));
  
  Future<QueryResult<GetMyGlobalRankData, void>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<GetMyGlobalRankData, void> ref() {
    
    return _dataConnect.query("GetMyGlobalRank", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class GetMyGlobalRankUser {
  final int? globalRank;
  GetMyGlobalRankUser.fromJson(dynamic json):
  
  globalRank = json['globalRank'] == null ? null : nativeFromJson<int>(json['globalRank']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyGlobalRankUser otherTyped = other as GetMyGlobalRankUser;
    return globalRank == otherTyped.globalRank;
    
  }
  @override
  int get hashCode => globalRank.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (globalRank != null) {
      json['globalRank'] = nativeToJson<int?>(globalRank);
    }
    return json;
  }

  GetMyGlobalRankUser({
    this.globalRank,
  });
}

@immutable
class GetMyGlobalRankUsers {
  final int count_;
  GetMyGlobalRankUsers.fromJson(dynamic json):
  
  count_ = nativeFromJson<int>(json['_count']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyGlobalRankUsers otherTyped = other as GetMyGlobalRankUsers;
    return count_ == otherTyped.count_;
    
  }
  @override
  int get hashCode => count_.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['_count'] = nativeToJson<int>(count_);
    return json;
  }

  GetMyGlobalRankUsers({
    required this.count_,
  });
}

@immutable
class GetMyGlobalRankData {
  final GetMyGlobalRankUser? user;
  final List<GetMyGlobalRankUsers> users;
  GetMyGlobalRankData.fromJson(dynamic json):
  
  user = json['user'] == null ? null : GetMyGlobalRankUser.fromJson(json['user']),
  users = (json['users'] as List<dynamic>)
        .map((e) => GetMyGlobalRankUsers.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final GetMyGlobalRankData otherTyped = other as GetMyGlobalRankData;
    return user == otherTyped.user && 
    users == otherTyped.users;
    
  }
  @override
  int get hashCode => Object.hashAll([user.hashCode, users.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user != null) {
      json['user'] = user!.toJson();
    }
    json['users'] = users.map((e) => e.toJson()).toList();
    return json;
  }

  GetMyGlobalRankData({
    this.user,
    required this.users,
  });
}

