# Project Status & Roadmap

**Last Updated:** 2026-02-02
**Current State:** UI统一完成 - 使用孔雀蓝#0B4C8E作为主色调，集成国科大LOGO。随机背景图片登录页面。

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
- **Admin Management**: Admin-only users list, edit, and delete; role assignment (admin/teacher) and safe password updates.
- **Account Settings**: Dedicated account page with tabs for personal info, password change, and security settings (`/account`).

### 6. Course Management & Selection (Initial)
- **Routes**: `resources :courses` with member actions `select` and `drop`.
- **Controller**: `CoursesController` supports:
  - **Students**: Course selection/dropping with capacity and time-conflict checks.
  - **Teachers**: Management of own courses (roster, grading, open/close).
  - **Admins**: Full course management with bulk operations.
- **Views**: 
  - Student interface: `/courses` (select/drop courses from open courses only).
  - Teacher/Admin interface: `/courses/management` (course list, roster, grade entry, bulk actions).
- **Role-based access**: Students cannot see management interface; Teachers/Admins cannot select courses.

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

### 10. UI/UX 统一与品牌化 (NEW)
- **主色调**: 孔雀蓝 `#0B4C8E` 应用于整个系统
  - CSS变量管理 (`:root { --primary-color: #0B4C8E }`)
  - 所有按钮、链接、卡片头部都使用孔雀蓝
- **学校品牌**: 国科大LOGO集成到导航栏
  - Logo文件: `ucas-logo-white.png` (40px高度)
  - 品牌文本: "课程选课系统"
  - 右对齐导航菜单
- **高亮元素**:
  - 学分页面: 总学分卡片为孔雀蓝背景，白色文字
  - 时间表: 课程块为孔雀蓝背景，白色文字
  - 账户页面: 侧边栏活跃项和角色徽章为孔雀蓝
- **登录页面**: 集成随机背景图片选择（d-1.jpg到d-6.jpg）
- **视觉一致性**: 所有表单、卡片、导航元素统一使用孔雀蓝主题

## ✅ Completed Work (包括UI统一)
- All major features implemented as per sections 1-10 above.
- Role-based access control fully functional.
- Student academic features (timetable, credits) working correctly.
- UI/UX unified with peacock blue theme and UCAS branding.

## 🚧 Current Focus & Next Steps

### Immediate Tasks (Priority High)
1.  **Admin User Management Enhancements**
  - Bulk operations and filtering.
2.  **Testing & Quality**
  - Fix Minitest compatibility and run full test suite.
  - Add integration tests for course selection, conflict detection, and credit calculations.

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
