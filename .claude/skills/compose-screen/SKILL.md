---
name: compose-screen
description: How to create or refactor a Jetpack Compose screen in this project using MVVM, UiState and Hilt. Use whenever the user asks to add a screen, build a new Compose UI, create a ViewModel for a screen, or refactor an existing screen, even if they don't mention architecture.
---

# Compose screen pattern

Follow this structure for every screen. Replace `Feature` with the screen name.

## Files (inside `feature/<name>/`)
1. `FeatureUiState.kt`: a sealed interface or data class describing everything the UI shows.
2. `FeatureViewModel.kt`: `@HiltViewModel`, exposes `val uiState: StateFlow<FeatureUiState>`.
3. `FeatureScreen.kt`: contains two composables (see below) plus a `@Preview`.
4. `FeatureViewModelTest.kt`: unit test for state transitions.

## Two-composable rule
- `FeatureRoute`: gets the ViewModel with `hiltViewModel()`, collects state with
  `collectAsStateWithLifecycle()`, and passes plain values and lambdas down.
- `FeatureScreen`: stateless. Takes `uiState` and event lambdas only. This is what
  previews and UI tests call.

## Template
```kotlin
@Composable
fun FeatureRoute(viewModel: FeatureViewModel = hiltViewModel()) {
    val uiState by viewModel.uiState.collectAsStateWithLifecycle()
    FeatureScreen(uiState = uiState, onRetry = viewModel::retry)
}

@Composable
fun FeatureScreen(uiState: FeatureUiState, onRetry: () -> Unit) {
    // render uiState; no ViewModel or Context references here
}
```

## Checklist before finishing
- No hardcoded strings or colors; use `stringResource` and the theme.
- Loading, error and empty states are all handled in `UiState`.
- Navigation is triggered via a callback passed from the app module, not inside the screen.
- `./gradlew testDebugUnitTest` passes.
