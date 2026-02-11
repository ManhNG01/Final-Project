# Student Assignment Manager Pro -- Flutter Project Structure & Implementation Guide

## 1. Overview

This document describes a scalable Flutter project structure for
building **Student Assignment Manager Pro** using Clean Architecture
principles.

Goals: - Maintainable & testable codebase - Easy to extend with advanced
features (auto scheduling, statistics, pomodoro, sync) - SQLite-based
offline-first architecture

------------------------------------------------------------------------

## 2. High Level Architecture

    lib/
     ├── main.dart
     ├── app.dart
     ├── core/
     ├── data/
     ├── domain/
     ├── presentation/
     ├── services/
     └── utils/

Architecture layers:

-   **Presentation** -- UI & state management
-   **Domain** -- Business logic & use cases
-   **Data** -- Database & repository implementations
-   **Core** -- Shared infrastructure
-   **Services** -- Advanced system features
-   **Utils** -- Helpers & extensions

------------------------------------------------------------------------

## 3. Detailed Folder Structure

### 3.1 Core Layer

    core/
     ├── constants/
     │    ├── app_colors.dart
     │    ├── app_strings.dart
     │    ├── app_themes.dart
     │    └── enums.dart
     │
     ├── error/
     │    ├── exceptions.dart
     │    └── failures.dart
     │
     ├── database/
     │    ├── db_helper.dart
     │    ├── migrations.dart
     │    └── tables.dart
     │
     ├── notifications/
     │    ├── notification_service.dart
     │    └── reminder_scheduler.dart
     │
     ├── routing/
     │    └── app_router.dart
     │
     └── di/
          └── service_locator.dart

Purpose: - App-wide constants - SQLite initialization - Notification
system - Dependency injection - Routing

------------------------------------------------------------------------

### 3.2 Data Layer

    data/
     ├── models/
     │    ├── task_model.dart
     │    ├── subject_model.dart
     │    ├── subtask_model.dart
     │    ├── attachment_model.dart
     │    └── study_session_model.dart
     │
     ├── datasources/
     │    └── local/
     │         ├── task_local_ds.dart
     │         ├── subject_local_ds.dart
     │         ├── study_local_ds.dart
     │         └── reminder_local_ds.dart
     │
     └── repositories/
          ├── task_repository_impl.dart
          ├── subject_repository_impl.dart
          └── study_repository_impl.dart

Purpose: - Convert SQLite data to models - Handle database queries -
Implement repository interfaces

------------------------------------------------------------------------

### 3.3 Domain Layer

    domain/
     ├── entities/
     │    ├── task.dart
     │    ├── subject.dart
     │    ├── subtask.dart
     │    ├── attachment.dart
     │    └── study_session.dart
     │
     ├── repositories/
     │    ├── task_repository.dart
     │    ├── subject_repository.dart
     │    └── study_repository.dart
     │
     └── usecases/
          ├── task/
          │    ├── create_task.dart
          │    ├── update_task.dart
          │    ├── delete_task.dart
          │    ├── get_tasks.dart
          │    ├── auto_schedule_tasks.dart
          │    └── detect_overdue_tasks.dart
          │
          ├── statistics/
          │    ├── get_dashboard_stats.dart
          │    └── get_study_time_by_subject.dart
          │
          └── pomodoro/
               ├── start_pomodoro.dart
               └── log_study_session.dart

Purpose: - Pure business logic - Framework independent - Easily testable

------------------------------------------------------------------------

### 3.4 Presentation Layer

    presentation/
     ├── common_widgets/
     ├── screens/
     │    ├── home/
     │    ├── tasks/
     │    ├── calendar/
     │    ├── kanban/
     │    ├── statistics/
     │    ├── subjects/
     │    ├── pomodoro/
     │    └── settings/
     │
     └── navigation/
          └── bottom_nav.dart

State management recommendation: - Riverpod or Bloc (Riverpod preferred)

------------------------------------------------------------------------

### 3.5 Services Layer

    services/
     ├── auto_scheduler/
     │    ├── scheduler_engine.dart
     │    └── scheduling_rules.dart
     │
     ├── export_import/
     │    ├── json_exporter.dart
     │    ├── csv_exporter.dart
     │    └── importer.dart
     │
     ├── backup/
     │    └── local_backup_service.dart
     │
     └── location/
          └── location_reminder_service.dart

Purpose: - Smart scheduling - Backup & restore - Location-based
reminders

------------------------------------------------------------------------

### 3.6 Utils

    utils/
     ├── datetime_utils.dart
     ├── validation_utils.dart
     ├── task_utils.dart
     └── extensions.dart

------------------------------------------------------------------------

## 4. Database Tables

  Table            Description
  ---------------- ---------------------------
  tasks            Main assignment/task data
  subjects         Subjects/courses
  subtasks         Checklist items
  attachments      Files & links
  study_sessions   Pomodoro logs
  reminders        Notification rules
  schedule_slots   Auto scheduling blocks

------------------------------------------------------------------------

## 5. Recommended Packages

``` yaml
flutter_riverpod
sqflite
path_provider
intl
flutter_local_notifications
table_calendar
fl_chart
uuid
shared_preferences
file_picker
permission_handler
geolocator
```

------------------------------------------------------------------------

## 6. Implementation Roadmap

### Phase 1 -- Core

-   SQLite database
-   CRUD tasks & subjects
-   Filtering & sorting
-   Deadline & overdue detection

### Phase 2 -- UX

-   Calendar view
-   Kanban board
-   Local notifications

### Phase 3 -- Advanced

-   Pomodoro timer
-   Statistics dashboard
-   Auto scheduling
-   Export / import

### Phase 4 -- Optional

-   Location reminders
-   Firebase sync

------------------------------------------------------------------------

## 7. Notes

This structure is suitable for:

-   University coursework
-   Capstone projects
-   Production-ready Flutter apps

You may extend it with AI-based task suggestions, cloud sync, or
collaboration modules.

------------------------------------------------------------------------

End of document.
