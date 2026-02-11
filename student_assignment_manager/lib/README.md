lib — Project file structure (with brief comments)

Dưới đây là danh sách các tệp và thư mục trong `lib/` cùng chú giải ngắn về mục đích của từng tệp.

```
lib/
│
├── app.dart                      # Root widget; cấu hình `MaterialApp`, theme và routes
├── main.dart                     # Entry point: `runApp()`
├── core/                         # Infrastructure layer (constants, DI, routing, DB, errors)
│   ├── constants/
│   │   ├── app_colors.dart       # Định nghĩa màu dùng toàn app
│   │   ├── app_strings.dart      # Các chuỗi tĩnh / labels / messages
│   │   ├── app_themes.dart       # ThemeData cho light/dark
│   │   └── enums.dart            # Enum chung (Priority, Status, v.v.)
│   ├── error/
│   │   ├── exeptions.dart        # Custom exceptions (DB, validation, ...)
│   │   └── failures.dart         # Failure classes cho error handling dạng functional
│   ├── database/
│   │   ├── db_helper.dart        # Singleton DB instance, open/close
│   │   ├── migrations.dart       # Migration scripts/logic
│   │   └── tables.dart           # Table schemas / constants
│   ├── notification/
│   │   ├── notification_service.dart  # Cấu hình và gửi local notifications
│   │   └── reminder_scheduler.dart    # Lập lịch reminders
│   ├── routing/
│   │   └── app_router.dart       # Centralized navigation / route definitions
│   └── di/
│       └── service_locator.dart  # Register dependencies (get_it)
├── data/                         # Data layer (models, datasources, repo implementations)
│   ├── models/
│   │   ├── attachment_model.dart     # Model cho attachments (to/from map/json)
│   │   ├── study_session_model.dart  # Model cho pomodoro/study logs
│   │   ├── subject_model.dart        # Model cho subject/course
│   │   ├── subtask_model.dart        # Model cho subtask/checklist
│   │   └── task_model.dart           # Model cho task (DB mapping)
│   ├── datasources/
│   │   └── local/
│   │       ├── reminder_local_ds.dart  # CRUD reminders trong SQLite
│   │       ├── study_local_ds.dart     # CRUD study sessions
│   │       ├── subject_local_ds.dart   # CRUD subjects
│   │       └── task_local_ds.dart      # CRUD tasks & subtasks
│   └── repositories/
│       ├── study_repository_impl.dart   # Implement domain repository -> data source
│       ├── subject_repository_impl.dart
│       └── task_repository_impl.dart
├── domain/                       # Business logic layer (entities, repos interfaces, usecases)
│   ├── entities/
│   │   ├── attachment.dart        # Pure entity: Attachment
│   │   ├── study_session.dart     # Pure entity: StudySession
│   │   ├── subject.dart           # Pure entity: Subject
│   │   ├── subtask.dart           # Pure entity: Subtask
│   │   └── task.dart              # Pure entity: Task
│   ├── repositories/
│   │   ├── study_repository.dart  # Abstract repository interface
│   │   ├── subject_repository.dart
│   │   └── task_repository.dart
│   └── usecases/
│       ├── pomodoro/
│       │   ├── log_study_session.dart  # Use case: lưu study session
│       │   └── start_pomodoro.dart     # Use case: bắt đầu pomodoro
│       ├── statistics/
│       │   ├── get_dashboard_stats.dart
│       │   └── get_study_time_by_subject.dart
│       └── task/
│           ├── auto_schedule_tasks.dart
│           ├── create_task.dart
│           ├── delete_task.dart
│           ├── detect_overdue_tasks.dart
│           ├── get_tasks.dart
│           └── update_task.dart
├── presentation/                # UI layer (widgets, screens, navigation)
│   ├── common_widgets/
│   │   ├── custom_button.dart       # Reusable button widget
│   │   ├── custom_text_field.dart   # Reusable input field
│   │   ├── empty_state.dart         # Empty state UI
│   │   ├── loading_indicator.dart   # Loading spinner
│   │   ├── priority_badge.dart      # Visual priority indicator
│   │   ├── subject_chip.dart        # Chip for subject labels
│   │   └── task_card.dart           # Compact task card used in lists
│   ├── navigation/
│   │   └── bottom_nav.dart          # Bottom navigation bar widget
│   └── screens/
│       ├── calendar/
│       │   ├── calendar_screen.dart     # Calendar view screen
│       │   ├── calendar_state.dart      # State class for calendar
│       │   └── calendar_viewmodel.dart  # ViewModel/logic
│       ├── home/
│       │   ├── home_container.dart      # Container with bottom nav + pages
│       │   ├── home_screen.dart         # Dashboard UI
│       │   ├── home_state.dart          # Home state
│       │   └── home_viewmodel.dart      # Home logic
│       ├── kanban/
│       │   ├── kanban_board_screen.dart # Kanban board UI
│       │   ├── kanban_state.dart
│       │   └── kanban_viewmodel.dart
│       ├── pomodoro/
│       │   ├── pomodoro_screen.dart
│       │   ├── pomodoro_state.dart
│       │   └── pomodoro_viewmodel.dart
│       ├── settings/
│       │   ├── settings_screen.dart
│       │   ├── settings_viewmodel.dart
│       │   └── settings_state.dart
│       ├── splash/
│       │   ├── onboarding_indicator.dart # Dots indicator for onboarding
│       │   ├── welcome.dart
│       │   ├── welcome2.dart
│       │   └── welcome3.dart
│       ├── statistics/
│       │   ├── statistics_screen.dart
│       │   ├── statistics_viewmodel.dart
│       │   └── statistics_state.dart
│       ├── subjects/
│       │   ├── subject_form_screen.dart
│       │   ├── subject_list_screen.dart
│       │   ├── subjects_viewmodel.dart
│       │   └── subjects_state.dart
│       └── tasks/
│           ├── task_detail_screen.dart
│           ├── task_form_screen.dart
│           ├── task_list_screen.dart
│           ├── tasks_viewmodel.dart
│           └── tasks_state.dart
├── services/                    # Background services & utilities
│   ├── auto_scheduler/
│   │   ├── scheduler_engine.dart   # Auto-scheduling algorithm
│   │   └── scheduling_rules.dart   # Scheduling constraints/rules
│   ├── export_import/
│   │   ├── csv_exporter.dart       # Export CSV
│   │   ├── importer.dart           # Import JSON/CSV
│   │   └── json_exporter.dart      # Export JSON
│   ├── backup/
│   │   └── local_backup_service.dart # Backup / restore DB
│   └── location/
│       └── location_reminder_service.dart # Location-based reminders
└── utils/
    ├── datetime_utils.dart        # Date/time helpers
    ├── extensions.dart            # Dart extension methods
    ├── task_utils.dart            # Task-related helpers
    └── validation_utils.dart      # Input validation helpers

```

