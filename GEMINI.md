# DataStructureImpl (`FirstApp`)

Android/Kotlin repository combining custom data structure implementations, algorithm/interview problem exercises, and small Jetpack Compose + Coroutines experiments in a single `:app` module (`com.example.firstapp`).

## Verified Commands

Run from the repository root (`./gradlew` requires write access to `GRADLE_USER_HOME` / `~/.gradle` and `sdk.dir` configured in `local.properties`):

- **Build debug APK:** `./gradlew assembleDebug`
- **Run local JVM unit tests:** `./gradlew testDebugUnitTest` (use `--rerun-tasks` to bypass up-to-date cache; runs 27 suites / 38 tests)
- **Compile instrumented tests:** `./gradlew compileDebugAndroidTestKotlin` (`connectedDebugAndroidTest` requires an attached device/emulator)
- **Run Android Lint:** `./gradlew lintDebug` (report at `app/build/reports/lint-results-debug.txt`; currently 0 errors, 9 warnings)

The `:app` module uses `com.android.application` (`app/build.gradle.kts`); no JVM `application` plugin or Gradle `run` task is configured. Standalone `fun main()` files in `app/src/main/java/...` (such as `algoexpert/Main.kt`, `problems/Problems.kt`, `codingInterview/TwoPointersArray.kt`, `dataStructures/fibonacci/Fibonacci.kt`, and `dataStructures/*/Test*.kt`) are run directly from Android Studio / IntelliJ IDEA.

## Architecture & Directory Layout

Root project name is `FirstApp` (`settings.gradle.kts`), with Gradle `9.8.1`, AGP `9.4.1`, Kotlin `2.4.21`, Java 11 source/target compatibility (`app/build.gradle.kts`), and SDK levels `minSdk = 32`, `targetSdk = 37`, `compileSdk = 37` (`gradle/libs.versions.toml`).

- `app/src/main/java/com/example/firstapp/`
  - Root package: Compose + Coroutines sandbox (`MainActivity.kt`, `MainView.kt`, `MainActivityViewModel.kt`, `UserProfile.kt`, `PulseRateTestScreen.kt`, `HeightToggleExample.kt`, `InfiniteRelayoutLoopView.kt`). `MainActivity` currently renders `MainView()` and invokes `testFlows()`.
  - `ui/theme/`: Material 3 theme (`Theme.kt` / `FirstAppTheme`, `Color.kt`, `Type.kt`, `Shape.kt`).
  - `dataStructures/`: Custom implementations (`binaryTree`, `dynamicArray`, `fibonacci`, `hashTable`, `heap`, `heapAsArray`, `linkedList`, `queue`, `stack`, `strings`). `MyHashTable` uses `linkedList.MyLinkedList`; `heap.MinHeap` uses `binaryTree.BinaryTreeNode`, and `MinHeapTest` uses `binaryTree` traversal helpers (`inOrder`, `inOrderOption`).
  - `algoexpert/`, `codingInterview/`, `problems/`, `upskills/`: Standalone algorithm/interview solutions and Kotlin nullability notes (`NullablesExamples.kt`). Driver files `algoexpert/Main.kt` and `problems/Problems.kt` toggle individual exercises by commenting/uncommenting calls.
- `app/src/test/java/com/example/firstapp/`
  - `Utils.kt`: `printHyphensSeparation()` console helper.
  - `dataStructures/heap/MinHeapTest.kt` & `dataStructures/heapAsArray/MinHeapAsArrayTest.kt`: JUnit 4 tests for `src/main` heap implementations.
  - `algorithms/` & `codingpatterns/`: Self-contained problem classes where the solution and `@Test` method live together in `src/test` (some subpackages include `.png` reference diagrams alongside `.kt` files).
- `app/src/androidTest/java/com/example/firstapp/`: Default `ExampleInstrumentedTest.kt`.

## Code Conventions & Patterns

- **Style:** `kotlin.code.style=official`, `android.useAndroidX=true`, `android.nonTransitiveRClass=true` (`gradle.properties`). No ktlint/detekt/spotless plugins are configured; local Android Studio inspection rules for Compose/Glance previews live in `.idea/inspectionProfiles/Project_Default.xml` (gitignored via `.gitignore`, so changes there are not tracked).
- **Named arguments & logging:** The codebase consistently uses named parameters at call sites and `println` output for interactive verification in `main()` drivers and `@Test` exercises.
- **Two test locations:** Only `MinHeap` and `MinHeapAsArray` have JUnit 4 tests in `src/test`. Other `dataStructures/` implementations use `fun main()` test drivers inside `src/main`.

## Gotchas

- **Test assertions are sparse:** Most `@Test` methods in `algorithms/` and `codingpatterns/`—as well as `MinHeapAsArrayTest.testInsertion()` (unlike the other tests in `MinHeapAsArrayTest`)—print results via `println` without JUnit `assert*` calls. A passing `testDebugUnitTest` run confirms those tests execute without crashing, not that outputs are asserted.
- **Duplicate `BinaryTreeNode` classes:** `com.example.firstapp.dataStructures.binaryTree.BinaryTreeNode` (in `src/main`, includes `parent`) and `com.example.firstapp.codingpatterns.trees.BinaryTreeNode` (in `src/test`, no `parent`) are distinct types.
- **Intentional anti-patterns / warnings:** `InfiniteRelayoutLoopView.kt` intentionally demonstrates an infinite Compose relayout loop (pixel-to-dp mismatch + state mutation in `onSizeChanged`). `upskills/NullablesExamples.kt` has an intentional compiler warning (`Condition is always 'false'`).
- **Generated & local files (do not edit/commit):** `.gradle/`, `build/`, `app/build/`, `.kotlin/`, `.idea/` (gitignored local IDE files including `.idea/inspectionProfiles/Project_Default.xml`), and `local.properties` (contains local `sdk.dir`).
