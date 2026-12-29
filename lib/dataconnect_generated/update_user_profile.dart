part of 'generated.dart';

class UpdateUserProfileVariablesBuilder {
  Optional<String> _username = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _displayName = Optional.optional(nativeFromJson, nativeToJson);
  Optional<DateTime> _dob = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _nationality = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _profilePictureUrl = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _bio = Optional.optional(nativeFromJson, nativeToJson);
  Optional<String> _favouriteTeamId = Optional.optional(nativeFromJson, nativeToJson);

  final FirebaseDataConnect _dataConnect;
  UpdateUserProfileVariablesBuilder username(String? t) {
   _username.value = t;
   return this;
  }
  UpdateUserProfileVariablesBuilder displayName(String? t) {
   _displayName.value = t;
   return this;
  }
  UpdateUserProfileVariablesBuilder dob(DateTime? t) {
   _dob.value = t;
   return this;
  }
  UpdateUserProfileVariablesBuilder nationality(String? t) {
   _nationality.value = t;
   return this;
  }
  UpdateUserProfileVariablesBuilder profilePictureUrl(String? t) {
   _profilePictureUrl.value = t;
   return this;
  }
  UpdateUserProfileVariablesBuilder bio(String? t) {
   _bio.value = t;
   return this;
  }
  UpdateUserProfileVariablesBuilder favouriteTeamId(String? t) {
   _favouriteTeamId.value = t;
   return this;
  }

  UpdateUserProfileVariablesBuilder(this._dataConnect, );
  Deserializer<UpdateUserProfileData> dataDeserializer = (dynamic json)  => UpdateUserProfileData.fromJson(jsonDecode(json));
  Serializer<UpdateUserProfileVariables> varsSerializer = (UpdateUserProfileVariables vars) => jsonEncode(vars.toJson());
  Future<OperationResult<UpdateUserProfileData, UpdateUserProfileVariables>> execute() {
    return ref().execute();
  }

  MutationRef<UpdateUserProfileData, UpdateUserProfileVariables> ref() {
    UpdateUserProfileVariables vars= UpdateUserProfileVariables(username: _username,displayName: _displayName,dob: _dob,nationality: _nationality,profilePictureUrl: _profilePictureUrl,bio: _bio,favouriteTeamId: _favouriteTeamId,);
    return _dataConnect.mutation("UpdateUserProfile", dataDeserializer, varsSerializer, vars);
  }
}

@immutable
class UpdateUserProfileUserUpdate {
  final String uid;
  UpdateUserProfileUserUpdate.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateUserProfileUserUpdate otherTyped = other as UpdateUserProfileUserUpdate;
    return uid == otherTyped.uid;
    
  }
  @override
  int get hashCode => uid.hashCode;
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    return json;
  }

  UpdateUserProfileUserUpdate({
    required this.uid,
  });
}

@immutable
class UpdateUserProfileQuery {
  final UpdateUserProfileQueryUser? user;
  UpdateUserProfileQuery.fromJson(dynamic json):
  
  user = json['user'] == null ? null : UpdateUserProfileQueryUser.fromJson(json['user']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateUserProfileQuery otherTyped = other as UpdateUserProfileQuery;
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

  UpdateUserProfileQuery({
    this.user,
  });
}

@immutable
class UpdateUserProfileQueryUser {
  final String uid;
  final String email;
  final String username;
  final String? displayName;
  final DateTime? dob;
  final String? nationality;
  final String? profilePictureUrl;
  final String? bio;
  final int? totalXp;
  final int? globalRank;
  final Timestamp createdAt;
  final bool? isOnboardingComplete;
  final UpdateUserProfileQueryUserFavouriteTeam? favouriteTeam;
  UpdateUserProfileQueryUser.fromJson(dynamic json):
  
