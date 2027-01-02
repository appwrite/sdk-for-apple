```swift
import Appwrite
import AppwriteEnums

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID

let apps = Apps(client)

let usageApp = try await apps.getUsage(
    appId: "<APP_ID>",
    range: .twentyFourHours // optional
)

```
