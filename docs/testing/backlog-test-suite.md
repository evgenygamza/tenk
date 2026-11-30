# Backlog verification

## Activity title typography

Task: `#85` — Согласовать шрифт и вёрстку заголовка активности.

Branch: `task/85-russian-activity-semibold`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #85 — Cyrillic and Latin activity titles use Nunito with their agreed weights | Populated Activities with `Гитара` and `Guitar` as activity names | `flutter test test/home_practice_flow_test.dart` | Cyrillic title uses Nunito weight 600; Latin title uses Nunito weight 800 | PASS — all 14 tests in the file passed (2026-11-30) |
| #85 — Long titles remain readable on a narrow screen with enlarged text | Populated Activities, 320 × 640 viewport, text scale 1.8, long Cyrillic activity name | `flutter test test/home_practice_flow_test.dart` | The complete title wraps across lines, has no line limit or ellipsis, and causes no layout exception | PASS — responsive title widget test passed in the 14-test file (2026-11-30) |

## Goal milestone landmarks

Task: `#62` — Подготовить отдельные landmark-иллюстрации для ступеней целей.

Branch: `feat/62-landmark-illustrations`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #62 — Every milestone selects its own artwork | Supported goals: 10, 50, 100, 250, 500, 1,000–9,000, and 10,000 hours | `flutter test test/activity_landmark_test.dart` | Each milestone renders the matching dedicated image and semantic label | PASS — all 15 milestone cases passed in the full suite |
| #62 — Activities chooses the next goal from lifetime practice | Activity with 27h 30m total practice | `flutter test test/home_practice_flow_test.dart` | Activities shows the dedicated 50-hour landmark, selected from the next goal | PASS — Activities selected the 50-hour landmark |
| #62 — Artwork stays attached to its island anchor at both sizes | Populated Activities with milestones at different progress levels | Run `flutter test test/home_practice_flow_test.dart`; inspect compact (320 × 568) and ordinary (390 × 844) layouts | Each landmark sits at the trail endpoint over the shared background, with no duplicate background, detached shadow, clipping, or unreadable inscription | NOT RUN |
| #62 — Regression coverage | Current task branch | `flutter test --reporter expanded` | All automated tests pass | PASS — 94 tests passed |
| #62 — Static analysis | Current task branch | `flutter analyze` | No issues found | NOT RUN |

## Activities panorama carousel

Task: `#81` — Добавить карусель активностей с панорамным фоном.

Branch: `task/81-activities-carousel`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #81 — Swipe changes the selected activity and panorama together | Two saved activities; second is selected | Run `flutter test test/app_test.dart`; swipe between the two pages | Only saved activities are reachable; the name, selector, page, and persisted selected index stay synchronized | NOT RUN |
| #81 — Selector opens its matching page | Two saved activities | Run `flutter test test/app_test.dart`; select each activity using its icon | The matching activity and panorama page are selected and saved | NOT RUN |
| #81 — Create and delete preserve the page selection | Two saved activities; second is selected | Run `flutter test test/app_test.dart`; create an activity, delete another, then restart the app | The new activity uses the next page; deletion selects the correct remaining page; restart restores the same activity and page | NOT RUN |
| #81 — Activity finish content uses its trail endpoint | A page with an activity-specific finish builder | Run `flutter test test/app_test.dart` | The activity-specific finish slot is separate from the background and its bottom center matches the measured source PNG endpoint after applying the same camera scale and offset | NOT RUN |
| #81 — Camera passes through transition scenery | The supplied 8400×2600 PNG; reference frames are 1200×2600 | Run `flutter test test/activity_panorama_layout_test.dart test/app_test.dart`; compare the first frame, halfway through a swipe, and the second frame | The camera passes through the source area between stopped frames; image height and vertical position stay constant; milestones move with the artwork | NOT RUN |
| #81 — Runtime graphics use the shared UI folder | Current task branch | Inspect `lib/ui/graphics/` and `pubspec.yaml`; open Welcome, empty Activities, and populated Activities | All runtime PNGs load from the shared folder; the supplied panorama remains unchanged; the review diagram is not bundled as runtime artwork | NOT RUN |
| #81 — Five-activity limit | Five saved activities | Run `flutter test test/app_test.dart` | Five pages are available and the add button is hidden | NOT RUN |
| #81 — Panorama placement on compact and standard screens | iOS simulator at 320×568 and a standard portrait size | Run `bash scripts/run-ios-simulator.sh`; swipe through available activities | Each centered peninsula stays separate; sea gutters appear between pages during transitions; paths and finish anchors align; tilt-shift remains visible; existing controls remain usable | NOT RUN |
| #81 — Automated regression coverage | Current task branch | `flutter test test/activity_panorama_layout_test.dart test/app_test.dart test/home_practice_flow_test.dart test/welcome_screen_test.dart` | Camera geometry, carousel scenarios, and existing Activities/Welcome behavior pass | NOT RUN |
| #81 — Static analysis | Current task branch | `flutter analyze` | No issues found | NOT RUN |