  uid = nativeFromJson<String>(json['uid']),
  email = nativeFromJson<String>(json['email']),
  username = nativeFromJson<String>(json['username']),
  displayName = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']),
  dob = json['dob'] == null ? null : nativeFromJson<DateTime>(json['dob']),
  nationality = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']),
  profilePictureUrl = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']),
  bio = json['bio'] == null ? null : nativeFromJson<String>(json['bio']),
  totalXp = json['totalXp'] == null ? null : nativeFromJson<int>(json['totalXp']),
  globalRank = json['globalRank'] == null ? null : nativeFromJson<int>(json['globalRank']),
  createdAt = Timestamp.fromJson(json['createdAt']),
  isOnboardingComplete = json['isOnboardingComplete'] == null ? null : nativeFromJson<bool>(json['isOnboardingComplete']),
  favouriteTeam = json['favouriteTeam'] == null ? null : UpdateUserProfileQueryUserFavouriteTeam.fromJson(json['favouriteTeam']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateUserProfileQueryUser otherTyped = other as UpdateUserProfileQueryUser;
    return uid == otherTyped.uid && 
    email == otherTyped.email && 
    username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    dob == otherTyped.dob && 
    nationality == otherTyped.nationality && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    bio == otherTyped.bio && 
    totalXp == otherTyped.totalXp && 
    globalRank == otherTyped.globalRank && 
    createdAt == otherTyped.createdAt && 
    isOnboardingComplete == otherTyped.isOnboardingComplete && 
    favouriteTeam == otherTyped.favouriteTeam;
    
  }
  @override
  int get hashCode => Object.hashAll([uid.hashCode, email.hashCode, username.hashCode, displayName.hashCode, dob.hashCode, nationality.hashCode, profilePictureUrl.hashCode, bio.hashCode, totalXp.hashCode, globalRank.hashCode, createdAt.hashCode, isOnboardingComplete.hashCode, favouriteTeam.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['uid'] = nativeToJson<String>(uid);
    json['email'] = nativeToJson<String>(email);
    json['username'] = nativeToJson<String>(username);
    if (displayName != null) {
      json['displayName'] = nativeToJson<String?>(displayName);
    }
    if (dob != null) {
      json['dob'] = nativeToJson<DateTime?>(dob);
    }
    if (nationality != null) {
      json['nationality'] = nativeToJson<String?>(nationality);
    }
    if (profilePictureUrl != null) {
      json['profilePictureUrl'] = nativeToJson<String?>(profilePictureUrl);
    }
    if (bio != null) {
      json['bio'] = nativeToJson<String?>(bio);
    }
    if (totalXp != null) {
      json['totalXp'] = nativeToJson<int?>(totalXp);
    }
    if (globalRank != null) {
      json['globalRank'] = nativeToJson<int?>(globalRank);
    }
    json['createdAt'] = createdAt.toJson();
    if (isOnboardingComplete != null) {
      json['isOnboardingComplete'] = nativeToJson<bool?>(isOnboardingComplete);
    }
    if (favouriteTeam != null) {
      json['favouriteTeam'] = favouriteTeam!.toJson();
    }
    return json;
  }

  UpdateUserProfileQueryUser({
    required this.uid,
    required this.email,
    required this.username,
    this.displayName,
    this.dob,
    this.nationality,
    this.profilePictureUrl,
    this.bio,
    this.totalXp,
    this.globalRank,
    required this.createdAt,
    this.isOnboardingComplete,
    this.favouriteTeam,
  });
}

@immutable
class UpdateUserProfileQueryUserFavouriteTeam {
  final String id;
  final String name;
  final String? shortName;
  final String? logoUrl;
  final String? flagUrl;
  UpdateUserProfileQueryUserFavouriteTeam.fromJson(dynamic json):
  
  id = nativeFromJson<String>(json['id']),
  name = nativeFromJson<String>(json['name']),
  shortName = json['shortName'] == null ? null : nativeFromJson<String>(json['shortName']),
  logoUrl = json['logoUrl'] == null ? null : nativeFromJson<String>(json['logoUrl']),
  flagUrl = json['flagUrl'] == null ? null : nativeFromJson<String>(json['flagUrl']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateUserProfileQueryUserFavouriteTeam otherTyped = other as UpdateUserProfileQueryUserFavouriteTeam;
    return id == otherTyped.id && 
    name == otherTyped.name && 
    shortName == otherTyped.shortName && 
    logoUrl == otherTyped.logoUrl && 
    flagUrl == otherTyped.flagUrl;
    
  }
  @override
  int get hashCode => Object.hashAll([id.hashCode, name.hashCode, shortName.hashCode, logoUrl.hashCode, flagUrl.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    json['id'] = nativeToJson<String>(id);
    json['name'] = nativeToJson<String>(name);
    if (shortName != null) {
      json['shortName'] = nativeToJson<String?>(shortName);
    }
    if (logoUrl != null) {
      json['logoUrl'] = nativeToJson<String?>(logoUrl);
    }
    if (flagUrl != null) {
      json['flagUrl'] = nativeToJson<String?>(flagUrl);
    }
    return json;
  }

  UpdateUserProfileQueryUserFavouriteTeam({
    required this.id,
    required this.name,
    this.shortName,
    this.logoUrl,
    this.flagUrl,
  });
}

@immutable
class UpdateUserProfileData {
  final UpdateUserProfileUserUpdate? user_update;
  final UpdateUserProfileQuery? query;
  UpdateUserProfileData.fromJson(dynamic json):
  
