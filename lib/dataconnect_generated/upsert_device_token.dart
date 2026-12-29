part of 'generated.dart';

class UpsertDeviceTokenVariablesBuilder {
  String token;
  String platform;

  final FirebaseDataConnect _dataConnect;
  UpsertDeviceTokenVariablesBuilder(this._dataConnect, {required  this.token,required  this.platform,});
  Deserializer<UpsertDeviceTokenData> dataDeserializer = (dynamic json)  => UpsertDeviceTokenData.fromJson(jsonDecode(json));
  Serializer<UpsertDeviceTokenVariables> varsSerializer = (UpsertDeviceTokenVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpsertDeviceTokenData, UpsertDeviceTokenVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpsertDeviceTokenData, UpsertDeviceTokenVariables> ref() {
    UpsertDeviceTokenVariables vars= UpsertDeviceTokenVariables(token: token,platform: platform,);
    return _dataConnect.mutation("UpsertDeviceToken", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpsertDeviceTokenDeviceTokenUpsert {
  final String userUid;
  final String token;
  UpsertDeviceTokenDeviceTokenUpsert.fromJson(dynamic json):
  
  userUid = nativeFromJson<String>(json['userUid']),
  token = nativeFromJson<String>(json['token']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertDeviceTokenDeviceTokenUpsert otherTyped = other as UpsertDeviceTokenDeviceTokenUpsert;
    return userUid == otherTyped.userUid && 
    token == otherTyped.token;
    
  }
  @override
  int get hashCode => Object.hashAll([userUid.hashCode, token.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['userUid'] = nativeToJson<String>(userUid);
    json['token'] = nativeToJson<String>(token);
    return json;
  }

  UpsertDeviceTokenDeviceTokenUpsert({
    required this.userUid,
    required this.token,
  });
}

@immutable
class UpsertDeviceTokenData {
  final UpsertDeviceTokenDeviceTokenUpsert deviceToken_upsert;
  UpsertDeviceTokenData.fromJson(dynamic json):
  
  deviceToken_upsert = UpsertDeviceTokenDeviceTokenUpsert.fromJson(json['deviceToken_upsert']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertDeviceTokenData otherTyped = other as UpsertDeviceTokenData;
    return deviceToken_upsert == otherTyped.deviceToken_upsert;
    
  }
  @override
  int get hashCode => deviceToken_upsert.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['deviceToken_upsert'] = deviceToken_upsert.toJson();
    return json;
  }

  UpsertDeviceTokenData({
    required this.deviceToken_upsert,
  });
}

@immutable
class UpsertDeviceTokenVariables {
  final String token;
  final String platform;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpsertDeviceTokenVariables.fromJson(Map<String, dynamic> json):
  
  token = nativeFromJson<String>(json['token']),
  platform = nativeFromJson<String>(json['platform']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpsertDeviceTokenVariables otherTyped = other as UpsertDeviceTokenVariables;
    return token == otherTyped.token && 
    platform == otherTyped.platform;
    
  }
  @override
  int get hashCode => Object.hashAll([token.hashCode, platform.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['token'] = nativeToJson<String>(token);
    json['platform'] = nativeToJson<String>(platform);
    return json;
  }

  UpsertDeviceTokenVariables({
    required this.token,
    required this.platform,
  });
}

