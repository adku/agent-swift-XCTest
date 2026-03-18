//  Created by ReportPortal Community
//  Copyright 2025 EPAM Systems
//
//  Licensed under the Apache License, Version 2.0 (the "License");
//  you may not use this file except in compliance with the License.
//  You may obtain a copy of the License at
//
//      https://www.apache.org/licenses/LICENSE-2.0
//
//  Unless required by applicable law or agreed to in writing, software
//  distributed under the License is distributed on an "AS IS" BASIS,
//  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
//  See the License for the specific language governing permissions and
//  limitations under the License.
//

import Foundation
import XCTest

/// Built-in AttributeProvider that reads attributes from environment variables
///
/// This provider reads specified environment variables and converts them to
/// ReportPortal attributes. Keys are automatically converted to lowercase.
///
/// ## Use Cases
/// - CI/CD pipelines setting dynamic metadata
/// - Test plan configuration via environment variables
/// - Cross-platform attribute injection
///
/// ## Configuration
/// 1. Specify environment variable names in Info.plist:
/// ```xml
/// <key>ReportPortalAttributeKeys</key>
/// <array>
///     <string>COMPONENT</string>
///     <string>SCENARIO_OWNER</string>
/// </array>
/// ```
///
/// 2. Set environment variables in your test plan or CI:
/// ```json
/// {
///   "defaultOptions": {
///     "environmentVariableEntries": [
///       { "key": "COMPONENT", "value": "user-service" },
///       { "key": "SCENARIO_OWNER", "value": "team-a" }
///     ]
///   }
/// }
/// ```
///
/// 3. Result in ReportPortal:
/// - `component: user-service`
/// - `scenario_owner: team-a`
///
/// ## Example: Jenkins/GitHub Actions
/// ```bash
/// export COMPONENT="payment-service"
/// export SCENARIO_OWNER="payments-team"
/// xcodebuild test -scheme MyApp
/// ```
public final class EnvironmentAttributeProvider: AttributeProvider {

    // MARK: - Properties

    /// Environment variable names to read
    private let keys: [String]

    // MARK: - Initialization

    /// Initialize with environment variable keys to read
    ///
    /// Keys are case-sensitive and should match the environment variable names exactly.
    /// Attribute keys in ReportPortal will be the lowercase version of the environment variable name.
    ///
    /// - Parameter keys: Array of environment variable names (e.g., ["COMPONENT", "SCENARIO_OWNER"])
    ///
    /// ## Example
    /// ```swift
    /// let provider = EnvironmentAttributeProvider(keys: ["COMPONENT", "TEAM"])
    /// // If env vars are: COMPONENT=user-service, TEAM=alpha
    /// // ReportPortal attributes: component:user-service, team:alpha
    /// ```
    public init(keys: [String]) {
        self.keys = keys
    }

    // MARK: - AttributeProvider

    public func attributes(for test: XCTestCase) -> [[String: String]] {
        var attributes: [[String: String]] = []

        for key in keys {
            if let value = ProcessInfo.processInfo.environment[key] {
                attributes.append([
                    "key": key.lowercased(),
                    "value": value
                ])
            }
        }

        return attributes
    }
}
