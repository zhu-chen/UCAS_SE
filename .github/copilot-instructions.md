# Course Selection System - AI Instructions

> **IMPORTANT**: Before starting any task, read `PROJECT_STATUS.md` to understand the current project state, completed work, and environment configuration.

## Project Overview
This is a Ruby on Rails application for an Online Course Selection System.
- **Stack**: Ruby on Rails, PostgreSQL.
- **Users**: Students, Teachers, Administrators.

## Architecture & Patterns
- **MVC**: Follow standard Rails Model-View-Controller architecture.
- **Database**: Use PostgreSQL. Refer to the schema in `AGENT.md` for `courses`, `grades`, and `users` tables.
- **Authentication**: Implement secure registration, login, and logout.
- **Authorization**: 
  - **Students**: View/Select/Drop courses, View Timetable, Check Credits.
  - **Teachers**: Manage owned courses, Manage students in courses.
  - **Admins**: Manage all Users and Courses.

## Key Features & Business Logic
- **Course Selection**:
  - Validate time conflicts before allowing selection.
  - Enforce `limit_num` (capacity) for courses.
  - "Selected Courses" vs "Elective Courses" (searchable/filterable).
- **Credits**: Calculate and display "Public Elective", "Professional Degree", and "Total" credits.
- **Timetable**: Visual representation of the student's weekly schedule.

## Development Workflow
- **Migrations**: Create migrations matching the reference schema in `AGENT.md`.
- **Testing**: Ensure critical paths (Course Selection, Conflict Detection) are tested.
- **UI/UX**: Design a functional interface (no specific visual requirement, but must be usable).

## Reference Schema (from AGENT.md)
- **Users**: `name`, `email`, `num`, `major`, `department`, `password_digest`, `admin` (bool), `teacher` (bool).
- **Courses**: `name`, `course_code`, `course_type`, `credit`, `limit_num`, `student_num`, `course_time`, `course_week`, `teacher_id`, `open` (bool).
- **Grades**: Join table for `course_id` and `user_id` with `grade`.
