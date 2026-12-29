part of 'generated.dart';

class CompleteOnboardingVariablesBuilder {
  
  final FirebaseDataConnect _dataConnect;
  CompleteOnboardingVariablesBuilder(this._dataConnect, );
  Deserializer<CompleteOnboardingData> dataDeserializer = (dynamic json)  => CompleteOnboardingData.fromJson(jsonDecode(json));
  
  Future<OperationResult<CompleteOnboardingData, void>> execute() {
    return ref().execute();
  }

  MutationRef<CompleteOnboardingData, void> ref() {
    
    return _dataConnect.mutation("CompleteOnboarding", dataDeserializer, emptySerializer, null);
  }
}

@immutable
class CompleteOnboardingUserUpdate {
  final String uid;
  CompleteOnboardingUserUpdate.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CompleteOnboardingUserUpdate otherTyped = other as CompleteOnboardingUserUpdate;
    return uid == otherTyped.uid;
    
  }
  @override
  int get hashCode => uid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    return json;
  }

  CompleteOnboardingUserUpdate({
    required this.uid,
  });
}

@immutable
class CompleteOnboardingData {
  final CompleteOnboardingUserUpdate? user_update;
  CompleteOnboardingData.fromJson(dynamic json):
  
  user_update = json['user_update'] == null ? null : CompleteOnboardingUserUpdate.fromJson(json['user_update']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final CompleteOnboardingData otherTyped = other as CompleteOnboardingData;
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

  CompleteOnboardingData({
    this.user_update,
  });
}

