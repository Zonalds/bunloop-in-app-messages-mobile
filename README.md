# Bunloop In-app Messages for iOS

Show cards, banners and rich modals in your signed-in app.

## Install

In Xcode, choose File → Add Package Dependencies, enter https://github.com/Zonalds/bunloop-in-app-messages-mobile, select version 0.1.0-beta.1 and add the BunloopInApp product.

## Show in-app messages

In **Settings → Messaging → Channels → In-app messages**, choose **Copy App ID** under **Public App ID**. Use the Website and environment you want to test.

![Bunloop Channels settings with the in-app Copy App ID button](https://bunloop.com/product/guides/in-app-message-app-id.png)

Connect `getInAppToken` to your authenticated session function once, then identify by Bunloop contact ID or verified email. See the [in-app identity guide](https://bunloop.com/help/identify-in-app-message-recipients#mobile).

![Rich in-app modal with report details and actions in the SwiftUI sample](screenshots/in-app-message.png)

Captured from the SwiftUI sample on the iPhone 16 simulator.

```swift
import BunloopInApp

let client = try BunloopInAppClient(
    appID: "YOUR_APP_ID",
    getInAppToken: { try await appAuth.refreshSession().inboxToken }
)
try await client.identify(.contactID(user.bunloopContactId))
// Or use: try await client.identify(.email(user.verifiedEmail))

// Attach to the signed-in root view.
SignedInApp().bunloopInAppMessages(client: client)
```

The modifier handles foreground and background transitions. In UIKit, host the SwiftUI view with `UIHostingController`. Pass `onNavigate` to handle an HTTPS link in your app.

Unmount the overlay before awaiting `client.reset()` on sign-out. Create a new client when a different account signs in. For a first test, open the app as a contact subscribed to the in-app topic, then trigger a message from Bunloop. The foreground app claims one eligible message at a time. Cards, banners, and modals apply your mobile placement from Appearance. Tap a video block to open its HTTPS source.

[Follow the SwiftUI setup guide](https://bunloop.com/help/set-up-in-app-messages/ios) · [Send a test message](https://bunloop.com/help/send-in-app-messages) · [Troubleshoot delivery](https://bunloop.com/help/troubleshoot-in-app-messages)
