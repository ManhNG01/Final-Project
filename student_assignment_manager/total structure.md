# Student Assignment Manager Pro - Complete File Structure

## 📁 Cấu trúc dự án đầy đủ

```
lib/
│
├── main.dart                          # Entry point của ứng dụng, khởi tạo app và services
├── app.dart                           # Root widget, cấu hình MaterialApp, theme, routing
│
├── core/                              # Lớp hạ tầng cốt lõi
│   │
│   ├── constants/                     # Các hằng số toàn ứng dụng
│   │   ├── app_colors.dart           # Định nghĩa màu sắc (primary, secondary, accent, error...)
│   │   ├── app_strings.dart          # Tất cả strings, labels, messages của app
│   │   ├── app_themes.dart           # Light theme và Dark theme configuration
│   │   └── enums.dart                # Enum types: TaskStatus, Priority, SubjectCategory...
│   │
│   ├── error/                        # Xử lý lỗi
│   │   ├── exceptions.dart           # Custom exceptions (DatabaseException, ValidationException...)
│   │   └── failures.dart             # Failure classes cho functional error handling
│   │
│   ├── database/                     # Quản lý SQLite database
│   │   ├── db_helper.dart           # Singleton database instance, open/close connection
│   │   ├── migrations.dart          # Database migrations khi nâng cấp version
│   │   └── tables.dart              # Schema của tất cả tables (CREATE TABLE statements)
│   │
│   ├── notifications/                # Hệ thống thông báo
│   │   ├── notification_service.dart # Khởi tạo và quản lý local notifications
│   │   └── reminder_scheduler.dart   # Lên lịch reminder cho tasks theo deadline
│   │
│   ├── routing/                      # Điều hướng
│   │   └── app_router.dart          # Cấu hình routing/navigation toàn app
│   │
│   └── di/                           # Dependency Injection
│       └── service_locator.dart      # Setup DI với get_it, đăng ký repositories, use cases
│
├── data/                             # Lớp dữ liệu
│   │
│   ├── models/                       # Data models với JSON/Map conversion
│   │   ├── task_model.dart          # Model cho Task (fromJson, toJson, fromMap, toMap)
│   │   ├── subject_model.dart       # Model cho Subject/Course
│   │   ├── subtask_model.dart       # Model cho Subtask/Checklist items
│   │   ├── attachment_model.dart    # Model cho File attachments
│   │   └── study_session_model.dart # Model cho Pomodoro study sessions
│   │
│   ├── datasources/                  # Data sources
│   │   └── local/                   # Local data sources (SQLite)
│   │       ├── task_local_ds.dart   # CRUD operations cho tasks trong DB
│   │       ├── subject_local_ds.dart # CRUD operations cho subjects trong DB
│   │       ├── study_local_ds.dart  # CRUD operations cho study sessions
│   │       └── reminder_local_ds.dart # CRUD operations cho reminders
│   │
│   └── repositories/                 # Repository implementations
│       ├── task_repository_impl.dart # Implement TaskRepository, convert models to entities
│       ├── subject_repository_impl.dart # Implement SubjectRepository
│       └── study_repository_impl.dart # Implement StudyRepository
│
├── domain/                           # Lớp logic nghiệp vụ thuần túy
│   │
│   ├── entities/                     # Business entities (pure Dart, không phụ thuộc framework)
│   │   ├── task.dart                # Entity Task: id, title, description, deadline, priority...
│   │   ├── subject.dart             # Entity Subject: id, name, color, icon, creditHours...
│   │   ├── subtask.dart             # Entity Subtask: id, taskId, title, isCompleted
│   │   ├── attachment.dart          # Entity Attachment: id, taskId, filePath, fileType, url
│   │   └── study_session.dart       # Entity StudySession: id, subjectId, duration, date
│   │
│   ├── repositories/                 # Repository interfaces (abstract)
│   │   ├── task_repository.dart     # Interface định nghĩa contract cho task operations
│   │   ├── subject_repository.dart  # Interface cho subject operations
│   │   └── study_repository.dart    # Interface cho study session operations
│   │
│   └── usecases/                    # Use cases (business logic)
│       │
│       ├── task/                    # Task-related use cases
│       │   ├── create_task.dart     # Use case: Tạo task mới, validate input
│       │   ├── update_task.dart     # Use case: Cập nhật task existing
│       │   ├── delete_task.dart     # Use case: Xóa task và các subtasks liên quan
│       │   ├── get_tasks.dart       # Use case: Lấy danh sách tasks với filters
│       │   ├── auto_schedule_tasks.dart # Use case: Auto scheduling tasks vào time slots
│       │   └── detect_overdue_tasks.dart # Use case: Phát hiện và đánh dấu tasks quá hạn
│       │
│       ├── statistics/              # Statistics use cases
│       │   ├── get_dashboard_stats.dart # Use case: Tính toán stats cho dashboard
│       │   └── get_study_time_by_subject.dart # Use case: Tính tổng study time theo môn
│       │
│       └── pomodoro/                # Pomodoro timer use cases
│           ├── start_pomodoro.dart  # Use case: Bắt đầu pomodoro session
│           └── log_study_session.dart # Use case: Lưu completed study session vào DB
│
├── presentation/                     # Lớp giao diện người dùng
│   │
│   ├── common_widgets/              # Reusable widgets
│   │   ├── custom_button.dart       # Custom button widgets
│   │   ├── custom_text_field.dart   # Custom input fields
│   │   ├── task_card.dart           # Widget card hiển thị task
│   │   ├── subject_chip.dart        # Chip widget cho subject
│   │   ├── priority_badge.dart      # Badge hiển thị priority level
│   │   ├── loading_indicator.dart   # Loading spinner widgets
│   │   └── empty_state.dart         # Widget cho empty state
│   │
│   ├── screens/                     # Màn hình chính
│   │   │
│   │   ├── home/                    # Home/Dashboard screen
│   │   │   ├── home_screen.dart     # Màn hình chính: overview tasks, upcoming deadlines
│   │   │   ├── home_viewmodel.dart  # ViewModel/Provider cho home screen
│   │   │   └── home_state.dart      # State class cho home screen
│   │   │
│   │   ├── tasks/                   # Tasks screens
│   │   │   ├── task_list_screen.dart # Màn hình danh sách tasks với filter, sort, search
│   │   │   ├── task_detail_screen.dart # Màn hình chi tiết task, subtasks, attachments
│   │   │   ├── task_form_screen.dart # Form tạo mới hoặc edit task
│   │   │   ├── tasks_viewmodel.dart # ViewModel cho tasks screens
│   │   │   └── tasks_state.dart     # State class cho tasks
│   │   │
│   │   ├── calendar/                # Calendar view
│   │   │   ├── calendar_screen.dart # Màn hình calendar view với table_calendar
│   │   │   ├── calendar_viewmodel.dart # ViewModel cho calendar
│   │   │   └── calendar_state.dart  # State class cho calendar
│   │   │
│   │   ├── kanban/                  # Kanban board
│   │   │   ├── kanban_board_screen.dart # Màn hình kanban: To Do, In Progress, Done
│   │   │   ├── kanban_viewmodel.dart # ViewModel cho kanban, handle drag & drop
│   │   │   └── kanban_state.dart    # State class cho kanban board
│   │   │
│   │   ├── statistics/              # Statistics & charts
│   │   │   ├── statistics_screen.dart # Màn hình thống kê với charts (fl_chart)
│   │   │   ├── statistics_viewmodel.dart # ViewModel load và process data cho charts
│   │   │   └── statistics_state.dart # State class cho statistics
│   │   │
│   │   ├── subjects/                # Subjects management
│   │   │   ├── subject_list_screen.dart # Màn hình quản lý subjects/courses
│   │   │   ├── subject_form_screen.dart # Form tạo/edit subject
│   │   │   ├── subjects_viewmodel.dart # ViewModel cho subjects
│   │   │   └── subjects_state.dart  # State class cho subjects
│   │   │
│   │   ├── pomodoro/                # Pomodoro timer
│   │   │   ├── pomodoro_screen.dart # Màn hình pomodoro timer với work/break cycles
│   │   │   ├── pomodoro_viewmodel.dart # ViewModel cho timer logic, countdown
│   │   │   └── pomodoro_state.dart  # State class cho pomodoro
│   │   │
│   │   └── settings/                # Settings
│   │       ├── settings_screen.dart # Màn hình settings: theme, notifications, backup
│   │       ├── settings_viewmodel.dart # ViewModel cho settings
│   │       └── settings_state.dart  # State class cho settings
│   │
│   └── navigation/                  # Navigation widgets
│       └── bottom_nav.dart          # Bottom navigation bar điều hướng main screens
│
├── services/                        # Lớp dịch vụ nâng cao
│   │
│   ├── auto_scheduler/              # Auto scheduling service
│   │   ├── scheduler_engine.dart    # Core logic auto scheduling algorithm
│   │   └── scheduling_rules.dart    # Định nghĩa rules và constraints cho scheduling
│   │
│   ├── export_import/               # Export/Import service
│   │   ├── json_exporter.dart       # Export tasks và data ra JSON file
│   │   ├── csv_exporter.dart        # Export tasks ra CSV file (Excel/Sheets)
│   │   └── importer.dart            # Import tasks từ JSON/CSV vào database
│   │
│   ├── backup/                      # Backup & restore
│   │   └── local_backup_service.dart # Tạo và restore backups của SQLite database
│   │
│   └── location/                    # Location-based services
│       └── location_reminder_service.dart # Location-based reminders
│
└── utils/                           # Tiện ích
    ├── datetime_utils.dart          # Helper functions cho date/time formatting, calculations
    ├── validation_utils.dart        # Input validation helpers
    ├── task_utils.dart              # Helper functions cho task operations
    └── extensions.dart              # Dart extensions cho String, DateTime, List...
```

