# Bunloop In-app Messages for Android

Show cards, banners and rich modals in your signed-in app.

## Install

```
implementation("com.bunloop:in-app-messages:0.1.0-beta.1")
```

Add the dependency to your app module with mavenCentral() enabled. Use Android 8.0 or later and include android.permission.INTERNET.

## Show in-app messages

In **Settings → Messaging → Channels → In-app messages**, choose **Copy App ID** under **Public App ID**. Use the Website and environment you want to test.

![Bunloop Channels settings with the in-app Copy App ID button](https://bunloop.com/product/guides/in-app-message-app-id.png)

Connect `getInAppToken` to your authenticated session function once, then identify by Bunloop contact ID or verified email. See the [in-app identity guide](https://bunloop.com/help/identify-in-app-message-recipients#mobile).

![Rich in-app modal with report details and actions in the Android sample](screenshots/in-app-message.png)

Captured from the native Android sample on the Android 15 emulator.

```kotlin
import android.widget.FrameLayout
import com.bunloop.inapp.BunloopInAppMessages
import com.bunloop.inapp.BunloopInAppClient
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext

val client = BunloopInAppClient(
    appId = "YOUR_APP_ID",
    getInAppToken = { appAuth.refreshSessionBlocking().inboxToken },
)
withContext(Dispatchers.IO) {
    client.identify(contactId = user.bunloopContactId)
    // Or use: client.identify(email = user.verifiedEmail)
}

val overlay = BunloopInAppMessages(this, client)
root.addView(overlay, FrameLayout.LayoutParams(-1, -1))
```

Here `root` is your signed-in Activity’s root `FrameLayout`. In a Compose Activity, add the overlay to the Activity’s root frame after setting up Compose. Use `View.GONE` on screens such as checkout. Pass an optional navigation callback to handle HTTPS links yourself.

Remove the overlay and call `client.reset()` off the main thread before sign-out. Create a new client when a different account signs in. For a first test, open the app as a contact subscribed to the in-app topic, then trigger a message from Bunloop. The foreground app claims one eligible message at a time. Cards, banners, and modals apply your mobile placement from Appearance. Tap a video block to open its HTTPS source.

[Follow the Android setup guide](https://bunloop.com/help/set-up-in-app-messages/android) · [Send a test message](https://bunloop.com/help/send-in-app-messages) · [Troubleshoot delivery](https://bunloop.com/help/troubleshoot-in-app-messages)
