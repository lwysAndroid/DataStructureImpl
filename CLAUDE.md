# FirstApp (Android)

Android/Kotlin repository (`FirstApp`, single `:app` module `com.example.firstapp`) combining custom data structure implementations, algorithm/interview problem exercises, and small Jetpack Compose + Coroutines experiments.

## Quick facts
- **Language/UI**: Kotlin (`2.4.21`), Jetpack Compose (Material 3)
- **Architecture**: Single-module learning/sandbox app (`:app`, `com.example.firstapp`); no Repository layer (`MainActivity` renders `MainView`, `MainActivityViewModel` uses `SavedStateHandle`, plus standalone data structures and algorithm drivers)
- **DI**: None (manual instantiation; no Hilt/Dagger)
- **Async**: Kotlin Coroutines + Flow (`lifecycleScope`, `rememberCoroutineScope`, `Flow`, `MutableSharedFlow`)
- **Build**: Gradle (`9.8.1`, Kotlin DSL), AGP (`9.4.1`), version catalog in `gradle/libs.versions.toml`
- **Min / Target / Compile SDK**: `32` / `37` / `37` (`compileOptions` Java 11)

## Commands
- Build debug APK: `./gradlew assembleDebug`
- Unit tests: `./gradlew testDebugUnitTest` (use `--rerun-tasks` to bypass up-to-date cache)
- Compile instrumented tests: `./gradlew compileDebugAndroidTestKotlin` (`./gradlew connectedDebugAndroidTest` needs an attached device/emulator)
- Lint: `./gradlew lintDebug`
- Format check: `ktlint "**/*.kt"` (standalone CLI; `.claude/hooks/ktlint-format.sh` auto-formats edited `.kt`/`.kts` files via a `PostToolUse` hook when `ktlint` is installed; no Gradle ktlint plugin is configured)

## Project structure
- `app/`: single `:app` Android application module (`com.example.firstapp`)
- `app/src/main/java/com/example/firstapp/`:
  - Root package: Compose + Coroutines sandbox (`MainActivity.kt`, `MainView.kt`, `MainActivityViewModel.kt`, `UserProfile.kt`, `PulseRateTestScreen.kt`, `HeightToggleExample.kt`, `InfiniteRelayoutLoopView.kt`)
  - `ui/theme/`: Material 3 theme (`Theme.kt` / `FirstAppTheme`, `Color.kt`, `Type.kt`, `Shape.kt`)
  - `dataStructures/`: custom implementations (`binaryTree`, `dynamicArray`, `fibonacci`, `hashTable`, `heap`, `heapAsArray`, `linkedList`, `queue`, `stack`, `strings`) and `fun main()` test drivers
  - `algoexpert/`, `codingInterview/`, `problems/`, `upskills/`: standalone algorithm/interview exercises (`Main.kt`, `Problems.kt` drivers) and Kotlin nullability examples
- `app/src/test/java/com/example/firstapp/`:
  - `dataStructures/heap/`, `dataStructures/heapAsArray/`: JUnit 4 unit tests
  - `algorithms/`, `codingpatterns/`: self-contained problem solutions with `@Test` methods
- `app/src/androidTest/java/com/example/firstapp/`: `ExampleInstrumentedTest.kt`

## Conventions
- Follow `kotlin.code.style=official`, `android.useAndroidX=true`, and `android.nonTransitiveRClass=true` (`gradle.properties`).
- Dependencies go in `gradle/libs.versions.toml`, not as hardcoded versions in `app/build.gradle.kts`.
- Never reference `Context` or `View` inside a `ViewModel` (`MainActivityViewModel` uses `SavedStateHandle`).
- Keep `@Preview` composables for new Compose UI when helpful (`MainView.kt` has `MainViewPreview`).
- Add JUnit `assert*` assertions for new unit tests (note: most existing `@Test` methods in `algorithms/` and `codingpatterns/`, and `MinHeapAsArrayTest.testInsertion()`, print via `println` without assertions).
- Preserve intentional demo anti-patterns/warnings (`InfiniteRelayoutLoopView.kt` and `upskills/NullablesExamples.kt`) unless asked to change them.

## Rules
- Do NOT edit generated code or local IDE/build directories (`.gradle/`, `build/`, `app/build/`, `.kotlin/`, `.idea/`).
- Do NOT touch `local.properties`, keystores (`*.jks`, `*.keystore`), or `google-services.json` (blocked by `.claude/hooks/protect-files.sh` and `.claude/settings.json`).
- Run `./gradlew testDebugUnitTest` before saying a task is done.
- Prefer small, focused changes; ask before adding a new dependency.

## Skills
- `compose-screen` (`.claude/skills/compose-screen/SKILL.md`): exists in `.claude/skills/`, though its template assumes Hilt, `feature/<name>/` modules, and `collectAsStateWithLifecycle()`, which are not configured in this single-module project—adapt to the `:app` setup rather than adding Hilt/feature modules unless requested.
- `commit` (`.claude/skills/commit/SKILL.md`): review, stage, and commit git changes following this repository's conventions (protected-file checks, `./gradlew testDebugUnitTest` when code or build config changes, and imperative subjects matching `git log`); invoked via `/commit` or short prompts like `"commit"`.

## Subagents
- `compose-reviewer`: read-only reviewer for Compose screens and ViewModels; run it after finishing a screen.
