# Walkthrough - Implement Login UseCase

I have successfully implemented the login functionality, following the clean architecture pattern used in the project.

## Changes Made

### Domain Layer
- **[login_use_case.dart](file:///D:/Projects/flutter_projects/blogApp/lib/features/authentication/domain/usecases/login_use_case.dart)**: Created a new use case for logging in with email and password.

### BLoC Layer
- **[auth_bloc.dart](file:///D:/Projects/flutter_projects/blogApp/lib/features/authentication/presentation/bloc/auth_bloc.dart)**:
    - Added `LoginUseCase` as a dependency.
    - Implemented a handler for `LoginEvent`.
    - Added logging for login attempts, successes, and failures.

### Dependency Injection
- **[main.dart](file:///D:/Projects/flutter_projects/blogApp/lib/main.dart)**: Updated the `AuthBloc` provider to include the new `LoginUseCase`. Refactored the repository and data source instantiation for better readability.

### Presentation Layer
- **[login_page.dart](file:///D:/Projects/flutter_projects/blogApp/lib/features/authentication/presentation/pages/login_page.dart)**:
    - Wrapped the UI in a `BlocConsumer<AuthBloc, AuthState>`.
    - Implemented a `listener` to show success/failure SnackBars.
    - Updated the "Login" button to show a loading spinner when `state is AuthLoading`.

## Verification Results

> [!NOTE]
> The login flow is now fully operational:
> 1. User enters email and password.
> 2. Form validation ensures basic criteria are met.
> 3. Visual feedback (loading spinner) is shown during the API call.
> 4. Success/Failure SnackBars inform the user of the outcome.

render_diffs(file:///D:/Projects/flutter_projects/blogApp/lib/features/authentication/domain/usecases/login_use_case.dart)
render_diffs(file:///D:/Projects/flutter_projects/blogApp/lib/features/authentication/presentation/bloc/auth_bloc.dart)
render_diffs(file:///D:/Projects/flutter_projects/blogApp/lib/main.dart)
render_diffs(file:///D:/Projects/flutter_projects/blogApp/lib/features/authentication/presentation/pages/login_page.dart)