---

## 📊 Database Schema

### 📋 Các bảng trong SQLite Database

```
database.db
│
├── tasks                            # Bảng chính lưu assignments/tasks
│   ├── id (INTEGER PRIMARY KEY)
│   ├── title (TEXT)                 # Tên task
│   ├── description (TEXT)           # Mô tả chi tiết
│   ├── subject_id (INTEGER FK)      # Foreign key đến subjects
│   ├── deadline (TEXT ISO8601)      # Thời hạn deadline
│   ├── priority (INTEGER)           # 0: Low, 1: Medium, 2: High
│   ├── status (INTEGER)             # 0: Todo, 1: InProgress, 2: Done
│   ├── estimated_duration (INTEGER) # Thời gian ước tính (phút)
│   ├── created_at (TEXT)            # Ngày tạo
│   └── updated_at (TEXT)            # Ngày cập nhật
│
├── subjects                         # Bảng lưu môn học/courses
│   ├── id (INTEGER PRIMARY KEY)
│   ├── name (TEXT)                  # Tên môn học
│   ├── color (TEXT)                 # Màu sắc đại diện (hex)
│   ├── icon (TEXT)                  # Icon name/code
│   ├── credit_hours (REAL)          # Số tín chỉ
│   └── created_at (TEXT)            # Ngày tạo
│
├── subtasks                         # Bảng lưu checklist items của task
│   ├── id (INTEGER PRIMARY KEY)
│   ├── task_id (INTEGER FK)         # Foreign key đến tasks
│   ├── title (TEXT)                 # Tên subtask
│   ├── is_completed (INTEGER)       # 0: chưa xong, 1: đã xong
│   └── order_index (INTEGER)        # Thứ tự hiển thị
│
├── attachments                      # Bảng lưu file đính kèm
│   ├── id (INTEGER PRIMARY KEY)
│   ├── task_id (INTEGER FK)         # Foreign key đến tasks
│   ├── file_path (TEXT)             # Đường dẫn file local
│   ├── file_name (TEXT)             # Tên file
│   ├── file_type (TEXT)             # Loại file (pdf, image, doc...)
│   ├── url (TEXT)                   # URL nếu là link
│   └── created_at (TEXT)            # Ngày tạo
│
├── study_sessions                   # Bảng lưu pomodoro study logs
│   ├── id (INTEGER PRIMARY KEY)
│   ├── subject_id (INTEGER FK)      # Foreign key đến subjects
│   ├── duration (INTEGER)           # Thời lượng session (phút)
│   ├── session_date (TEXT)          # Ngày học
│   ├── notes (TEXT)                 # Ghi chú
│   └── created_at (TEXT)            # Ngày tạo
│
├── reminders                        # Bảng lưu reminder notifications
│   ├── id (INTEGER PRIMARY KEY)
│   ├── task_id (INTEGER FK)         # Foreign key đến tasks
│   ├── reminder_time (TEXT)         # Thời gian nhắc nhở
│   ├── repeat_type (INTEGER)        # 0: Once, 1: Daily, 2: Weekly
│   └── is_active (INTEGER)          # 0: inactive, 1: active
│
└── schedule_slots                   # Bảng lưu auto scheduling slots
    ├── id (INTEGER PRIMARY KEY)
    ├── task_id (INTEGER FK)         # Foreign key đến tasks
    ├── scheduled_date (TEXT)        # Ngày được lên lịch
    ├── start_time (TEXT)            # Giờ bắt đầu
    ├── duration (INTEGER)           # Thời lượng (phút)
    └── is_auto_scheduled (INTEGER)  # 0: manual, 1: auto scheduled
```

