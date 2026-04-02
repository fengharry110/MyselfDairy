# Myself Dairy - 个人日记应用

一个基于 Flutter 开发的跨平台个人日记应用，支持 Android 和 iOS 平台。

## 功能特性

### 核心功能
- 日记管理：创建、编辑、删除日记条目
- 富文本内容：支持标题、正文、心情记录
- 图片支持：可为日记添加图片
- 标签系统：为日记添加标签，方便分类管理
- 文件夹：将日记组织到不同的文件夹中

### 辅助功能
- 日历视图：通过日历查看和管理日记
- 搜索功能：快速搜索日记内容
- 任务管理：内置待办事项功能
- 深色模式：支持浅色/深色主题切换
- 数据导出：支持分享和导出日记

## 技术栈

- **框架**: Flutter 3.0+
- **状态管理**: Provider
- **本地数据库**: SQLite (sqflite)
- **UI组件**: Material Design 3

## 依赖库

| 依赖 | 版本 | 用途 |
|------|------|------|
| sqflite | ^2.3.0 | SQLite 数据库 |
| path_provider | ^2.1.1 | 文件路径管理 |
| provider | ^6.1.1 | 状态管理 |
| intl | ^0.18.1 | 国际化和日期格式化 |
| flutter_slidable | ^3.0.1 | 滑动操作 |
| table_calendar | ^3.0.9 | 日历组件 |
| share_plus | ^7.2.1 | 分享功能 |
| file_picker | ^6.1.1 | 文件选择 |

## 项目结构

```
lib/
├── main.dart                 # 应用入口
├── models/                   # 数据模型
│   ├── diary_entry.dart     # 日记条目模型
│   ├── folder.dart          # 文件夹模型
│   ├── tag.dart             # 标签模型
│   └── task.dart            # 任务模型
├── providers/               # 状态管理
│   └── diary_provider.dart  # 日记数据管理
├── screens/                 # 页面
│   ├── home_screen.dart     # 首页
│   ├── entry_detail_screen.dart  # 日记详情/编辑
│   ├── calendar_screen.dart # 日历视图
│   ├── folders_screen.dart  # 文件夹管理
│   ├── tags_screen.dart     # 标签管理
│   ├── tasks_screen.dart    # 任务管理
│   ├── search_screen.dart   # 搜索页面
│   └── settings_screen.dart # 设置页面
├── services/                # 服务层
│   └── database_service.dart # 数据库服务
└── widgets/                 # 自定义组件
    ├── app_drawer.dart      # 侧边栏
    └── diary_list_item.dart # 日记列表项
```

## 安装和运行

### 环境要求
- Flutter SDK >= 3.0.0
- Dart SDK >= 3.0.0
- Android SDK (用于 Android 构建)
- Xcode (用于 iOS 构建，仅 macOS)

### 安装步骤

1. 克隆项目
```bash
git clone <repository-url>
cd myself_dairy
```

2. 安装依赖
```bash
flutter pub get
```

3. 运行应用
```bash
# 开发模式
flutter run

# 指定设备
flutter run -d <device-id>
```

### 构建发布版本

```bash
# Android APK
flutter build apk

# Android App Bundle
flutter build appbundle

# iOS
flutter build ios
```

## 使用说明

1. **写日记**: 点击首页右下角的 + 按钮创建新日记
2. **管理文件夹**: 通过侧边栏进入文件夹管理页面
3. **添加标签**: 在日记编辑页面添加标签
4. **查看日历**: 通过侧边栏进入日历视图查看日记分布
5. **搜索**: 点击首页搜索图标进行内容搜索
6. **设置**: 在设置页面调整应用偏好

## 截图

*待添加应用截图*

## 贡献

欢迎提交 Issue 和 Pull Request！

## 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

## 作者

Myself Dairy Team

---

*用 Flutter 构建，用心记录生活*