  user_update = json['user_update'] == null ? null : UpdateUserProfileUserUpdate.fromJson(json['user_update']),
  query = json['query'] == null ? null : UpdateUserProfileQuery.fromJson(json['query']);
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateUserProfileData otherTyped = other as UpdateUserProfileData;
    return user_update == otherTyped.user_update && 
    query == otherTyped.query;
    
  }
  @override
  int get hashCode => Object.hashAll([user_update.hashCode, query.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if (user_update != null) {
      json['user_update'] = user_update!.toJson();
    }
    if (query != null) {
      json['query'] = query!.toJson();
    }
    return json;
  }

  UpdateUserProfileData({
    this.user_update,
    this.query,
  });
}

@immutable
class UpdateUserProfileVariables {
  late final Optional<String>username;
  late final Optional<String>displayName;
  late final Optional<DateTime>dob;
  late final Optional<String>nationality;
  late final Optional<String>profilePictureUrl;
  late final Optional<String>bio;
  late final Optional<String>favouriteTeamId;
  @Deprecated('fromJson is deprecated for Variable classes as they are no longer required for deserialization.')
  UpdateUserProfileVariables.fromJson(Map<String, dynamic> json) {
  
  
    username = Optional.optional(nativeFromJson, nativeToJson);
    username.value = json['username'] == null ? null : nativeFromJson<String>(json['username']);
  
  
    displayName = Optional.optional(nativeFromJson, nativeToJson);
    displayName.value = json['displayName'] == null ? null : nativeFromJson<String>(json['displayName']);
  
  
    dob = Optional.optional(nativeFromJson, nativeToJson);
    dob.value = json['dob'] == null ? null : nativeFromJson<DateTime>(json['dob']);
  
  
    nationality = Optional.optional(nativeFromJson, nativeToJson);
    nationality.value = json['nationality'] == null ? null : nativeFromJson<String>(json['nationality']);
  
  
    profilePictureUrl = Optional.optional(nativeFromJson, nativeToJson);
    profilePictureUrl.value = json['profilePictureUrl'] == null ? null : nativeFromJson<String>(json['profilePictureUrl']);
  
  
    bio = Optional.optional(nativeFromJson, nativeToJson);
    bio.value = json['bio'] == null ? null : nativeFromJson<String>(json['bio']);
  
  
    favouriteTeamId = Optional.optional(nativeFromJson, nativeToJson);
    favouriteTeamId.value = json['favouriteTeamId'] == null ? null : nativeFromJson<String>(json['favouriteTeamId']);
  
  }
  @override
  bool operator ==(Object other) {
    if(identical(this, other)) {
      return true;
    }
    if(other.runtimeType != runtimeType) {
      return false;
    }

    final UpdateUserProfileVariables otherTyped = other as UpdateUserProfileVariables;
    return username == otherTyped.username && 
    displayName == otherTyped.displayName && 
    dob == otherTyped.dob && 
    nationality == otherTyped.nationality && 
    profilePictureUrl == otherTyped.profilePictureUrl && 
    bio == otherTyped.bio && 
    favouriteTeamId == otherTyped.favouriteTeamId;
    
  }
  @override
  int get hashCode => Object.hashAll([username.hashCode, displayName.hashCode, dob.hashCode, nationality.hashCode, profilePictureUrl.hashCode, bio.hashCode, favouriteTeamId.hashCode]);
  

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};
    if(username.state == OptionalState.set) {
      json['username'] = username.toJson();
    }
    if(displayName.state == OptionalState.set) {
      json['displayName'] = displayName.toJson();
    }
    if(dob.state == OptionalState.set) {
      json['dob'] = dob.toJson();
    }
    if(nationality.state == OptionalState.set) {
      json['nationality'] = nationality.toJson();
    }
    if(profilePictureUrl.state == OptionalState.set) {
      json['profilePictureUrl'] = profilePictureUrl.toJson();
    }
    if(bio.state == OptionalState.set) {
      json['bio'] = bio.toJson();
    }
    if(favouriteTeamId.state == OptionalState.set) {
      json['favouriteTeamId'] = favouriteTeamId.toJson();
    }
    return json;
  }

  UpdateUserProfileVariables({
    required this.username,
    required this.displayName,
    required this.dob,
    required this.nationality,
    required this.profilePictureUrl,
    required this.bio,
    required this.favouriteTeamId,
  });
}

