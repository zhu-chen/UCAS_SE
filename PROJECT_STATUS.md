# Project Status & Roadmap

**Last Updated:** 2025-12-24
**Current State:** Core student features complete (selection, timetable, credits); ready for teacher/admin interfaces

## ✅ Completed Work

### 1. Infrastructure & Configuration
- **Stack**: Ruby 3.4.8, Rails 8.1.1, PostgreSQL.
- **Database Configuration** (`config/database.yml`):
  - **User**: `coding`
  - **Password**: `coding`
  - **Development DB**: `course_selection_system_development`
  - **Test DB**: `course_selection_system_test`
  - *Note*: The `coding` role was manually created with `CREATEDB` permissions.
- **Bootstrap 5** integrated via CDN in `application.html.erb`.

### 2. Database & Models
- **Schema**: Created tables for `users`, `courses`, and `grades` (see `db/schema.rb`).
- **Models**:
    - `User`: Added `has_secure_password`, email validations, role checks (`student?`, `teacher?`, `admin?`), plus associations to selected and taught courses. Added `calculate_credits` method to compute public elective, professional degree, and total credits.
    - `Course`: Added associations, validations (code uniqueness, capacity, required fields), capacity helpers (`full?`, `can_accept?`), and basic time-conflict detection.
    - `Grade`: Join table with uniqueness validation per user/course; callbacks now keep `student_num` in sync on enroll/drop.

### 3. Authentication (Session Management)
- **Controller**: `SessionsController` handles login (`create`) and logout (`destroy`).
- **Helper**: `SessionsHelper` implements `log_in`, `current_user`, `logged_in?`, `log_out`.
- **Views**: Login form at `/login`.
- **Routes**: Custom routes for `/login`, `/logout`.

### 4. Authorization Filters
- Added `logged_in_user`, `correct_user`, and `admin_user` helpers in `ApplicationController`; wired into `UsersController` actions.

### 5. User Management
- **Registration**: `UsersController#new` and `#create` for signing up.
- **Profile**: `UsersController#show` to display user details.
- **Views**: Signup form and basic profile page; profile now lists the current user's selected courses.

### 6. Course Management & Selection (Initial)
- **Routes**: `resources :courses` with member actions `select` and `drop`.
- **Controller**: `CoursesController` supports index filtering, CRUD (teacher/admin), student select/drop with capacity and time-conflict checks.
- **Views**: Course index with selected/available tables, search/filter; course show; shared form partial; new/edit pages; nav link added.

### 7. Student Academic Features
- **Timetable** (`/timetable`):
  - `TimetablesController` parses course time slots and builds weekly grid.
  - View displays 12 periods × 7 days with course details (name, room, teacher).
  - Student-only access with navigation link.
- **Credits** (`/credits`):
  - `CreditsController` uses `User#calculate_credits` to sum credits by type.
  - View shows three summary cards (public elective, professional degree, total) and detailed course breakdown grouped by type.
  - Student-only access with navigation link.
- **Navigation**: Added "Timetable" and "Credits" links for students; user profile includes quick action buttons.

### 8. Seed Data
- Created comprehensive seed file (`db/seeds.rb`) with:
  - 1 admin, 3 teachers, 5 students (all password: `password`).
  - 10 sample courses across different types and time slots.
  - Initial enrollments for testing conflict detection and credit calculations.

### 9. Testing
- Created integration test `test/integration/users_login_test.rb`.
- Added `is_logged_in?` helper in `test/test_helper.rb`.
- **Known Issue**: `rails test` still blocked by Minitest 6/rails compatibility; planned fix is `bundle update minitest` (not yet run). Tests not re-run after latest feature work per instruction.

## 🚧 Current Focus & Next Steps

### Immediate Tasks (Priority High)
1.  **Teacher Management Interface**
    - View enrolled students for each course taught.
    - Roster page with student details and optional grade entry.
2.  **Admin User Management**
    - CRUD interface for managing all users (students/teachers).
    - Bulk operations and role assignment.
3.  **Admin Course Management**
    - Enhanced course management with batch actions.
    - Course opening/closing controls.

### Upcoming Features (Roadmap)
1.  **Testing & Quality**
    - Fix Minitest compatibility and run full test suite.
    - Add integration tests for course selection, conflict detection, and credit calculations.
2.  **UI/UX Enhancements**
    - Improve course time format validation and user guidance.
    - Add visual indicators for course capacity and time conflicts.
    - Responsive design improvements for mobile devices.
3.  **Advanced Features**
    - Export timetable as PDF/image.
    - Email notifications for course updates.
    - Course prerequisites and recommendations.

## 📝 Notes for Agents
- **Database**: Always ensure PostgreSQL service is running.
- **Testing**: Run `rails test` frequently. If `minitest` errors persist, check Gemfile versions.
- **Styling**: Use Bootstrap classes for UI components.
