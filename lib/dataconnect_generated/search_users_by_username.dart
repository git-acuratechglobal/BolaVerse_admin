part of 'generated.dart';

class SearchUsersByUsernameVariablesBuilder {
  String likePrefix;

  final FirebaseDataConnect _dataConnect;
  SearchUsersByUsernameVariablesBuilder(this._dataConnect, {required  this.likePrefix,});
  Deserializer<SearchUsersByUsernameData> dataDeserializer = (dynamic json)  => SearchUsersByUsernameData.fromJson(jsonDecode(json));
  Serializer<SearchUsersByUsernameVariables> varsSerializer = (SearchUsersByUsernameVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<SearchUsersByUsernameData, SearchUsersByUsernameVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<SearchUsersByUsernameData, SearchUsersByUsernameVariables> ref() {
    SearchUsersByUsernameVariables vars= SearchUsersByUsernameVariables(likePrefix: likePrefix,);
    return _dataConnect.query("SearchUsersByUsername", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SearchUsersByUsernameUsers {
  final String uid;
  final String username;
  final String? displayName;
  final String? profilePictureUrl;
  SearchUsersByUsernameUsers.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SearchUsersByUsernameUsers otherTyped = other as SearchUsersByUsernameUsers;
    return uid == otherTyped.uid && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    profilePictureUrl == otherTyped.profilePictureUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, username.hashCode, displayName.hashCode, profilePictureUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    json['username'] = nativeToJson<String>(username);
    if (displayName != null) {
      json['displayName'] = nativeToJson<String?>(displayName);
    }
    if (profilePictureUrl != null) {
      json['profilePictureUrl'] = nativeToJson<String?>(profilePictureUrl);
    }
    return json;
  }

  SearchUsersByUsernameUsers({
    required this.uid,
    required this.username,
    this.displayName,
    this.profilePictureUrl,
  });
}

@immutable
class SearchUsersByUsernameData {
  final List<SearchUsersByUsernameUsers> users;
  SearchUsersByUsernameData.fromJson(dynamic json):
  
  users = (json['users'] as List<dynamic>)
        .map((e) => SearchUsersByUsernameUsers.fromJson(e))
        .toList();
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SearchUsersByUsernameData otherTyped = other as SearchUsersByUsernameData;
    return users == otherTyped.users;
    
  }
  @override
  int get hashCode => users.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['users'] = users.map((e) => e.toJson()).toList();
    return json;
  }

  SearchUsersByUsernameData({
    required this.users,
  });
}

@immutable
class SearchUsersByUsernameVariables {
  final String likePrefix;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SearchUsersByUsernameVariables.fromJson(Map<String, dynamic> json):
  
  likePrefix = nativeFromJson<String>(json['likePrefix']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SearchUsersByUsernameVariables otherTyped = other as SearchUsersByUsernameVariables;
    return likePrefix == otherTyped.likePrefix;
    
  }
  @override
  int get hashCode => likePrefix.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['likePrefix'] = nativeToJson<String>(likePrefix);
    return json;
  }

  SearchUsersByUsernameVariables({
    required this.likePrefix,
  });
}

