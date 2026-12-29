part of 'generated.dart';

class CheckUsernameAvailableVariablesBuilder {
  String username;

  final FirebaseDataConnect _dataConnect;
  CheckUsernameAvailableVariablesBuilder(this._dataConnect, {required  this.username,});
  Deserializer<CheckUsernameAvailableData> dataDeserializer = (dynamic json)  => CheckUsernameAvailableData.fromJson(jsonDecode(json));
  Serializer<CheckUsernameAvailableVariables> varsSerializer = (CheckUsernameAvailableVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<CheckUsernameAvailableData, CheckUsernameAvailableVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<CheckUsernameAvailableData, CheckUsernameAvailableVariables> ref() {
    CheckUsernameAvailableVariables vars= CheckUsernameAvailableVariables(username: username,);
    return _dataConnect.query("CheckUsernameAvailable", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CheckUsernameAvailableUser {
  final String username;
  CheckUsernameAvailableUser.fromJson(dynamic json):
  
  username = nativeFromJson<String>(json['username']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CheckUsernameAvailableUser otherTyped = other as CheckUsernameAvailableUser;
    return username == otherTyped.username;
    
  }
  @override
  int get hashCode => username.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['username'] = nativeToJson<String>(username);
    return json;
  }

  CheckUsernameAvailableUser({
    required this.username,
  });
}

@immutable
class CheckUsernameAvailableData {
  final CheckUsernameAvailableUser? user;
  CheckUsernameAvailableData.fromJson(dynamic json):
  
  user = json['user'] == null ? null : CheckUsernameAvailableUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CheckUsernameAvailableData otherTyped = other as CheckUsernameAvailableData;
    return user == otherTyped.user;
    
  }
  @override
  int get hashCode => user.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user != null) {
      json['user'] = user!.toJson();
    }
    return json;
  }

  CheckUsernameAvailableData({
    this.user,
  });
}

@immutable
class CheckUsernameAvailableVariables {
  final String username;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CheckUsernameAvailableVariables.fromJson(Map<String, dynamic> json):
  
  username = nativeFromJson<String>(json['username']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CheckUsernameAvailableVariables otherTyped = other as CheckUsernameAvailableVariables;
    return username == otherTyped.username;
    
  }
  @override
  int get hashCode => username.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['username'] = nativeToJson<String>(username);
    return json;
  }

  CheckUsernameAvailableVariables({
    required this.username,
  });
}

