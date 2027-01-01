# ExpenseTracker

A native iOS expense tracker built with Swift, UIKit, Storyboards, MVC and Core Data.

## Features
- Add, edit and delete expenses with categories and dates.
- Calculate total expenses and view a monthly summary.
- Persist records locally with Core Data.
- Light and dark appearance.

## Testing
The project contains XCTest unit tests and XCUITest UI tests for storage and application behavior. The existing 9 unit tests and 7 UI tests passed on Xcode 27.3 / iOS 27.3 during recovery verification.

## Run locally

```bash
git clone https://github.com/Shumail-Shehzad/ExpenseTracker-Clean.git
cd ExpenseTracker-Clean
open ExpenseTracker.xcodeproj
```

Select the ExpenseTracker scheme and an iPhone simulator in Xcode, then press Run.

Create sample expenses, check totals and monthly categories, edit a record and restart to verify persistence. Run tests from Xcode's Test navigator or with Command-U.

## Screenshots
| Dashboard | Add expense | Monthly summary | Dark mode |
| --- | --- | --- | --- |
| ![Dashboard](Screenshots/01-Dashboard.png) | ![Add expense](Screenshots/02-AddExpense.png) | ![Monthly summary](Screenshots/04-MonthlySummary.png) | ![Dark mode](Screenshots/05-DarkMode.png) |

Built by Shumail Shehzad as part of his native iOS development portfolio.