---

## 📦 Dependencies - pubspec.yaml

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management
  flutter_riverpod: ^2.5.1           # State management (hoặc dùng bloc)

  # Database
  sqflite: ^2.3.3                    # SQLite database
  path_provider: ^2.1.3              # Lấy đường dẫn lưu database

  # Date & Time
  intl: ^0.19.0                      # Format date/time, internationalization

  # Notifications
  flutter_local_notifications: ^17.1.2 # Local push notifications

  # UI Components
  table_calendar: ^3.1.1             # Calendar widget
  fl_chart: ^0.68.0                  # Charts và graphs

  # Utilities
  uuid: ^4.4.0                       # Generate unique IDs
  shared_preferences: ^2.2.3         # Lưu settings local
  file_picker: ^8.0.3                # Pick files từ device

  # Permissions & Location
  permission_handler: ^11.3.1        # Handle permissions
  geolocator: ^12.0.0                # Location services

  # Routing
  go_router: ^14.1.4                 # Declarative routing

  # Dependency Injection
  get_it: ^7.7.0                     # Service locator cho DI

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0              # Linting rules
```

---

## 🚀 Implementation Phases

### Phase 1 - Core Foundation (2 tuần)
```
✅ Setup project structure
✅ Core layer: constants, database, di
✅ Domain entities
✅ Data models & local data sources
✅ Repository implementations
✅ Basic CRUD use cases
```

### Phase 2 - Essential Features (2 tuần)
```
✅ Home screen với dashboard
✅ Task list screen (CRUD operations)
✅ Subject management
✅ Filter, sort, search tasks
✅ Deadline tracking & overdue detection
✅ Local notifications setup
```

### Phase 3 - Enhanced UX (2 tuần)
```
✅ Calendar view integration
✅ Kanban board với drag & drop
✅ Subtasks & checklists
✅ File attachments
✅ Advanced search & filters
✅ Task detail screen với full info
```

### Phase 4 - Advanced Features (2 tuần)
```
✅ Pomodoro timer với work/break cycles
✅ Statistics dashboard với charts
✅ Auto scheduling engine
✅ Export data (JSON, CSV)
✅ Import data
✅ Backup & restore database
```

### Phase 5 - Polish & Extras (1-2 tuần)
```
✅ Location-based reminders
✅ Dark mode toggle
✅ Onboarding screens
✅ Settings screen
✅ App intro/tutorial
⚠️ Firebase sync (optional)
⚠️ AI task suggestions (optional)
⚠️ Collaboration features (optional)
```

---

## 💡 Key Design Patterns & Best Practices

### 1. Clean Architecture
- **Separation of Concerns**: Mỗi layer độc lập, dễ test và maintain
- **Dependency Rule**: Outer layers phụ thuộc vào inner layers, không ngược lại
- **Entities**: Pure Dart objects, không phụ thuộc Flutter framework

### 2. Repository Pattern
- Interface trong domain layer
- Implementation trong data layer
- Dễ dàng thay đổi data source (SQLite → Firebase)

### 3. Dependency Injection
- Dùng get_it cho service locator
- Register dependencies một lần trong service_locator.dart
- Easy testing với mock implementations

### 4. State Management với Riverpod
- Provider cho dependency injection
- StateNotifier cho complex state
- AsyncValue cho async operations
- FutureProvider/StreamProvider cho reactive data

### 5. Error Handling
- Custom Exceptions trong core/error
- Either<Failure, Success> pattern
- User-friendly error messages

### 6. Database Best Practices
- Single database instance (singleton)
- Migrations cho version updates
- Transactions cho multiple operations
- Indexes cho query performance

---

## 📈 Estimated Project Metrics

```
Total Files:        ~80-100 files
Lines of Code:      15,000-20,000 lines
Development Time:   8-10 tuần
Team Size:          1-3 developers
```

---

## 🎯 Target Platforms

```
✅ Android (API 21+)
✅ iOS (iOS 12+)
✅ Offline-first architecture
✅ No internet required
⚠️ Web support (optional)
⚠️ Desktop support (optional với minor changes)
```

---

**Project Type**: Capstone Project / Đồ án tốt nghiệp / Production-ready App

**Architecture**: Clean Architecture với SOLID principles

**Scalability**: Dễ dàng mở rộng với AI features, cloud sync, collaboration

---

*End of Documentation*
