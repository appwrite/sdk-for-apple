```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID

let teams = Teams(client)

let team = try await teams.updateSSORequired(
    teamId: "<TEAM_ID>",
    required: false,
    duration: 0 // optional
)

```
