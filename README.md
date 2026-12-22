# DataStructureImpl (`FirstApp`)

An Android & Kotlin learning repository containing custom data structure implementations, algorithm and coding-pattern exercises, and Jetpack Compose + Coroutines experiments.

## Overview

This single-module Gradle project (`:app`, package `com.example.firstapp`) serves three purposes:

1. **Data Structures (`src/main/.../dataStructures/`):** From-scratch Kotlin implementations of linked lists, stacks, queues, hash tables, dynamic arrays, binary trees/traversals, pointer-based min-heaps, and array-backed min-heaps.
2. **Algorithms & Coding Patterns (`src/main` & `src/test`):** Practice solutions for sorting, searching, recursion, dynamic programming, graph traversals (BFS, DFS, Dijkstra), two pointers, hash maps/sets, linked lists, trees, and interview problems.
3. **Jetpack Compose & Coroutines Sandbox (`src/main/java/com/example/firstapp/`):** Small UI and concurrency examples using Compose Material 3, `SavedStateHandle`/`@Parcelize`, `Animatable`, `LaunchedEffect`/`DisposableEffect`, and Kotlin Coroutines/Flows.

## Requirements & Toolchain

- **JDK:** 21 (verified with OpenJDK / JBR 21.0.11; `compileOptions` targets Java 11)
- **Gradle Wrapper:** `9.8.1`
- **Android Gradle Plugin (AGP):** `9.4.1`
- **Kotlin:** `2.4.21` (with Kotlin Compose & `kotlin-parcelize` plugins)
- **Android SDK:** `minSdk = 32`, `targetSdk = 37`, `compileSdk = 37`
- **Local setup:** Ensure `local.properties` in the project root defines `sdk.dir=/path/to/Android/sdk` (typically generated automatically by Android Studio).

## Project Layout

```text
app/src/
├── main/
│   ├── AndroidManifest.xml
│   ├── java/com/example/firstapp/
│   │   ├── MainActivity.kt, MainView.kt, ...   # Compose & Coroutines sandbox
│   │   ├── ui/theme/                           # Material 3 theme
│   │   ├── dataStructures/                     # Custom data structures + fun main() drivers
│   │   ├── algoexpert/                         # Algorithm practice + Main.kt driver
│   │   ├── codingInterview/                    # TwoPointersArray.kt
│   │   ├── problems/                           # String/array problems + Problems.kt driver
│   │   └── upskills/                           # Kotlin nullability examples
│   └── res/                                    # Android resources
├── test/java/com/example/firstapp/
│   ├── dataStructures/                         # JUnit 4 tests for MinHeap & MinHeapAsArray
│   ├── algorithms/                             # Sorting, search, recursion, DP, BFS/DFS/Dijkstra
│   └── codingpatterns/                         # DP, graphs, hashmaps/sets, linked lists, trees, two pointers
└── androidTest/java/com/example/firstapp/
    └── ExampleInstrumentedTest.kt              # Default Android instrumentation test
```

## Build, Run, Test & Lint

Run commands from the repository root using the Gradle wrapper:

- **Build debug APK:**
  ```sh
  ./gradlew assembleDebug
  ```
- **Run local JVM unit tests (27 suites, 38 tests):**
  ```sh
  ./gradlew testDebugUnitTest
  ```
  To force re-execution of all unit tests:
  ```sh
  ./gradlew testDebugUnitTest --rerun-tasks
  ```
  *(Note: Unlike `ExampleUnitTest`, `MinHeapTest`, and `MinHeapAsArrayTest`, the `@Test` methods in `algorithms/` and `codingpatterns/` print output via `println` without JUnit `assert*` calls.)*
- **Compile instrumented tests:**
  ```sh
  ./gradlew compileDebugAndroidTestKotlin
  ```
  *(To execute instrumented tests on a connected device/emulator, run `./gradlew connectedDebugAndroidTest`.)*
- **Run Android Lint:**
  ```sh
  ./gradlew lintDebug
  ```
  Reports are generated under `app/build/reports/lint-results-debug.*`.