## MVP Activities timer button

Task: `#69` — Добавить MVP-кнопку запуска и остановки таймера в Activities.

Branch: `task/69-activities-mvp-timer-button`.

Historical #69 mock behavior; replaced by the #52 daily timer below.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #69 — Button sends Start and Stop to the mock | Populated Activities; mock timer starts stopped | Run `flutter test test/home_practice_flow_test.dart`; tap the timer control twice | The mock receives Start then Stop, and the button changes Play → Stop → Play | NOT RUN |
| #69 — Timer control stays inside Activities | Populated Activities for `Гитара` | Run `flutter test test/home_practice_flow_test.dart` and activate the timer | Activities remains the active page; deprecated Practice is not opened | NOT RUN |
| #69 — Regression coverage | Current task branch | `flutter test --reporter expanded` | All automated tests pass | NOT RUN |
| #69 — Static analysis | Current task branch | `flutter analyze` | No issues found | NOT RUN |

Issue #52 replaces the mock receiver with a persistent daily timer. The earlier
MVP button scenarios are historical and no longer describe the current control.

## Daily timer and activity totals

Task: `#52` — Перейти на дневной учёт времени и единое управление таймером.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #52 — Start creates one running timer | Stopped timer; activity ID `activity-1` | Run `flutter test test/daily_timer_controller_test.dart`; start twice for different IDs | Only the first activity is active and one running timestamp is stored | PASS — full suite, 43 tests (2026-11-04) |
| #52 — Stop ends tracking and preserves totals | Timer starts at 23:55 and stops at 00:05 | Run `flutter test test/daily_timer_controller_test.dart` | The timer returns to `stopped`; five minutes are stored on each day, for a total of 10 minutes | PASS — full suite, 43 tests (2026-11-04) |
| #52 — Running state restores after restart | Timer starts at 10:00; app data persists | Relaunch app or restore controller from the repository at 10:07, then stop | Timer is still `running`; seven minutes are added to totals when stopped | PASS — full suite, 43 tests (2026-11-04) |
| #52 — Stopped state restores after restart | Timer was stopped and app data persists | Relaunch app or restore controller from the repository | Timer restores as `stopped`; no activity remains active | PASS — full suite, 43 tests (2026-11-04) |
| #52 — Legacy paused data migrates to stopped | Saved data has an active activity, no running timestamp, and existing totals | Run `flutter test test/daily_timer_controller_test.dart` | Timer restores as `stopped`; existing totals remain and the stale active activity is cleared | PASS — full suite, 43 tests (2026-11-04) |
| #52 — Persistent storage restores timer state | A running timer and one saved daily total | Run `flutter test test/shared_preferences_daily_timer_repository_test.dart` | The running activity, timestamp, and day total are restored from local storage | PASS — full suite, 43 tests (2026-11-04) |
| #52 — Switch activities while timer runs | Two saved activities; first is selected | Start the timer, then select the second activity | Selection changes; the timer remains bound to the first activity and the second activity's timer button is disabled | PASS — full suite, 43 tests (2026-11-04) |
| #52 — Stop allows tracking another activity | Two saved activities; timer is running for the first | Stop the timer and select the second activity | The timer is `stopped`; the second activity can be started | PASS — full suite, 43 tests (2026-11-04) |
| #52 — No session editor or running counter | Populated Activities | Inspect timer control while stopped and while running | Start and Stop are clearly announced; no digital elapsed counter or session save UI appears | PASS — full suite, 43 tests (2026-11-04) |
| #52 — Regression coverage | Current task branch | `flutter test --reporter expanded` | All widget and repository tests pass | PASS — 43 tests (2026-11-04) |
| #52 — Static analysis | Current task branch | `flutter analyze` | No issues found | NOT RUN |

