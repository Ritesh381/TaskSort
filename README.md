# TaskSort 📋

A sleek macOS menu bar app for task prioritization using the **Eisenhower Matrix** (Priority × Urgency). Inspired by sticky note task management, TaskSort helps you organize tasks into four quadrants to focus on what truly matters.

![macOS](https://img.shields.io/badge/macOS-13.0+-blue.svg)
![Swift](https://img.shields.io/badge/Swift-5.9-orange.svg)
![SwiftUI](https://img.shields.io/badge/SwiftUI-✓-green.svg)
![License](https://img.shields.io/badge/license-MIT-brightgreen.svg)

## ✨ Features

### 🎯 Eisenhower Matrix Quadrants

Organize your tasks based on urgency and priority:

- **🟡 Do First** - High Priority, Urgent  
  Critical tasks that need immediate attention
- **🟣 Delegate** - Low Priority, Urgent  
  Urgent tasks that can be delegated
- **🔵 Schedule** - High Priority, Not Urgent  
  Important tasks to plan for
- **🌸 Eliminate** - Low Priority, Not Urgent  
  Tasks to reconsider or eliminate

### 🖥️ Menu Bar First

- Lives in your macOS menu bar for quick access
- No Dock icon - stays out of your way
- Click to view all tasks across quadrants
- Add tasks directly from the menu bar dropdown
- Auto-closes when clicking outside (like native macOS menus)

### 📱 Full Application Window

- Detailed view with sidebar navigation
- Separate sections for each quadrant
- Completed tasks management
- Clean, color-coded interface matching your sticky notes

### ⚡ Task Management

- ✅ **Add tasks** to any quadrant from menu bar or main app
- ✏️ **Edit tasks** inline with keyboard shortcuts (Enter to save, Esc to cancel)
- ✓ **Complete tasks** with a single click
- 🗑️ **Delete tasks** when no longer needed
- 📝 **View completed tasks** separately
- ↩️ **Restore completed tasks** if marked by mistake
- 🧹 **Clear all completed** tasks to declutter

### 💾 Data Persistence

- All tasks automatically saved locally
- Survives app restarts
- No cloud sync - your data stays private on your Mac

## 🚀 Installation

### Requirements

- macOS 13.0 (Ventura) or later
- Xcode 14.0+ (for building from source)

### Building from Source

1. **Clone the repository**

   ```bash
   git clone https://github.com/yourusername/TaskSort.git
   cd TaskSort
   ```

2. **Open in Xcode**

   ```bash
   open TaskSort.xcodeproj
   ```

3. **Build and Run**
   - Press `⌘R` in Xcode, or
   - Product → Run from the menu

4. **Look in your menu bar**
   - You'll see a checklist icon (✓) in your menu bar
   - Click it to start organizing tasks!

## 📖 Usage

### Quick Start from Menu Bar

1. **Click the TaskSort icon** (✓) in your menu bar
2. **View your tasks** organized by quadrant with color coding
3. **Add a task** by clicking the + button under any quadrant
4. **Complete a task** by clicking the circle checkbox
5. **Edit a task** by clicking the blue pencil icon (✏️)
6. **Click outside** to close the menu

### Using the Main Application

1. **Open the full app** by clicking the expand icon (↗) in menu bar
2. **Navigate quadrants** using the sidebar
3. **Add tasks** with the blue + button in each quadrant header
4. **Manage tasks** with edit and delete buttons
5. **View completed tasks** from the sidebar
6. **Restore or permanently delete** completed tasks

### Keyboard Shortcuts

- **Enter** - Save when editing a task
- **Escape** - Cancel editing

## 🏗️ Technical Details

### Built With

- **SwiftUI** - Modern declarative UI framework
- **AppKit** - Menu bar integration (NSStatusItem, NSPopover)
- **Combine** - State management with ObservableObject
- **UserDefaults** - Local data persistence with JSON encoding

### Architecture

```
TaskSort/
├── TaskSortApp.swift      # App entry point & menu bar setup
├── Task.swift             # Task model & quadrant definitions
├── TaskManager.swift      # Business logic & data persistence
├── MenuBarView.swift      # Menu bar dropdown UI
├── MainAppView.swift      # Main application window UI
└── ContentView.swift      # Placeholder view
```

### Key Components

- **AppDelegate** - Manages menu bar status item and popover
- **TaskManager** - Singleton managing all task operations with automatic persistence
- **Eisenhower Matrix** - Four quadrants based on Priority × Urgency
- **Data Persistence** - JSON encoding/decoding with UserDefaults

## 🎨 Design Philosophy

TaskSort mirrors the simplicity of sticky notes with digital enhancements:

- **Color-coded quadrants** match physical sticky note colors
- **Menu bar first** for zero friction access
- **No cloud complexity** - local-only data storage
- **Clean interface** focused on task content, not bells and whistles
- **Quick interactions** - add, edit, complete tasks in seconds

## 🗺️ Roadmap

Potential future enhancements:

- [ ] Drag-and-drop tasks between quadrants
- [ ] Due dates and reminders
- [ ] Task notes/descriptions
- [ ] Keyboard shortcuts for common actions
- [ ] iCloud sync (optional)
- [ ] Export tasks to CSV/Markdown
- [ ] Daily/weekly task summaries
- [ ] Dark mode support
- [ ] Custom quadrant colors

## 🤝 Contributing

Contributions are welcome! Feel free to:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- **Eisenhower Matrix** concept by Dwight D. Eisenhower
- Inspired by physical sticky note task management systems
- Built with ❤️ using SwiftUI and macOS native frameworks

## 📧 Contact

Have questions or feedback? Open an issue on GitHub!

---

**Made with 🎯 for productive task management**
