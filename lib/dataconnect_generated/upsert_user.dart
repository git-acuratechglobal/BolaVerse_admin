part of 'generated.dart';

class UpsertUserVariablesBuilder {
  String username;
  String email;
  Optional<String> _displayName = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _nationality = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _profilePictureUrl = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;  UpsertUserVariablesBuilder displayName(String? t) {
   _displayName.value = t;
   return this;
  }
  UpsertUserVariablesBuilder nationality(String? t) {
   _nationality.value = t;
   return this;
  }
  UpsertUserVariablesBuilder profilePictureUrl(String? t) {
   _profilePictureUrl.value = t;
   return this;
  }

  UpsertUserVariablesBuilder(this._dataConnect, {required  this.username,required  this.email,});
  Deserializer<UpsertUserData> dataDeserializer = (dynamic json)  => UpsertUserData.fromJson(jsonDecode(json));
  Serializer<UpsertUserVariables> varsSerializer = (UpsertUserVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpsertUserData, UpsertUserVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpsertUserData, UpsertUserVariables> ref() {
    UpsertUserVariables vars= UpsertUserVariables(username: username,email: email,displayName: _displayName,nationality: _nationality,profilePictureUrl: _profilePictureUrl,);
    return _dataConnect.mutation("UpsertUser", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpsertUserUserUpsert {
  final String uid;
  UpsertUserUserUpsert.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertUserUserUpsert otherTyped = other as UpsertUserUserUpsert;
    return uid == otherTyped.uid;
    
  }
  @override
  int get hashCode => uid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    return json;
  }

  UpsertUserUserUpsert({
    required this.uid,
  });
}

@immutable
class UpsertUserData {
  final UpsertUserUserUpsert user_upsert;
  UpsertUserData.fromJson(dynamic json):
  
  user_upsert = UpsertUserUserUpsert.fromJson(json['user_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertUserData otherTyped = other as UpsertUserData;
    return user_upsert == otherTyped.user_upsert;
    
  }
  @override
  int get hashCode => user_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['user_upsert'] = user_upsert.toJson();
    return json;
  }

  UpsertUserData({
    required this.user_upsert,
  });
}

@immutable
class UpsertUserVariables {
  final String username;
  final String email;
  late final Optional<String>displayName;
  late final Optional<String>nationality;
  late final Optional<String>profilePictureUrl;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpsertUserVariables.fromJson(Map<String, dynamic> json):
  
  username = nativeFromJson<String>(json['username']),
  email = nativeFromJson<String>(json['email']) {
  
  
  
  
    displayName = Optional.optional(nativeFromJson, nativeToJson);
    displayName.value = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']);
  
  
    nationality = Optional.optional(nativeFromJson, nativeToJson);
    nationality.value = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']);
  
  
    profilePictureUrl = Optional.optional(nativeFromJson, nativeToJson);
    profilePictureUrl.value = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertUserVariables otherTyped = other as UpsertUserVariables;
    return username == otherTyped.username && 
    email == otherTyped.email && 
    displayName == otherTyped.displayName && 
    nationality == otherTyped.nationality && 
    profilePictureUrl == otherTyped.profilePictureUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([username.hashCode, email.hashCode, displayName.hashCode, nationality.hashCode, profilePictureUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['username'] = nativeToJson<String>(username);
    json['email'] = nativeToJson<String>(email);
    if(displayName.state == OptionalState.set) {
      json['displayName'] = displayName.toJson();
    }
    if(nationality.state == OptionalState.set) {
      json['nationality'] = nationality.toJson();
    }
    if(profilePictureUrl.state == OptionalState.set) {
      json['profilePictureUrl'] = profilePictureUrl.toJson();
    }
    return json;
  }

  UpsertUserVariables({
    required this.username,
    required this.email,
    required this.displayName,
    required this.nationality,
    required this.profilePictureUrl,
  });
}