Daily totals are persisted by activity ID and local calendar day. The timer has
only two states: `running` and `stopped`. Earlier test records may describe the
superseded pause/resume behavior and do not verify this specification. The
previous screen-local Practice prototype has been removed. The user runs checks
and reports `OK` or `NOT OK`.

## Activity goal progress

Task: `#61` — Перенести прогресс и расчёт ближайшей цели.

Branch: `task/61-goal-progress`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #61 — Goal steps and progress | Activity total at, below, and between goal steps | `flutter test test/activity_goal_progress_test.dart` | Uses steps 10, 50, 100, 250, 500, 1,000, then every 1,000 through 10,000 hours; progress is measured from the previous step to the next | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Imported time and saved practice | Fixture: 5 imported hours plus 45 minutes on each of the last 30 local days | `flutter test test/shared_preferences_first_activity_repository_test.dart test/home_practice_flow_test.dart` | Imported minutes persist with the activity; Activities shows Total · 27h 30m, This week · 2h 15m / 3h, and a 30 days estimate; milestone progress remains covered at model level | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Recent pace and hidden estimate | Timer has daily totals within and outside the last 30 local days; one activity has only four days of recorded history; one has imported time only | `flutter test test/daily_timer_controller_test.dart test/activity_goal_progress_test.dart test/home_practice_flow_test.dart` | Use the last 30 local days for established activities and the shorter observed history for newer ones; include a running interval, exclude older and other-activity time, and hide ETA without recorded pace | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Current-week practice summary | Selected activity has totals before Monday, during this week, and a running interval today | `flutter test test/daily_timer_controller_test.dart test/home_practice_flow_test.dart` | Show only the selected activity's Monday-through-today timer total; include the running interval and exclude imported time and other activities | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Regression coverage | Current task branch | `flutter test --reporter expanded` | Existing activity, timer, and panorama flows continue to work | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Static analysis | Current task branch | `flutter analyze` | No issues found | PASS — agent-run at owner request, 2026-11-16 |

## Session timer widget — follow-up to #61

Branch: `task/61-goal-progress`. Design: `docs/design/session-timer-widget/SPEC.md`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #61 — Weekly ring and lifetime metrics | 65h imported; empty week, 140m this week, then 4h this week; other-activity and Sunday totals | `flutter test test/session_timer_widget_test.dart` | Ring is 0%, 77.8%, then 100%; imported time does not fill it; actual weekly/lifetime totals continue past the target | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Daily counter and restart | Saved practice today/yesterday, running, stopped, restarted, restored, and clock rollback | `flutter test test/daily_timer_controller_test.dart test/session_timer_widget_test.dart` | Today’s counter includes saved and running milliseconds; pause time is excluded; restart/restoration retain today’s seconds; local midnight resets the daily display; negative running elapsed clamps to zero | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Save failure and duplicate taps | Repository delays/fails writes | `flutter test test/daily_timer_controller_test.dart test/session_timer_widget_test.dart` | Pending actions disabled; failure preserves prior state and shows retry guidance; retry does not duplicate practice | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Week boundary | Start Sunday 23:50; stop Monday 00:10 | `flutter test test/daily_timer_controller_test.dart` | Lifetime time is 20m; today and current week are 10m, before and after stop | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Lifecycle and geometry | Running selected activity, stopped state, background/resume, text scale 2 | `flutter test test/session_timer_widget_test.dart test/home_practice_flow_test.dart` | 140/280 circles occupy their actual height with 8–12px gaps; timestamp catches up on resume; iOS reduced-transparency preference is reloaded through a mocked platform channel; enlarged text fits; selector and disabled other-activity action remain available | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Timer belongs to its activity page | Two activities with different daily/weekly totals; Guitar running | `flutter test test/home_practice_flow_test.dart` | During a swipe, Guitar’s timer moves with its page; Piano shows its own values and a disabled Start; returning restores Guitar’s accumulated today value | PASS — agent-run at owner request, 2026-11-16 |
| #61 — Live appearance | Actual panorama; regular/compact screen; accessibility settings | Compare stopped/running states with design PNGs; start, stop, restart, switch activity and use the pin | Glass/ring legible, no overlaps, text follows expansion, timer slides with its page, daily/weekly metrics update; check contrast and motion manually | NOT RUN |


