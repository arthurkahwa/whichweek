import XCTest

@MainActor
final class SnapshotTests: XCTestCase {

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
        let app = XCUIApplication()
        setupSnapshot(app)
        app.launch()
    }

    func testTakeScreenshots() throws {
        let app = XCUIApplication()
        // Screen 1: Week tab (shown by default on launch)
        snapshot("01-WeekView")
        // Screen 2: Days tab — PillTabSwitcher uses accessibilityIdentifier "tab-days"
        let tabDays = app.buttons["tab-days"]
        XCTAssertTrue(tabDays.waitForExistence(timeout: 5), "tab-days button not found")
        tabDays.tap()
        snapshot("02-DaysView")
    }
}
