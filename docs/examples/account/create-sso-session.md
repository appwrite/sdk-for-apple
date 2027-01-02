```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID

let account = Account(client)

let success = try await account.createSSOSession(
    providerId: "<PROVIDER_ID>",
    success: "https://example.com", // optional
    failure: "https://example.com", // optional
    state: "<STATE>" // optional
)

```