Verification run at the owner’s request on 2026-11-16: full suite **79 passed**,
`flutter analyze --no-pub` reported **no issues**, and
`flutter build ios --simulator --debug --no-codesign` **passed**.
The running simulator was hot reloaded and activity selection / compact stopped
spacing inspected; the full manual visual/accessibility checklist remains NOT RUN.

## Active timer geo widget

Task: `#71` — Добавить компактный виджет таймера на экран Activities.

Branch: `task/71-compact-timer-widget`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #71 — Hidden on the tracked activity screen | Activities has saved activities; timer runs for the selected activity | `flutter test test/active_timer_geo_widget_test.dart` | No geo widget is rendered on the activity currently being tracked | NOT RUN |
| #71 — Hidden when the timer stops | Timer runs for Music while English is selected | `flutter test test/active_timer_geo_widget_test.dart`; stop the timer | The geo widget disappears | NOT RUN |
| #71 — Icon and side match the tracked activity | Two saved activities; timer runs for one while the other is selected | `flutter test test/active_timer_geo_widget_test.dart` | The tracked activity's icon appears in the native glass pin; its tip points left or right according to its position relative to the selected activity | NOT RUN |
| #71 — Tapping pin returns to tracked activity | Timer runs for Music while English is selected | `flutter test test/active_timer_geo_widget_test.dart` and the integration scenario in `test/app_test.dart` | Music becomes selected, the widget disappears, and the same timer remains running | NOT RUN |
| #71 — Widget remains above activity form | Timer runs for Music; English is selected; open the embedded activity form | `flutter test test/app_test.dart` and run the overlay scenario | The pin remains visible above the form; closing the form and tapping the pin selects Music without stopping the timer | NOT RUN |
| #71 — Placement and Liquid Glass appearance | iOS simulator; timer runs for one of two or more activities | Run `bash scripts/run-ios-simulator.sh`; switch to another activity and back using the pin | Pin sits near the screen edge around one-third height, points toward the tracked activity, shows “In progress”, and does not use PNG assets or obscure navigation | NOT RUN |
| #71 — Regression coverage | Current task branch | `flutter test --reporter expanded` | All automated tests pass | NOT RUN |
| #71 — Static analysis | Current task branch | `flutter analyze` | No issues found | NOT RUN |

## Activity editing and deletion

Task: `#79` — Исправить редактирование и удаление активностей.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #79 — Long press opens actions while timer is stopped | Two saved activities; timer is stopped | Run `flutter test test/app_test.dart`; long press a selector icon | Edit and Delete actions appear | PASS — full suite, 43 tests (2026-11-04) |
| #79 — Long press opens actions while timer is running | Two saved activities; start the timer | Run `flutter test test/home_practice_flow_test.dart`; long press a selector icon | Edit and Delete actions appear while the timer continues running | PASS — full suite, 43 tests (2026-11-04) |
| #79 — Edit updates the selected activity | Two saved activities; timer is stopped | Run the edit scenario in `test/app_test.dart`; change the selected activity name and save | The selected activity is updated in place and remains selected | PASS — full suite, 43 tests (2026-11-04) |
| #79 — Delete requires confirmation | Two saved activities; timer is stopped | Run the delete scenario in `test/app_test.dart`; cancel once, then confirm | Cancel preserves the list; confirmation deletes only the selected activity and updates selection | PASS — full suite, 43 tests (2026-11-04) |
| #79 — Regression coverage | Current task branch | `flutter test --reporter expanded` | All automated tests pass | PASS — 43 tests (2026-11-04) |

## First activity creation from Activities

Task: `#59` — Подключить создание первого занятия из экрана активностей.

