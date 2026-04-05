# 运营管理系统

一套面向中小企业管理层的战略执行工具，覆盖"战略解码→目标分解→执行跟踪→复盘调整"全流程。

## 技术栈

- **前端**：Vue 3 + Element Plus + Vue Router + Pinia + ECharts
- **后端**：Python Flask + SQLAlchemy + JWT
- **数据库**：SQLite / PostgreSQL

## 功能模块

1. **运营驾驶舱**：核心指标仪表盘、预警提醒、数据可视化
2. **年度目标管理**：目标设定、分解、跟踪、调整
3. **月度经营计划**：计划提交、审核、执行跟踪
4. **周报管理**：周报收集、AI摘要、问题识别
5. **问题清单**：问题管理、跟踪、升级机制
6. **月度经营分析**：数据录入、偏差分析、AI报告生成
7. **用户管理**：用户账号、权限配置

## 快速开始

### 环境要求

- Python 3.9+
- Node.js 18+

### 安装步骤

1. **安装后端依赖**
```bash
cd backend
pip install -r requirements.txt
```

2. **安装前端依赖**
```bash
cd frontend
npm install
```

3. **初始化数据库**
```bash
cd backend
python -c "from app import Base, engine; Base.metadata.create_all(bind=engine)"
```

4. **启动后端服务**
```bash
cd backend
python app.py
```

5. **启动前端服务**
```bash
cd frontend
npm run dev
```

6. **访问系统**
- 前端地址：http://localhost:3000
- 默认账号：admin / admin123

## 项目结构

```
.
├── backend/                 # 后端代码
│   ├── app.py              # Flask主应用
│   └── requirements.txt    # Python依赖
├── frontend/               # 前端代码
│   ├── src/
│   │   ├── views/         # 页面组件
│   │   ├── layouts/       # 布局组件
│   │   ├── stores/        # Pinia状态管理
│   │   ├── router/        # 路由配置
│   │   └── styles/        # 样式文件
│   ├── package.json       # npm依赖
│   └── vite.config.js     # Vite配置
├── 运营管理系统_PRD_v1.0.md # 产品需求文档
└── 数据库设计.sql          # 数据库设计
```

## 部署说明

### 开发环境
```bash
# 后端
cd backend && python app.py

# 前端
cd frontend && npm run dev
```

### 生产环境

**后端部署（使用Gunicorn）**
```bash
cd backend
gunicorn -w 4 -b 0.0.0.0:5000 app:app
```

**前端部署（构建后使用Nginx）**
```bash
cd frontend
npm run build
# 将 dist 目录部署到 Nginx
```

## AI功能集成

系统支持接入AI大模型（豆包、智谱、Ollama等），实现：
- 周报智能摘要
- 月度分析报告生成
- 偏差原因分析
- 改进措施建议

配置方式：
```python
# backend/app.py 中配置
AI_MODEL = 'doubao'  # 可选：doubao/zhipu/ollama
AI_API_KEY = 'your-api-key'
```

## 许可证

MIT License
