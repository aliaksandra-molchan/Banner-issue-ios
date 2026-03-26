# Banner Layout Issue — iOS Reproducible Demo

This project reproduces a banner alignment regression introduced in Appodeal iOS SDK 4.0.

## How to run

1. Install dependencies
2. Open `AppodealDemo.xcworkspace`
3. Select the `AppodealSwiftDemo` scheme
4. Run 

## Issue

| SDK version | Banner position |
|---|---|
| 3.11.0 | Centered correctly |
| 4.0 | Shifted to the leading edge (left) |

The integration code and Auto Layout constraints are identical in both cases. 

## FIX toggle

The debug screen includes a **BUG / FIX toggle** in the top-right corner.

When switched to FIX, the app applies a client-side workaround that attempts to center the banner on SDK 4.0.

This toggle is intended to evaluate a potential workaround for the client on the current SDK version while waiting for an official fix.
