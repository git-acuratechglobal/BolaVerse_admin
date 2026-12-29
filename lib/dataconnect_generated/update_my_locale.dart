part of 'generated.dart';

class UpdateMyLocaleVariablesBuilder {
  String locale;

  final FirebaseDataConnect _dataConnect;
  UpdateMyLocaleVariablesBuilder(this._dataConnect, {required  this.locale,});
  Deserializer<UpdateMyLocaleData> dataDeserializer = (dynamic json)  => UpdateMyLocaleData.fromJson(jsonDecode(json));
  Serializer<UpdateMyLocaleVariables> varsSerializer = (UpdateMyLocaleVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateMyLocaleData, UpdateMyLocaleVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateMyLocaleData, UpdateMyLocaleVariables> ref() {
    UpdateMyLocaleVariables vars= UpdateMyLocaleVariables(locale: locale,);
    return _dataConnect.mutation("UpdateMyLocale", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpdateMyLocaleUserUpdate {
  final String uid;
  UpdateMyLocaleUserUpdate.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateMyLocaleUserUpdate otherTyped = other as UpdateMyLocaleUserUpdate;
    return uid == otherTyped.uid;
    
  }
  @override
  int get hashCode => uid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    return json;
  }

  UpdateMyLocaleUserUpdate({
    required this.uid,
  });
}

@immutable
class UpdateMyLocaleData {
  final UpdateMyLocaleUserUpdate? user_update;
  UpdateMyLocaleData.fromJson(dynamic json):
  
  user_update = json['user_update'] == null ? null : UpdateMyLocaleUserUpdate.fromJson(json['user_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateMyLocaleData otherTyped = other as UpdateMyLocaleData;
    return user_update == otherTyped.user_update;
    
  }
  @override
  int get hashCode => user_update.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user_update != null) {
      json['user_update'] = user_update!.toJson();
    }
    return json;
  }

  UpdateMyLocaleData({
    this.user_update,
  });
}

@immutable
class UpdateMyLocaleVariables {
  final String locale;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateMyLocaleVariables.fromJson(Map<String, dynamic> json):
  
  locale = nativeFromJson<String>(json['locale']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateMyLocaleVariables otherTyped = other as UpdateMyLocaleVariables;
    return locale == otherTyped.locale;
    
  }
  @override
  int get hashCode => locale.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['locale'] = nativeToJson<String>(locale);
    return json;
  }

  UpdateMyLocaleVariables({
    required this.locale,
  });
}