Branch: `issue-59-embedded-activity-creation`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| #59 — Add opens an embedded form | Fresh app data; Welcome is visible | Select Get Started, then `+` | The form overlays empty Activities without opening a separate route | PASS |
| #59 — Form matches the white glass panel style | Activities background is visible; form overlay is open | Inspect the form over the island artwork | White translucent panel keeps the artwork subtly visible; compact search, filters, and icon tiles use the documented foreground and accents | PASS |
| #59 — Cancel preserves the empty state | Form is open; no saved activity | Select Cancel | The form closes and empty Activities remains; nothing is saved | PASS |
| #59 — Icon and name are saved | Form is open; icon `Instrument`, name `Гитара` | Search or filter the icon catalog, select Instrument, enter name, select Save | Populated Activities shows the monochrome icon and `Гитара`; repository stores the icon ID and name | PASS |
| #59 — Icon catalog scrolls | Form is open on a compact viewport with no search filter | Scroll inside the icon grid from first to last row | Every catalog icon can be reached and selected; the scrollbar shows the current position | PASS |
| #59 — Name is limited to 40 visible characters | Form is open | Enter 41 ASCII characters, then 41 composed `é` graphemes | Input is limited to 40 user-perceived characters and no layout error occurs | PASS |
| #59 — Saved activity restores after relaunch | Save icon `Instrument` and name `Гитара` | Fully restart the app | Activities opens directly with the same icon and name; Welcome does not appear | PASS |
| #59 — Automated regressions | Current task branch | `flutter test --reporter expanded` | All automated tests pass | PASS — 31 tests |
| #59 — Static analysis | Current task branch | `flutter analyze` | No issues found | PASS |
| #59 — iOS build and launch | Available iPhone simulator | `bash scripts/run-ios-simulator.sh` | Build succeeds and the app launches; overlay remains usable on compact portrait | PASS |

The approved checks passed for issue `#59` in `Testing`.

## Home tutorial and minimal timer

Task: `6hvg5P2gJ99g4q82` — Сделать главный экран с туториалом и минимальным таймером.

Tested branch: `task/home-tutorial-timer`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| First Home tutorial | Create `Гитара` on a fresh app install | Save the activity, read the Home tutorial, then select `Понятно` | Tutorial explains the next step and can be dismissed | Fresh-install walkthrough NOT RUN; widget test passes |
| Home opens practice | Home for `Гитара` | Select `Начать занятие` | Practice screen opens for `Гитара` | PASS — verified in iOS Simulator |
| Minimal timer (legacy Practice screen) | Practice screen is open | Select `Начать`, wait, then select `Поставить на паузу` | Historical pause behavior; superseded by the current `running`/`stopped` timer specification | Historical result — verified in iOS Simulator; does not verify the current specification |
| Automated regressions | Current task branch | `flutter test --reporter expanded` | All automated tests pass | PASS — 19 tests |
| Static analysis | Current task branch | `flutter analyze` | No issues | PASS — no issues found |

At implementation time, the timer was local to the practice screen. Cross-screen continuation is covered by the follow-up task below; persistence after app restart, session saving, and history remain separate work.

## Screen and cross-screen feature structure

Task: `6hvpQv9wwhjW966R` — Реорганизовать структуру экранов и общих функций.

Tested branch: `task/screen-feature-structure`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| Screens are separated from shared features | Current task branch | `flutter test --reporter expanded` | Existing onboarding, creation, Home, and practice widget tests pass with screens imported from their `lib/screens/<screen>/` folders | PASS — 19 tests |
| Area documentation matches the layout | Current task branch | Review root `README.md` and each screen/feature `README.md` | Tree and short descriptions match the code directories | NOT RUN |
| Static analysis | Current task branch | `flutter analyze` | No issues | NOT RUN |

The timer is owned by the app and is independent of screen lifetimes. Restoring it after app restart remains deferred.

## First user path in the iOS simulator

Task: `6hvfVgjrG3C6vg22` — Проверить первый пользовательский путь в симуляторе и передать на приёмку.

Tested branch: `task/home-tutorial-timer` while the follow-on Home work is in progress.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| First user path | Fresh simulator app data; activity name `Гитара` | Launch the app, select Start, enter `Гитара`, save | Home opens and displays `Гитара` | NOT RUN |
| Native restart keeps the activity | Complete the first-user path | Fully terminate the app in the simulator, then relaunch it | Home opens directly with `Гитара`; Welcome does not appear | NOT RUN |
| Automated regressions | Current task branch | `flutter test --reporter expanded` | All automated tests pass | NOT RUN |
| Static analysis | Current task branch | `flutter analyze` | No issues | NOT RUN |
| iOS build and launch | Available iPhone simulator | `bash scripts/run-ios-simulator.sh` | Build succeeds and the app launches | NOT RUN |

The user runs these commands and reports only `OK` or `NOT OK`. Record further evidence only if the user asks.

## Simple Home and repeat launch

Task: `6hvfVgg8jgFH7VHR` — Сделать простой главный экран и повторный вход.

