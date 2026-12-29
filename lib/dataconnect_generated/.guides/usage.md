# Basic Usage

```dart
BolaverseConnector.instance.UpsertUser(upsertUserVariables).execute();
BolaverseConnector.instance.UpdateUserProfile(updateUserProfileVariables).execute();
BolaverseConnector.instance.CompleteOnboarding().execute();
BolaverseConnector.instance.UpsertPrediction(upsertPredictionVariables).execute();
BolaverseConnector.instance.CreateLeague(createLeagueVariables).execute();
BolaverseConnector.instance.JoinLeague(joinLeagueVariables).execute();
BolaverseConnector.instance.JoinChallengeLeague(joinChallengeLeagueVariables).execute();
BolaverseConnector.instance.LeaveLeague(leaveLeagueVariables).execute();
BolaverseConnector.instance.UpdateLeague(updateLeagueVariables).execute();
BolaverseConnector.instance.DeleteLeague(deleteLeagueVariables).execute();

```

## Optional Fields

Some operations may have optional fields. In these cases, the Flutter SDK exposes a builder method, and will have to be set separately.

Optional fields can be discovered based on classes that have `Optional` object types.

This is an example of a mutation with an optional field:

```dart
await BolaverseConnector.instance.ListTeams({ ... })
.teamIds(...)
.execute();
```

Note: the above example is a mutation, but the same logic applies to query operations as well. Additionally, `createMovie` is an example, and may not be available to the user.

