part of 'generated.dart';

class CheckEmailAvailableVariablesBuilder {
  String email;

  final FirebaseDataConnect _dataConnect;
  CheckEmailAvailableVariablesBuilder(this._dataConnect, {required  this.email,});
  Deserializer<CheckEmailAvailableData> dataDeserializer = (dynamic json)  => CheckEmailAvailableData.fromJson(jsonDecode(json));
  Serializer<CheckEmailAvailableVariables> varsSerializer = (CheckEmailAvailableVariables vars) => jsonEncode(vars.toJson());
  Future<QueryResult<CheckEmailAvailableData, CheckEmailAvailableVariables>> execute({QueryFetchPolicy fetchPolicy = QueryFetchPolicy.preferCache}) {
    return ref().execute(fetchPolicy: fetchPolicy);
  }

  QueryRef<CheckEmailAvailableData, CheckEmailAvailableVariables> ref() {
    CheckEmailAvailableVariables vars= CheckEmailAvailableVariables(email: email,);
    return _dataConnect.query("CheckEmailAvailable", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class CheckEmailAvailableUser {
  final String email;
  CheckEmailAvailableUser.fromJson(dynamic json):
  
  email = nativeFromJson<String>(json['email']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CheckEmailAvailableUser otherTyped = other as CheckEmailAvailableUser;
    return email == otherTyped.email;
    
  }
  @override
  int get hashCode => email.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['email'] = nativeToJson<String>(email);
    return json;
  }

  CheckEmailAvailableUser({
    required this.email,
  });
}

@immutable
class CheckEmailAvailableData {
  final CheckEmailAvailableUser? user;
  CheckEmailAvailableData.fromJson(dynamic json):
  
  user = json['user'] == null ? null : CheckEmailAvailableUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CheckEmailAvailableData otherTyped = other as CheckEmailAvailableData;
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

  CheckEmailAvailableData({
    this.user,
  });
}

@immutable
class CheckEmailAvailableVariables {
  final String email;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  CheckEmailAvailableVariables.fromJson(Map<String, dynamic> json):
  
  email = nativeFromJson<String>(json['email']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CheckEmailAvailableVariables otherTyped = other as CheckEmailAvailableVariables;
    return email == otherTyped.email;
    
  }
  @override
  int get hashCode => email.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['email'] = nativeToJson<String>(email);
    return json;
  }

  CheckEmailAvailableVariables({
    required this.email,
  });
}

