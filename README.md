# SpinWheelApp - iOS Spin Chooser Application

A beautiful and fully customizable spin wheel application built with Swift and UIKit using SnapKit for decision-making and random selections.

## 🎡 Features

### Core Features
- **Interactive Spin Wheel**: Beautiful animated spinning wheel with smooth animations
- **Customizable Segments**: 
  - Add unlimited segments
  - Name each segment
  - Choose custom colors for each segment
- **Color Picker**: 18 predefined system colors in an intuitive grid layout
- **Edit Mode**: Toggle edit mode to customize segments
- **Segment Management**:
  - Add new segments
  - Edit existing segments (name and color)
  - Delete segments (with minimum segment protection)
- **Spin Animation**: 
  - Smooth 3-6 rotation animation
  - Easing animation for natural feel
  - Accurate segment selection
- **Result Display**: Clear display of selected segment after spin

## 🛠 Tech Stack

- **Language**: Swift
- **Framework**: UIKit
- **Layout**: SnapKit (Auto Layout DSL)
- **Architecture**: MVC (Model-View-Controller)
- **Package Manager**: Swift Package Manager

## 📦 Dependencies

- **SnapKit** (5.7.1+): Elegant Auto Layout DSL

## 🏗 Project Structure

```
SpinWheelApp/
└── SpinWheelApp/
    ├── SpinWheelViewController.swift
    ├── SpinWheelView.swift
    ├── SpinWheelSegment.swift
    └── ColorPickerView.swift
```

## 🚀 Getting Started

### Prerequisites
- Xcode 14.0 or later
- iOS 15.0 or later
- Swift 5.7 or later
- Swift Package Manager

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yigitbal5555/SpinWheelApp.git
cd SpinWheelApp
```

2. Open the project in Xcode:
```bash
open SpinWheelApp.xcodeproj
```

3. Install dependencies:
   - Dependencies are managed via Swift Package Manager
   - Xcode will automatically resolve packages on first build

4. Build and run:
   - Select your target device or simulator
   - Press `Cmd + R` to build and run

## 📱 Usage

### Spin Chooser
1. **Launch Spin Wheel**: Navigate to SpinWheelViewController
2. **Edit Segments**: 
   - Tap "Edit Segments" button
   - Select a segment from the list
   - Enter a name and choose a color
   - Tap "Save" to update
3. **Add Segments**: Tap "+ Add Segment" to add new segments
4. **Delete Segments**: Swipe left on a segment in edit mode
5. **Spin**: Tap the "SPIN" button to spin the wheel and get a random selection

## 🎨 Components

### SpinWheelViewController
Main view controller that manages the spin wheel interface, editing capabilities, and user interactions.

### SpinWheelView
Core spinning wheel component that:
- Displays customizable segments with colors and labels
- Handles spin animations
- Provides delegate callbacks for selected segments
- Includes a pointer indicator

### SpinWheelSegment
Model struct that holds segment data:
- `name`: String for segment label
- `color`: UIColor for segment appearance

### ColorPickerView
Color selection interface with:
- 18 predefined system colors
- Grid layout for easy selection
- Visual feedback on selection

## 🎨 Design Features

- **Modern UI**: Clean and intuitive interface
- **Smooth Animations**: Polished animations throughout the app
- **Custom Components**: Reusable custom UI components
- **Responsive Layout**: Adapts to different screen sizes using SnapKit
- **Dark Mode Support**: Native dark mode support

## 📄 License

This project is private and proprietary.

## 👤 Author

**Yiğit Bal**
- GitHub: [@yigitbal5555](https://github.com/yigitbal5555)
- LinkedIn: [yigit-bal](https://www.linkedin.com/in/yigit-bal)
- Twitter: [@Yigit_Bal_1](https://twitter.com/Yigit_Bal_1)
- Email: yigitbal@yahoo.com

## 🙏 Acknowledgments

- SnapKit for elegant Auto Layout DSL
- Apple for UIKit framework

---

Made with ❤️ using Swift and UIKit

