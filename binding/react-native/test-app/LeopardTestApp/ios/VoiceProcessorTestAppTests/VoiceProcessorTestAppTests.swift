import UIKit
import XCTest

final class LeopardTestAppTests: XCTestCase {
    private let timeout: TimeInterval = 600
    private let textToLookFor = "Welcome to React"

    @MainActor
    private func findSubview(
        in view: UIView,
        matching predicate: (UIView) -> Bool
    ) -> Bool {
        if predicate(view) {
            return true
        }

        return view.subviews.contains {
            findSubview(in: $0, matching: predicate)
        }
    }

    @MainActor
    func testRendersWelcomeScreen() throws {
        let window = try XCTUnwrap(
            UIApplication.shared.delegate?.window ?? nil
        )

        let viewController = try XCTUnwrap(
            window.rootViewController
        )

        let deadline = Date().addingTimeInterval(timeout)
        var foundElement = false

        while Date() < deadline && !foundElement {
            RunLoop.main.run(
                until: Date().addingTimeInterval(0.1)
            )

            foundElement = findSubview(in: viewController.view) {
                $0.accessibilityLabel == textToLookFor
            }
        }

        XCTAssertTrue(
            foundElement,
            "Couldn't find element with text '\(textToLookFor)' in \(timeout) seconds"
        )
    }
}
