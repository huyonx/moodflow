# MoodFlow — 个人情绪追踪与日记应用

## 项目概述
Web 端情绪追踪 + 日记应用。用户通过手机/电脑浏览器访问网页版 App，记录每日心情和文字日记，后端提供数据存储、分析、报告生成能力。

## 技术栈
- **前端**: HTML + CSS + JavaScript（单页应用，移动端适配）
- **后端**: Python + FastAPI + SQLite（同时托管前端静态文件）
- **数据分析**: pandas + matplotlib
- **文档**: python-docx → Word 报告

## 项目结构
```
moodflow/
├── frontend/           # 前端页面 (SPA)
│   └── index.html      # 主页面（移动端适配）
├── backend/            # Python API 后端
│   ├── main.py         # FastAPI 入口（含静态文件服务）
│   ├── database.py     # SQLite 数据库
│   ├── analysis.py     # 数据分析引擎
│   └── requirements.txt
├── scripts/            # 工具脚本
│   ├── generate_report.py   # 生成 Word 周报
│   └── analyze_cli.py       # 命令行分析
└── docs/               # 项目文档
    ├── architecture.md
    └── api.md
```

## 启动方式
```bash
cd backend
pip install -r requirements.txt --break-system-packages
uvicorn main:app --reload
```
浏览器打开 http://127.0.0.1:8000

## 编码约定
- Python: 类型注解，black 格式化
- API: RESTful，JSON 响应
- Commit: conventional commits
- 前端: 移动优先设计，纯原生 JS（无框架依赖）

## 重要依赖
- Backend: Python 3.11+, FastAPI, uvicorn
- 前端只需浏览器（Chrome / Edge / Safari 均可）
