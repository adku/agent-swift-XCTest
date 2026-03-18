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

/// Protocol for providing custom attributes to test items in ReportPortal
///
/// Implement this protocol to attach custom metadata to individual test cases.
/// Attributes appear as key-value pairs in ReportPortal test items, enabling
/// filtering and grouping of test results by custom dimensions.
///
/// ## Use Cases
/// - Component/service being tested
/// - Test owner/team identification
/// - Environment information
/// - Compliance metadata (e.g., EQF standards)
/// - Test categorization
///
/// ## Example Implementation
/// ```swift
/// class TeamAttributeProvider: AttributeProvider {
///     func attributes(for test: XCTestCase) -> [[String: String]] {
///         return [
///             ["key": "component", "value": "user-service"],
///             ["key": "owner", "value": "team-a"]
///         ]
///     }
/// }
/// ```
public protocol AttributeProvider {
    /// Provide custom attributes for a test case
    ///
    /// Called when a test starts, before creating the test item in ReportPortal.
    /// Return an array of key-value dictionaries that will be attached to the test item.
    ///
    /// - Parameter test: The XCTestCase instance being executed
    /// - Returns: Array of attribute dictionaries with "key" and "value" strings
    ///
    /// - Note: Empty arrays are valid and result in no custom attributes being added
    func attributes(for test: XCTestCase) -> [[String: String]]
}