- **Run the Android app or standalone `main()` files:**
  - Install and launch the `:app` configuration on an Android device/emulator from Android Studio.
  - Files with standalone `fun main()` entry points under `app/src/main/java/...` (e.g., `algoexpert/Main.kt`, `problems/Problems.kt`, `dataStructures/*/Test*.kt`) can be executed directly from Android Studio / IntelliJ IDEA.

## Claude Code Configuration

Repository-level instructions, hooks, permissions, and skills for Claude Code live in `CLAUDE.md` and `.claude/`:

- **`CLAUDE.md`**: Project overview, SDK/toolchain facts, build/test commands, module layout, conventions, and protected-file rules.
- **`.claude/settings.json`**: Pre-approved Gradle/Git commands (`assembleDebug`, `testDebugUnitTest`, `lintDebug`, `git status`, `git diff`), read restrictions on sensitive files (`local.properties`, `google-services.json`, `*.jks`, `*.keystore`), and `PreToolUse` / `PostToolUse` hook wiring.
- **`.claude/hooks/`** *(requires `jq`)*:
  - `protect-files.sh` (`PreToolUse` on `Edit|Write`): blocks edits to `local.properties`, `google-services.json`, `*.jks`, `*.keystore`, `build/`, and `.idea/`.
  - `ktlint-format.sh` (`PostToolUse` on `Edit|Write`): runs `ktlint -F` on edited `.kt`/`.kts` files when `ktlint` is installed on `PATH`.
- **`.claude/skills/compose-screen/SKILL.md`**: Compose screen pattern reference (written as a generic MVVM/Hilt/`feature/<name>/` template; adapt to this single-module `:app` setup unless Hilt or feature modules are added).
- **`.claude/skills/commit/SKILL.md`**: Git commit workflow (`/commit` or `"commit"`) that checks for protected/generated files, runs `./gradlew testDebugUnitTest` when code or build config changes, and writes imperative commit messages matching `git log`.
- **`.claude/agents/compose-reviewer.md`**: Read-only subagent (`Read`, `Grep`, `Glob`, `Bash`) that reviews Jetpack Compose screens, ViewModels, and `UiState` classes against `compose-screen` and `CLAUDE.md` (checks Route/Screen split, `collectAsStateWithLifecycle()`, state coverage, theme/string resources, ViewModel hygiene, navigation callbacks, `@Preview`, and tests; run proactively after finishing a screen or on request). Note that, like `compose-screen`, its checklist assumes Hilt, `collectAsStateWithLifecycle()`, and injected dispatchers, which are not configured in this `:app` module.

## Antigravity Configuration

Repository-level rules, skills discovery, and lifecycle hooks for Antigravity live in `AGENTS.md`, `GEMINI.md`, and `.agents/`:

- **`AGENTS.md`**: Includes `CLAUDE.md` (`@[CLAUDE.md](./CLAUDE.md)`) so Antigravity shares the same project overview, commands, conventions, and rules alongside `GEMINI.md`.
- **`.agents/skills.json`**: Registers `.claude/skills` so shared skills (such as `compose-screen` and `commit`) are discovered automatically.
- **`.agents/hooks.json`**: Configures `PreToolUse` and `PostToolUse` lifecycle hooks for Antigravity CLI (`agy`) file tools (`read_file`, `edit_file`, `write_file`).
- **`.agents/hooks/`** *(requires `jq`)*:
  - `protect-files.sh` (`PreToolUse` on `read_file|edit_file|write_file`): denies reads/writes to `local.properties`, `google-services.json`, `*.jks`, and `*.keystore`, and blocks edits/writes to `.gradle/`, `build/`, `.kotlin/`, and `.idea/`.
  - `ktlint-format.sh` (`PostToolUse` on `edit_file|write_file`): runs `ktlint -F` on edited `.kt`/`.kts` files when `ktlint` is installed on `PATH`.
- **`.claude/agents/compose-reviewer.md`**: Listed via `AGENTS.md` (which includes `CLAUDE.md`'s `## Subagents` section), but not auto-registered under `.agents/` (`.agents/skills.json` only registers `.claude/skills`). Its definition uses Claude Code tool names (`Read`, `Grep`, `Glob`, `Bash`).
