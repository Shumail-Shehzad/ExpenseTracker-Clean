
import XCTest

final class ExpenseTrackerUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testApplicationLaunch() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-UITesting"]
        app.launch()

        XCTAssertEqual(
            app.state,
            .runningForeground,
            "ExpenseTracker should launch successfully."
        )
    }

    @MainActor
    func testEmptyStorageOnLaunch() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-UITesting"]
        app.launch()

        let totalAmountLabel = app.staticTexts["totalAmountLabel"]

        XCTAssertTrue(
            totalAmountLabel.waitForExistence(timeout: 5),
            "Total amount label should exist."
        )

        XCTAssertEqual(
            totalAmountLabel.label,
            "Rs. 0.00",
            "Total expenses should be zero."
        )

        let expensesTable = app.tables["expensesTableView"]

        XCTAssertTrue(
            expensesTable.exists,
            "Expenses table should exist."
        )

        XCTAssertEqual(
            expensesTable.cells.count,
            0,
            "Expense list should be empty."
        )

        let emptyLabel = app.staticTexts["emptyExpensesLabel"]

        XCTAssertTrue(
            emptyLabel.waitForExistence(timeout: 5),
            "Empty expenses message should appear."
        )
    }

    @MainActor
    func testMonthlySummaryButton() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-UITesting"]
        app.launch()

        let button = app.buttons["monthlySummaryButton"]

        XCTAssertTrue(
            button.waitForExistence(timeout: 5),
            "Monthly Summary button should exist."
        )

        XCTAssertTrue(
            button.isEnabled,
            "Monthly Summary button should be enabled."
        )

        XCTAssertTrue(
            button.isHittable,
            "Monthly Summary button should be tappable."
        )

        button.tap()

        let summaryScreen = app.navigationBars["Monthly Summary"]

        XCTAssertTrue(
            summaryScreen.waitForExistence(timeout: 5),
            "Monthly Summary screen should open after tapping the button."
        )
    }
}
