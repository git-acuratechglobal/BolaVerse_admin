# dataconnect_generated SDK

## Installation
```sh
flutter pub get firebase_data_connect
flutterfire configure
```
For more information, see [Flutter for Firebase installation documentation](https://firebase.google.com/docs/data-connect/flutter-sdk#use-core).

## Data Connect instance
Each connector creates a static class, with an instance of the `DataConnect` class that can be used to connect to your Data Connect backend and call operations.

### Connecting to the emulator

```dart
String host = 'localhost'; // or your host name
int port = 9399; // or your port number
BolaverseConnector.instance.dataConnect.useDataConnectEmulator(host, port);
```

You can also call queries and mutations by using the connector class.
## Queries

### GetCurrentUser
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.getCurrentUser().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetCurrentUserData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getCurrentUser();
GetCurrentUserData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.getCurrentUser().ref();
ref.execute();

ref.subscribe(...);
```


### GetUserCount
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.getUserCount().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetUserCountData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getUserCount();
GetUserCountData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.getUserCount().ref();
ref.execute();

ref.subscribe(...);
```


### GetMyGlobalRank
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.getMyGlobalRank().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetMyGlobalRankData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getMyGlobalRank();
GetMyGlobalRankData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.getMyGlobalRank().ref();
ref.execute();

ref.subscribe(...);
```


### CheckUsernameAvailable
#### Required Arguments
```dart
String username = ...;
BolaverseConnector.instance.checkUsernameAvailable(
  username: username,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<CheckUsernameAvailableData, CheckUsernameAvailableVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.checkUsernameAvailable(
  username: username,
);
CheckUsernameAvailableData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String username = ...;

final ref = BolaverseConnector.instance.checkUsernameAvailable(
  username: username,
).ref();
ref.execute();

ref.subscribe(...);
```


### CheckEmailAvailable
#### Required Arguments
```dart
String email = ...;
BolaverseConnector.instance.checkEmailAvailable(
  email: email,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<CheckEmailAvailableData, CheckEmailAvailableVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.checkEmailAvailable(
  email: email,
);
CheckEmailAvailableData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String email = ...;

final ref = BolaverseConnector.instance.checkEmailAvailable(
  email: email,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListAllCompetitions
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.listAllCompetitions().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListAllCompetitionsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listAllCompetitions();
ListAllCompetitionsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.listAllCompetitions().ref();
ref.execute();

ref.subscribe(...);
```


### GetCompetition
#### Required Arguments
```dart
String competitionId = ...;
BolaverseConnector.instance.getCompetition(
  competitionId: competitionId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetCompetitionData, GetCompetitionVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getCompetition(
  competitionId: competitionId,
);
GetCompetitionData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String competitionId = ...;

final ref = BolaverseConnector.instance.getCompetition(
  competitionId: competitionId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListActiveCompetitions
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.listActiveCompetitions().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListActiveCompetitionsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listActiveCompetitions();
ListActiveCompetitionsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.listActiveCompetitions().ref();
ref.execute();

ref.subscribe(...);
```


### GetMyCompetitionRanks
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.getMyCompetitionRanks().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetMyCompetitionRanksData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getMyCompetitionRanks();
GetMyCompetitionRanksData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.getMyCompetitionRanks().ref();
ref.execute();

ref.subscribe(...);
```


### ListMatchdaysByCompetition
#### Required Arguments
```dart
String competitionId = ...;
BolaverseConnector.instance.listMatchdaysByCompetition(
  competitionId: competitionId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListMatchdaysByCompetitionData, ListMatchdaysByCompetitionVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listMatchdaysByCompetition(
  competitionId: competitionId,
);
ListMatchdaysByCompetitionData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String competitionId = ...;

final ref = BolaverseConnector.instance.listMatchdaysByCompetition(
  competitionId: competitionId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListMatchesByCompetitionAndMatchday
#### Required Arguments
```dart
String competitionId = ...;
String matchday = ...;
BolaverseConnector.instance.listMatchesByCompetitionAndMatchday(
  competitionId: competitionId,
  matchday: matchday,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListMatchesByCompetitionAndMatchdayData, ListMatchesByCompetitionAndMatchdayVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listMatchesByCompetitionAndMatchday(
  competitionId: competitionId,
  matchday: matchday,
);
ListMatchesByCompetitionAndMatchdayData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String competitionId = ...;
String matchday = ...;

final ref = BolaverseConnector.instance.listMatchesByCompetitionAndMatchday(
  competitionId: competitionId,
  matchday: matchday,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListMatchesByCompetition
#### Required Arguments
```dart
String competitionId = ...;
BolaverseConnector.instance.listMatchesByCompetition(
  competitionId: competitionId,
).execute();
```

#### Optional Arguments
We return a builder for each query. For ListMatchesByCompetition, we created `ListMatchesByCompetitionBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class ListMatchesByCompetitionVariablesBuilder {
  ...
   ListMatchesByCompetitionVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }
  ListMatchesByCompetitionVariablesBuilder offset(int? t) {
   _offset.value = t;
   return this;
  }

  ...
}
BolaverseConnector.instance.listMatchesByCompetition(
  competitionId: competitionId,
)
.limit(limit)
.offset(offset)
.execute();
```

#### Return Type
`execute()` returns a `QueryResult<ListMatchesByCompetitionData, ListMatchesByCompetitionVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listMatchesByCompetition(
  competitionId: competitionId,
);
ListMatchesByCompetitionData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String competitionId = ...;

final ref = BolaverseConnector.instance.listMatchesByCompetition(
  competitionId: competitionId,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetMatch
#### Required Arguments
```dart
String matchId = ...;
BolaverseConnector.instance.getMatch(
  matchId: matchId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetMatchData, GetMatchVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getMatch(
  matchId: matchId,
);
GetMatchData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String matchId = ...;

final ref = BolaverseConnector.instance.getMatch(
  matchId: matchId,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetAllMyPredictions
#### Required Arguments
```dart
String userUid = ...;
BolaverseConnector.instance.getAllMyPredictions(
  userUid: userUid,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetAllMyPredictionsData, GetAllMyPredictionsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getAllMyPredictions(
  userUid: userUid,
);
GetAllMyPredictionsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String userUid = ...;

final ref = BolaverseConnector.instance.getAllMyPredictions(
  userUid: userUid,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetStandingsByCompetition
#### Required Arguments
```dart
String competitionId = ...;
BolaverseConnector.instance.getStandingsByCompetition(
  competitionId: competitionId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetStandingsByCompetitionData, GetStandingsByCompetitionVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getStandingsByCompetition(
  competitionId: competitionId,
);
GetStandingsByCompetitionData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String competitionId = ...;

final ref = BolaverseConnector.instance.getStandingsByCompetition(
  competitionId: competitionId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListPublicLeagues
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.listPublicLeagues().execute();
```

#### Optional Arguments
We return a builder for each query. For ListPublicLeagues, we created `ListPublicLeaguesBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class ListPublicLeaguesVariablesBuilder {
  ...
 
  ListPublicLeaguesVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }

  ...
}
BolaverseConnector.instance.listPublicLeagues()
.limit(limit)
.execute();
```

#### Return Type
`execute()` returns a `QueryResult<ListPublicLeaguesData, ListPublicLeaguesVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listPublicLeagues();
ListPublicLeaguesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.listPublicLeagues().ref();
ref.execute();

ref.subscribe(...);
```


### SearchPrivateLeagues
#### Required Arguments
```dart
String term = ...;
BolaverseConnector.instance.searchPrivateLeagues(
  term: term,
).execute();
```

#### Optional Arguments
We return a builder for each query. For SearchPrivateLeagues, we created `SearchPrivateLeaguesBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class SearchPrivateLeaguesVariablesBuilder {
  ...
   SearchPrivateLeaguesVariablesBuilder limit(int? t) {
   _limit.value = t;
   return this;
  }

  ...
}
BolaverseConnector.instance.searchPrivateLeagues(
  term: term,
)
.limit(limit)
.execute();
```

#### Return Type
`execute()` returns a `QueryResult<SearchPrivateLeaguesData, SearchPrivateLeaguesVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.searchPrivateLeagues(
  term: term,
);
SearchPrivateLeaguesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String term = ...;

final ref = BolaverseConnector.instance.searchPrivateLeagues(
  term: term,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetLeague
#### Required Arguments
```dart
String leagueId = ...;
BolaverseConnector.instance.getLeague(
  leagueId: leagueId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetLeagueData, GetLeagueVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getLeague(
  leagueId: leagueId,
);
GetLeagueData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;

final ref = BolaverseConnector.instance.getLeague(
  leagueId: leagueId,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetLeagueByJoinCode
#### Required Arguments
```dart
String joinCode = ...;
BolaverseConnector.instance.getLeagueByJoinCode(
  joinCode: joinCode,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetLeagueByJoinCodeData, GetLeagueByJoinCodeVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getLeagueByJoinCode(
  joinCode: joinCode,
);
GetLeagueByJoinCodeData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String joinCode = ...;

final ref = BolaverseConnector.instance.getLeagueByJoinCode(
  joinCode: joinCode,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetUserLeagueCount
#### Required Arguments
```dart
String uid = ...;
BolaverseConnector.instance.getUserLeagueCount(
  uid: uid,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetUserLeagueCountData, GetUserLeagueCountVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getUserLeagueCount(
  uid: uid,
);
GetUserLeagueCountData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String uid = ...;

final ref = BolaverseConnector.instance.getUserLeagueCount(
  uid: uid,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetMyLeagues
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.getMyLeagues().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetMyLeaguesData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getMyLeagues();
GetMyLeaguesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.getMyLeagues().ref();
ref.execute();

ref.subscribe(...);
```


### GetLeagueLeaderboard
#### Required Arguments
```dart
String leagueId = ...;
BolaverseConnector.instance.getLeagueLeaderboard(
  leagueId: leagueId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetLeagueLeaderboardData, GetLeagueLeaderboardVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getLeagueLeaderboard(
  leagueId: leagueId,
);
GetLeagueLeaderboardData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;

final ref = BolaverseConnector.instance.getLeagueLeaderboard(
  leagueId: leagueId,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetChallengeLeagueLeaderboard
#### Required Arguments
```dart
String leagueId = ...;
BolaverseConnector.instance.getChallengeLeagueLeaderboard(
  leagueId: leagueId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetChallengeLeagueLeaderboardData, GetChallengeLeagueLeaderboardVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getChallengeLeagueLeaderboard(
  leagueId: leagueId,
);
GetChallengeLeagueLeaderboardData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;

final ref = BolaverseConnector.instance.getChallengeLeagueLeaderboard(
  leagueId: leagueId,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetLeagueMatchdayPredictions
#### Required Arguments
```dart
String leagueId = ...;
String competitionId = ...;
String matchday = ...;
BolaverseConnector.instance.getLeagueMatchdayPredictions(
  leagueId: leagueId,
  competitionId: competitionId,
  matchday: matchday,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetLeagueMatchdayPredictionsData, GetLeagueMatchdayPredictionsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getLeagueMatchdayPredictions(
  leagueId: leagueId,
  competitionId: competitionId,
  matchday: matchday,
);
GetLeagueMatchdayPredictionsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;
String competitionId = ...;
String matchday = ...;

final ref = BolaverseConnector.instance.getLeagueMatchdayPredictions(
  leagueId: leagueId,
  competitionId: competitionId,
  matchday: matchday,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetLeagueMatchdayMatchPredictions
#### Required Arguments
```dart
String leagueId = ...;
String competitionId = ...;
String matchday = ...;
BolaverseConnector.instance.getLeagueMatchdayMatchPredictions(
  leagueId: leagueId,
  competitionId: competitionId,
  matchday: matchday,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetLeagueMatchdayMatchPredictionsData, GetLeagueMatchdayMatchPredictionsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getLeagueMatchdayMatchPredictions(
  leagueId: leagueId,
  competitionId: competitionId,
  matchday: matchday,
);
GetLeagueMatchdayMatchPredictionsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;
String competitionId = ...;
String matchday = ...;

final ref = BolaverseConnector.instance.getLeagueMatchdayMatchPredictions(
  leagueId: leagueId,
  competitionId: competitionId,
  matchday: matchday,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetLeagueMatchPredictions
#### Required Arguments
```dart
String leagueId = ...;
String matchId = ...;
BolaverseConnector.instance.getLeagueMatchPredictions(
  leagueId: leagueId,
  matchId: matchId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetLeagueMatchPredictionsData, GetLeagueMatchPredictionsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getLeagueMatchPredictions(
  leagueId: leagueId,
  matchId: matchId,
);
GetLeagueMatchPredictionsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;
String matchId = ...;

final ref = BolaverseConnector.instance.getLeagueMatchPredictions(
  leagueId: leagueId,
  matchId: matchId,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListTeams
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.listTeams().execute();
```

#### Optional Arguments
We return a builder for each query. For ListTeams, we created `ListTeamsBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class ListTeamsVariablesBuilder {
  ...
 
  ListTeamsVariablesBuilder teamIds(List<String>? t) {
   _teamIds.value = t;
   return this;
  }

  ...
}
BolaverseConnector.instance.listTeams()
.teamIds(teamIds)
.execute();
```

#### Return Type
`execute()` returns a `QueryResult<ListTeamsData, ListTeamsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listTeams();
ListTeamsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.listTeams().ref();
ref.execute();

ref.subscribe(...);
```


### GetChallengeLeagueForCompetition
#### Required Arguments
```dart
String competitionId = ...;
String type = ...;
BolaverseConnector.instance.getChallengeLeagueForCompetition(
  competitionId: competitionId,
  type: type,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetChallengeLeagueForCompetitionData, GetChallengeLeagueForCompetitionVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getChallengeLeagueForCompetition(
  competitionId: competitionId,
  type: type,
);
GetChallengeLeagueForCompetitionData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String competitionId = ...;
String type = ...;

final ref = BolaverseConnector.instance.getChallengeLeagueForCompetition(
  competitionId: competitionId,
  type: type,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetPendingDuelInvites
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.getPendingDuelInvites().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetPendingDuelInvitesData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getPendingDuelInvites();
GetPendingDuelInvitesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.getPendingDuelInvites().ref();
ref.execute();

ref.subscribe(...);
```


### GetSentDuelInvites
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.getSentDuelInvites().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetSentDuelInvitesData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getSentDuelInvites();
GetSentDuelInvitesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.getSentDuelInvites().ref();
ref.execute();

ref.subscribe(...);
```


### GetMyDuelLeagues
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.getMyDuelLeagues().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetMyDuelLeaguesData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getMyDuelLeagues();
GetMyDuelLeaguesData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.getMyDuelLeagues().ref();
ref.execute();

ref.subscribe(...);
```


### GetUserFriends
#### Required Arguments
```dart
String uid = ...;
BolaverseConnector.instance.getUserFriends(
  uid: uid,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetUserFriendsData, GetUserFriendsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getUserFriends(
  uid: uid,
);
GetUserFriendsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String uid = ...;

final ref = BolaverseConnector.instance.getUserFriends(
  uid: uid,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListMyFriends
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.listMyFriends().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListMyFriendsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listMyFriends();
ListMyFriendsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.listMyFriends().ref();
ref.execute();

ref.subscribe(...);
```


### ListPendingFriendRequests
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.listPendingFriendRequests().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListPendingFriendRequestsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listPendingFriendRequests();
ListPendingFriendRequestsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.listPendingFriendRequests().ref();
ref.execute();

ref.subscribe(...);
```


### ListBlockedUsers
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.listBlockedUsers().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListBlockedUsersData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listBlockedUsers();
ListBlockedUsersData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.listBlockedUsers().ref();
ref.execute();

ref.subscribe(...);
```


### GetFriendshipWithUser
#### Required Arguments
```dart
String otherUid = ...;
BolaverseConnector.instance.getFriendshipWithUser(
  otherUid: otherUid,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetFriendshipWithUserData, GetFriendshipWithUserVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getFriendshipWithUser(
  otherUid: otherUid,
);
GetFriendshipWithUserData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String otherUid = ...;

final ref = BolaverseConnector.instance.getFriendshipWithUser(
  otherUid: otherUid,
).ref();
ref.execute();

ref.subscribe(...);
```


### SearchUsersByUsername
#### Required Arguments
```dart
String likePrefix = ...;
BolaverseConnector.instance.searchUsersByUsername(
  likePrefix: likePrefix,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<SearchUsersByUsernameData, SearchUsersByUsernameVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.searchUsersByUsername(
  likePrefix: likePrefix,
);
SearchUsersByUsernameData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String likePrefix = ...;

final ref = BolaverseConnector.instance.searchUsersByUsername(
  likePrefix: likePrefix,
).ref();
ref.execute();

ref.subscribe(...);
```


### GetUserProfile
#### Required Arguments
```dart
String uid = ...;
BolaverseConnector.instance.getUserProfile(
  uid: uid,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetUserProfileData, GetUserProfileVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getUserProfile(
  uid: uid,
);
GetUserProfileData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String uid = ...;

final ref = BolaverseConnector.instance.getUserProfile(
  uid: uid,
).ref();
ref.execute();

ref.subscribe(...);
```


### ListMyNotifications
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.listMyNotifications().execute();
```



#### Return Type
`execute()` returns a `QueryResult<ListMyNotificationsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.listMyNotifications();
ListMyNotificationsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.listMyNotifications().ref();
ref.execute();

ref.subscribe(...);
```


### GetMyLeagueJoinRequests
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.getMyLeagueJoinRequests().execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetMyLeagueJoinRequestsData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getMyLeagueJoinRequests();
GetMyLeagueJoinRequestsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.getMyLeagueJoinRequests().ref();
ref.execute();

ref.subscribe(...);
```


### GetLeagueJoinRequests
#### Required Arguments
```dart
String leagueId = ...;
BolaverseConnector.instance.getLeagueJoinRequests(
  leagueId: leagueId,
).execute();
```



#### Return Type
`execute()` returns a `QueryResult<GetLeagueJoinRequestsData, GetLeagueJoinRequestsVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

/// Result of a query request. Created to hold extra variables in the future.
class QueryResult<Data, Variables> extends OperationResult<Data, Variables> {
  QueryResult(super.dataConnect, super.data, super.ref);
}

final result = await BolaverseConnector.instance.getLeagueJoinRequests(
  leagueId: leagueId,
);
GetLeagueJoinRequestsData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;

final ref = BolaverseConnector.instance.getLeagueJoinRequests(
  leagueId: leagueId,
).ref();
ref.execute();

ref.subscribe(...);
```

## Mutations

### UpsertUser
#### Required Arguments
```dart
String username = ...;
String email = ...;
BolaverseConnector.instance.upsertUser(
  username: username,
  email: email,
).execute();
```

#### Optional Arguments
We return a builder for each query. For UpsertUser, we created `UpsertUserBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpsertUserVariablesBuilder {
  ...
   UpsertUserVariablesBuilder displayName(String? t) {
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

  ...
}
BolaverseConnector.instance.upsertUser(
  username: username,
  email: email,
)
.displayName(displayName)
.nationality(nationality)
.profilePictureUrl(profilePictureUrl)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpsertUserData, UpsertUserVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.upsertUser(
  username: username,
  email: email,
);
UpsertUserData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String username = ...;
String email = ...;

final ref = BolaverseConnector.instance.upsertUser(
  username: username,
  email: email,
).ref();
ref.execute();
```


### UpdateUserProfile
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.updateUserProfile().execute();
```

#### Optional Arguments
We return a builder for each query. For UpdateUserProfile, we created `UpdateUserProfileBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpdateUserProfileVariablesBuilder {
  ...
 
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

  ...
}
BolaverseConnector.instance.updateUserProfile()
.username(username)
.displayName(displayName)
.dob(dob)
.nationality(nationality)
.profilePictureUrl(profilePictureUrl)
.bio(bio)
.favouriteTeamId(favouriteTeamId)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpdateUserProfileData, UpdateUserProfileVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.updateUserProfile();
UpdateUserProfileData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.updateUserProfile().ref();
ref.execute();
```


### CompleteOnboarding
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.completeOnboarding().execute();
```



#### Return Type
`execute()` returns a `OperationResult<CompleteOnboardingData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.completeOnboarding();
CompleteOnboardingData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.completeOnboarding().ref();
ref.execute();
```


### UpsertPrediction
#### Required Arguments
```dart
String matchId = ...;
int predictedHomeScore = ...;
int predictedAwayScore = ...;
BolaverseConnector.instance.upsertPrediction(
  matchId: matchId,
  predictedHomeScore: predictedHomeScore,
  predictedAwayScore: predictedAwayScore,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<UpsertPredictionData, UpsertPredictionVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.upsertPrediction(
  matchId: matchId,
  predictedHomeScore: predictedHomeScore,
  predictedAwayScore: predictedAwayScore,
);
UpsertPredictionData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String matchId = ...;
int predictedHomeScore = ...;
int predictedAwayScore = ...;

final ref = BolaverseConnector.instance.upsertPrediction(
  matchId: matchId,
  predictedHomeScore: predictedHomeScore,
  predictedAwayScore: predictedAwayScore,
).ref();
ref.execute();
```


### CreateLeague
#### Required Arguments
```dart
String name = ...;
bool isPublic = ...;
String joinCode = ...;
BolaverseConnector.instance.createLeague(
  name: name,
  isPublic: isPublic,
  joinCode: joinCode,
).execute();
```

#### Optional Arguments
We return a builder for each query. For CreateLeague, we created `CreateLeagueBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class CreateLeagueVariablesBuilder {
  ...
   CreateLeagueVariablesBuilder maxMembers(int? t) {
   _maxMembers.value = t;
   return this;
  }
  CreateLeagueVariablesBuilder description(String? t) {
   _description.value = t;
   return this;
  }
  CreateLeagueVariablesBuilder competitionId(String? t) {
   _competitionId.value = t;
   return this;
  }
  CreateLeagueVariablesBuilder avatarKey(String? t) {
   _avatarKey.value = t;
   return this;
  }

  ...
}
BolaverseConnector.instance.createLeague(
  name: name,
  isPublic: isPublic,
  joinCode: joinCode,
)
.maxMembers(maxMembers)
.description(description)
.competitionId(competitionId)
.avatarKey(avatarKey)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<CreateLeagueData, CreateLeagueVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.createLeague(
  name: name,
  isPublic: isPublic,
  joinCode: joinCode,
);
CreateLeagueData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String name = ...;
bool isPublic = ...;
String joinCode = ...;

final ref = BolaverseConnector.instance.createLeague(
  name: name,
  isPublic: isPublic,
  joinCode: joinCode,
).ref();
ref.execute();
```


### JoinLeague
#### Required Arguments
```dart
String leagueId = ...;
BolaverseConnector.instance.joinLeague(
  leagueId: leagueId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<JoinLeagueData, JoinLeagueVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.joinLeague(
  leagueId: leagueId,
);
JoinLeagueData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;

final ref = BolaverseConnector.instance.joinLeague(
  leagueId: leagueId,
).ref();
ref.execute();
```


### JoinChallengeLeague
#### Required Arguments
```dart
String leagueId = ...;
BolaverseConnector.instance.joinChallengeLeague(
  leagueId: leagueId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<JoinChallengeLeagueData, JoinChallengeLeagueVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.joinChallengeLeague(
  leagueId: leagueId,
);
JoinChallengeLeagueData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;

final ref = BolaverseConnector.instance.joinChallengeLeague(
  leagueId: leagueId,
).ref();
ref.execute();
```


### LeaveLeague
#### Required Arguments
```dart
String leagueId = ...;
BolaverseConnector.instance.leaveLeague(
  leagueId: leagueId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<LeaveLeagueData, LeaveLeagueVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.leaveLeague(
  leagueId: leagueId,
);
LeaveLeagueData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;

final ref = BolaverseConnector.instance.leaveLeague(
  leagueId: leagueId,
).ref();
ref.execute();
```


### UpdateLeague
#### Required Arguments
```dart
String leagueId = ...;
BolaverseConnector.instance.updateLeague(
  leagueId: leagueId,
).execute();
```

#### Optional Arguments
We return a builder for each query. For UpdateLeague, we created `UpdateLeagueBuilder`. For queries and mutations with optional parameters, we return a builder class.
The builder pattern allows Data Connect to distinguish between fields that haven't been set and fields that have been set to null. A field can be set by calling its respective setter method like below:
```dart
class UpdateLeagueVariablesBuilder {
  ...
   UpdateLeagueVariablesBuilder name(String? t) {
   _name.value = t;
   return this;
  }
  UpdateLeagueVariablesBuilder maxMembers(int? t) {
   _maxMembers.value = t;
   return this;
  }
  UpdateLeagueVariablesBuilder avatarKey(String? t) {
   _avatarKey.value = t;
   return this;
  }

  ...
}
BolaverseConnector.instance.updateLeague(
  leagueId: leagueId,
)
.name(name)
.maxMembers(maxMembers)
.avatarKey(avatarKey)
.execute();
```

#### Return Type
`execute()` returns a `OperationResult<UpdateLeagueData, UpdateLeagueVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.updateLeague(
  leagueId: leagueId,
);
UpdateLeagueData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;

final ref = BolaverseConnector.instance.updateLeague(
  leagueId: leagueId,
).ref();
ref.execute();
```


### DeleteLeague
#### Required Arguments
```dart
String leagueId = ...;
BolaverseConnector.instance.deleteLeague(
  leagueId: leagueId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteLeagueData, DeleteLeagueVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.deleteLeague(
  leagueId: leagueId,
);
DeleteLeagueData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String leagueId = ...;

final ref = BolaverseConnector.instance.deleteLeague(
  leagueId: leagueId,
).ref();
ref.execute();
```


### SendFriendRequest
#### Required Arguments
```dart
String addresseeUid = ...;
BolaverseConnector.instance.sendFriendRequest(
  addresseeUid: addresseeUid,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<SendFriendRequestData, SendFriendRequestVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.sendFriendRequest(
  addresseeUid: addresseeUid,
);
SendFriendRequestData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String addresseeUid = ...;

final ref = BolaverseConnector.instance.sendFriendRequest(
  addresseeUid: addresseeUid,
).ref();
ref.execute();
```


### AcceptFriendRequest
#### Required Arguments
```dart
String requestId = ...;
BolaverseConnector.instance.acceptFriendRequest(
  requestId: requestId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<AcceptFriendRequestData, AcceptFriendRequestVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.acceptFriendRequest(
  requestId: requestId,
);
AcceptFriendRequestData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String requestId = ...;

final ref = BolaverseConnector.instance.acceptFriendRequest(
  requestId: requestId,
).ref();
ref.execute();
```


### DeclineFriendRequest
#### Required Arguments
```dart
String requestId = ...;
BolaverseConnector.instance.declineFriendRequest(
  requestId: requestId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeclineFriendRequestData, DeclineFriendRequestVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.declineFriendRequest(
  requestId: requestId,
);
DeclineFriendRequestData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String requestId = ...;

final ref = BolaverseConnector.instance.declineFriendRequest(
  requestId: requestId,
).ref();
ref.execute();
```


### CancelFriendRequest
#### Required Arguments
```dart
String requestId = ...;
BolaverseConnector.instance.cancelFriendRequest(
  requestId: requestId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<CancelFriendRequestData, CancelFriendRequestVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.cancelFriendRequest(
  requestId: requestId,
);
CancelFriendRequestData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String requestId = ...;

final ref = BolaverseConnector.instance.cancelFriendRequest(
  requestId: requestId,
).ref();
ref.execute();
```


### Unfriend
#### Required Arguments
```dart
String friendshipId = ...;
BolaverseConnector.instance.unfriend(
  friendshipId: friendshipId,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<UnfriendData, UnfriendVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.unfriend(
  friendshipId: friendshipId,
);
UnfriendData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String friendshipId = ...;

final ref = BolaverseConnector.instance.unfriend(
  friendshipId: friendshipId,
).ref();
ref.execute();
```


### UpsertDeviceToken
#### Required Arguments
```dart
String token = ...;
String platform = ...;
BolaverseConnector.instance.upsertDeviceToken(
  token: token,
  platform: platform,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<UpsertDeviceTokenData, UpsertDeviceTokenVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.upsertDeviceToken(
  token: token,
  platform: platform,
);
UpsertDeviceTokenData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String token = ...;
String platform = ...;

final ref = BolaverseConnector.instance.upsertDeviceToken(
  token: token,
  platform: platform,
).ref();
ref.execute();
```


### UpdateMyLocale
#### Required Arguments
```dart
String locale = ...;
BolaverseConnector.instance.updateMyLocale(
  locale: locale,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<UpdateMyLocaleData, UpdateMyLocaleVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.updateMyLocale(
  locale: locale,
);
UpdateMyLocaleData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String locale = ...;

final ref = BolaverseConnector.instance.updateMyLocale(
  locale: locale,
).ref();
ref.execute();
```


### SetMyPreferredLocale
#### Required Arguments
```dart
String preferredLocale = ...;
BolaverseConnector.instance.setMyPreferredLocale(
  preferredLocale: preferredLocale,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<SetMyPreferredLocaleData, SetMyPreferredLocaleVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.setMyPreferredLocale(
  preferredLocale: preferredLocale,
);
SetMyPreferredLocaleData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String preferredLocale = ...;

final ref = BolaverseConnector.instance.setMyPreferredLocale(
  preferredLocale: preferredLocale,
).ref();
ref.execute();
```


### DeleteDeviceToken
#### Required Arguments
```dart
String token = ...;
BolaverseConnector.instance.deleteDeviceToken(
  token: token,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<DeleteDeviceTokenData, DeleteDeviceTokenVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.deleteDeviceToken(
  token: token,
);
DeleteDeviceTokenData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String token = ...;

final ref = BolaverseConnector.instance.deleteDeviceToken(
  token: token,
).ref();
ref.execute();
```


### MarkNotificationRead
#### Required Arguments
```dart
String id = ...;
BolaverseConnector.instance.markNotificationRead(
  id: id,
).execute();
```



#### Return Type
`execute()` returns a `OperationResult<MarkNotificationReadData, MarkNotificationReadVariables>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.markNotificationRead(
  id: id,
);
MarkNotificationReadData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
String id = ...;

final ref = BolaverseConnector.instance.markNotificationRead(
  id: id,
).ref();
ref.execute();
```


### MarkAllNotificationsRead
#### Required Arguments
```dart
// No required arguments
BolaverseConnector.instance.markAllNotificationsRead().execute();
```



#### Return Type
`execute()` returns a `OperationResult<MarkAllNotificationsReadData, void>`
```dart
/// Result of an Operation Request (query/mutation).
class OperationResult<Data, Variables> {
  OperationResult(this.dataConnect, this.data, this.ref);
  Data data;
  OperationRef<Data, Variables> ref;
  FirebaseDataConnect dataConnect;
}

final result = await BolaverseConnector.instance.markAllNotificationsRead();
MarkAllNotificationsReadData data = result.data;
final ref = result.ref;
```

#### Getting the Ref
Each builder returns an `execute` function, which is a helper function that creates a `Ref` object, and executes the underlying operation.
An example of how to use the `Ref` object is shown below:
```dart
final ref = BolaverseConnector.instance.markAllNotificationsRead().ref();
ref.execute();
```

