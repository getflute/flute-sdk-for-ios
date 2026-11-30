// FluteMobileSDK Wrapper
// This wrapper provides access to the binary frameworks
// Both frameworks require external dependencies that must be provided

import Foundation

// In SPM, binary target name MUST match the module name inside the framework
// The framework's module is "Flute" (from PRODUCT_MODULE_NAME)
// Framework file is named "Flute.xcframework" and module inside is "Flute"
// We import using the target name, which matches the module name
// Note: @_exported import may not work with binary targets, so types must be accessed via module prefix
// Example: Flute.FluteMobileSdk, Flute.LogLevel, Flute.Environment
@_exported import Flute

// CloudCommerce (Mastercard's Tap to Pay SDK) is linked through the target's dependencies but not
// re-exported: Flute's API uses none of its types, and some of them share names with Flute's
// (OperationType, TransactionDetails), which would make those names ambiguous in the app's code.

// Import dependencies required by FluteMobileSdk
@_exported import OpenAPIRuntime
@_exported import OpenAPIURLSession
@_exported import HTTPTypes

// Import dependencies required by CloudCommerce
@_exported import CryptoSwift
@_exported import SwiftASN1
@_exported import X509

// Note: Both FluteMobileSdk and CloudCommerce require external dependencies.
// These dependencies are linked dynamically at runtime to avoid duplicate class definitions.
