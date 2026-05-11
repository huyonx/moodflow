# MoodFlow — 个人情绪追踪与日记应用

## 项目概述
跨平台情绪追踪 + 日记应用。用户通过 iOS App 记录每日心情和文字日记，后端提供数据同步、分析、报告生成能力。

## 技术栈
- **iOS**: SwiftUI + SwiftData（本地存储）
- **后端**: Python + FastAPI + SQLite
- **数据分析**: pandas + matplotlib
- **文档**: Markdown → DOCX/PDF 导出

## 项目结构
```
moodflow/
├── ios/MoodFlow/       # iOS App (SwiftUI)
│   ├── Models/         # 数据模型
│   ├── Views/          # UI 视图
│   └── Services/       # 网络/本地服务
├── backend/            # Python API 后端
├── scripts/            # 工具脚本
└── docs/               # 项目文档
```

## 编码约定
- Swift: SwiftUI 优先，MVVM 模式
- Python: 类型注解，black 格式化
- API: RESTful，JSON 响应
- Commit: conventional commits

## 重要依赖
- iOS: iOS 17+ / Xcode 15+
- Backend: Python 3.11+, FastAPI, uvicorn