Environment: macOS, Flutter 3.41.0 / Dart 3.11.0; iPhone 17 Pro simulator,
iOS 26.2, UDID `55982DFE-6FB7-420E-96BC-A0B3339456CD`.
Tested state: working tree based on `29c98bd`, containing the Home and startup
routing implementation committed with this report. Verification date:
2026-11-02 (Asia/Tbilisi).

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| First launch offers activity creation | Injected repository has no name | `flutter test test/app_test.dart`; first-launch test taps Start | Welcome opens and Start reaches the form | PASS |
| Loading chooses no screen prematurely | Repository read is held by a completer; then returns `Гитара` | Run the loading test in `test/app_test.dart` | Loading indicator, no Welcome flash, then Home; one read | PASS |
| Repeat launch restores the activity | Start empty, create `Гитара`, unmount App and mount a new App using the same repository | Run the restart test in `test/app_test.dart` | Home shows `Гитара` directly, with no onboarding back route | PASS |
| Missing or blank activity keeps onboarding available | Repository returns null or whitespace | Run first-launch and blank-name tests in `test/app_test.dart` | Welcome remains accessible | PASS |
| Load failure can be retried safely | Repository holds `Рисование`, fails initial read and first retry | Run load-failure test in `test/app_test.dart` | Error and retry action; no Welcome or data loss; successful retry shows Home | PASS |
| Retry can resolve to an empty store | First read fails, retry returns null | Run empty-retry test in `test/app_test.dart` | Welcome opens | PASS |
| Home displays long activity names accessibly | 320×568 viewport, 2× text scale, `Рисование и изучение пейзажей` | Run compact Home test in `test/app_test.dart` | Name is present and scrollable without layout exceptions | PASS |
| Creation still saves and reaches Home | Empty, whitespace, valid and failed-save input; delayed save | `flutter test test/create_activity_screen_test.dart` | Validation, trimmed persistence, duplicate-submit protection, retry, Home with no onboarding back route | PASS |
| Existing Welcome and storage behavior | In-memory platform storage and injected repositories | `flutter test --reporter expanded` | All regression tests pass | PASS — 16 tests |
| Static analysis | Current implementation | `flutter analyze` | No issues | PASS — no issues found |
| iOS build and launch | Booted simulator above | `flutter run -d 55982DFE-6FB7-420E-96BC-A0B3339456CD --no-resident` | Build succeeds, app starts and Flutter connects | PASS — exit code 0; Xcode build 5.8s; files synced in 102ms |
| Manual visual and persistence walkthrough on iOS | Running app; Computer Use permission required | Inspect Welcome, create an activity, inspect Home, terminate and relaunch | Home remains readable and activity survives native process restart | BLOCKED — Computer Use permissions are not granted |

The first test run exposed an unhandled asynchronous read failure during a
failed retry. The implementation now captures read failures immediately; the
final complete test run passed. Automated restart coverage recreates App with
an injected repository; repository tests use an in-memory preferences platform.
A native process restart with real iOS preferences and visual review remain
manual verification gaps. No timer, graphs, history, or settings were added.

## Welcome screen visual refresh

Task: `#54` — Match the approved 10K Hours Welcome design.

Tested branch: `task/welcome-screen-54`.

| Scenario / acceptance criterion | Preconditions and test data | Steps / command | Expected result | Actual result |
| --- | --- | --- | --- | --- |
| English Welcome copy, background, and balanced spacing | Fresh app state; Welcome is the initial route | `flutter test test/welcome_screen_test.dart` | The full-screen local island image is shown with `TENK`, “Time Becomes Mastery”, the English description, and “Get Started” as real Flutter text and control; both vertical gaps match and the copy sits lower above the anchored button | NOT RUN |
| Start continues onboarding | First-activity repository is empty | Run the Start navigation test in `test/welcome_screen_test.dart` | “Get Started” opens the existing first-activity screen | NOT RUN |
| Compact viewport remains usable | 320×568 logical-pixel test viewport | Run the compact Welcome test in `test/welcome_screen_test.dart` | No layout exception; the primary action remains available | NOT RUN |
| Regression coverage | Current task branch | `flutter test --reporter expanded` | All onboarding, persistence, Home, and Practice tests pass | NOT RUN |
| Static analysis | Current task branch | `flutter analyze` | No issues found | NOT RUN |
| iOS visual review | Available iPhone simulator | `bash scripts/run-ios-simulator.sh` | Full-bleed background, readable English copy, and glass button match the approved portrait composition | NOT RUN |
