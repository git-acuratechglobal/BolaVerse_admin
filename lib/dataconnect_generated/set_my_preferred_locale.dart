part of 'generated.dart';

class SetMyPreferredLocaleVariablesBuilder {
  String preferredLocale;

  final FirebaseDataConnect _dataConnect;
  SetMyPreferredLocaleVariablesBuilder(this._dataConnect, {required  this.preferredLocale,});
  Deserializer<SetMyPreferredLocaleData> dataDeserializer = (dynamic json)  => SetMyPreferredLocaleData.fromJson(jsonDecode(json));
  Serializer<SetMyPreferredLocaleVariables> varsSerializer = (SetMyPreferredLocaleVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<SetMyPreferredLocaleData, SetMyPreferredLocaleVariables>> execute() {
    return ref().execute();
  }

  MutationRef<SetMyPreferredLocaleData, SetMyPreferredLocaleVariables> ref() {
    SetMyPreferredLocaleVariables vars= SetMyPreferredLocaleVariables(preferredLocale: preferredLocale,);
    return _dataConnect.mutation("SetMyPreferredLocale", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class SetMyPreferredLocaleUserUpdate {
  final String uid;
  SetMyPreferredLocaleUserUpdate.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetMyPreferredLocaleUserUpdate otherTyped = other as SetMyPreferredLocaleUserUpdate;
    return uid == otherTyped.uid;
    
  }
  @override
  int get hashCode => uid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    return json;
  }

  SetMyPreferredLocaleUserUpdate({
    required this.uid,
  });
}

@immutable
class SetMyPreferredLocaleData {
  final SetMyPreferredLocaleUserUpdate? user_update;
  SetMyPreferredLocaleData.fromJson(dynamic json):
  
  user_update = json['user_update'] == null ? null : SetMyPreferredLocaleUserUpdate.fromJson(json['user_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetMyPreferredLocaleData otherTyped = other as SetMyPreferredLocaleData;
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

  SetMyPreferredLocaleData({
    this.user_update,
  });
}

@immutable
class SetMyPreferredLocaleVariables {
  final String preferredLocale;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  SetMyPreferredLocaleVariables.fromJson(Map<String, dynamic> json):
  
  preferredLocale = nativeFromJson<String>(json['preferredLocale']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final SetMyPreferredLocaleVariables otherTyped = other as SetMyPreferredLocaleVariables;
    return preferredLocale == otherTyped.preferredLocale;
    
  }
  @override
  int get hashCode => preferredLocale.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['preferredLocale'] = nativeToJson<String>(preferredLocale);
    return json;
  }

  SetMyPreferredLocaleVariables({
    required this.preferredLocale,
  });
}

