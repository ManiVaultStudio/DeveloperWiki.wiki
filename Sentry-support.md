ManiVault supports crash and error handling using [Sentry](https://sentry.io/welcome/). When the application crashes, ManiVault gives the user the option to send crash information to [our self-hosted Sentry server](https://lkebsentry.nl/). On this portal, plugin devewlopers can debug the crash reports, tracing where and why things go wrong. For optimal use of this system, Sentry needs additional symbol information. This makes the  raw crash stack trace easier to debug because functions are decorated in a human-friendly way. Also, if all info is available it can give source code context in the location s where problems occur.

Currently, we support Sentry for Windows release builds. 

To enable this, make sure our LKEB organization secrets are passed on to thge centralized `github-actions` repository:

```

```