# 📦 上传代码到GitHub详细指南

## 前置准备

### 1. 确认Git已安装

**Windows系统**：
- 打开命令提示符（按 `Win + R`，输入 `cmd`，回车）
- 输入：`git --version`
- 如果显示版本号，说明已安装
- 如果显示"不是内部或外部命令"，请下载安装：https://git-scm.com/download/win

**Mac系统**：
- 打开终端
- 输入：`git --version`
- Mac会自动提示安装（如果没有）

---

## 第一步：在GitHub创建仓库（网页操作）

### 1.1 登录GitHub
1. 打开浏览器，访问：https://github.com
2. 点击右上角 **Sign in** 登录你的账号

### 1.2 创建新仓库
1. 点击右上角的 **+** 号
2. 选择 **New repository**

### 1.3 填写仓库信息
- **Repository name**（仓库名称）：`operations-management`
- **Description**（描述）：`运营管理系统`
- **可见性**：选择 **Public**（公开，可以免费部署）
- **不要勾选**以下选项（因为本地已有代码）：
  - ❌ Add a README file
  - ❌ Add .gitignore
  - ❌ Choose a license
4. 点击绿色按钮 **Create repository**

### 1.4 复制仓库地址
创建成功后，页面会显示类似这样的地址：
```
https://github.com/你的用户名/operations-management.git
```
**复制这个地址**，后面会用到。

---

## 第二步：上传本地代码（命令行操作）

### 2.1 打开命令行，进入项目目录

**Windows系统**：
1. 打开文件资源管理器，找到项目文件夹
2. 在地址栏输入 `cmd`，按回车
3. 会在当前目录打开命令提示符

**Mac系统**：
1. 打开终端
2. 输入 `cd `（注意有个空格）
3. 把项目文件夹拖到终端窗口，按回车

### 2.2 初始化Git仓库

在命令行输入：
```bash
git init
```
按回车，会显示：`Initialized empty Git repository`

### 2.3 配置Git用户信息（首次使用需要）

如果这是你第一次使用Git，需要配置用户名和邮箱：
```bash
git config --global user.name "你的GitHub用户名"
git config --global user.email "你的GitHub邮箱"
```

### 2.4 添加所有文件到暂存区

```bash
git add .
```
注意：最后有个点 `.`，表示当前目录所有文件

### 2.5 创建第一次提交

```bash
git commit -m "初始化运营管理系统"
```

### 2.6 连接远程仓库

把下面命令中的 `你的用户名` 替换成你的GitHub用户名：
```bash
git remote add origin https://github.com/你的用户名/operations-management.git
```

### 2.7 推送代码到GitHub

```bash
git branch -M main
git push -u origin main
```

**如果提示输入用户名和密码**：
- Username：输入你的GitHub用户名
- Password：输入你的GitHub Token（不是密码，是Token）
  - 如果没有Token，去 https://github.com/settings/tokens 创建

---

## 第三步：验证上传成功

1. 刷新GitHub仓库页面
2. 应该能看到所有文件列表
3. 如果看到文件，说明上传成功！

---

## 常见问题解决

### Q1: 提示 "fatal: not a git repository"
**解决**：先执行 `git init`

### Q2: 提示 "fatal: remote origin already exists"
**解决**：执行 `git remote remove origin`，然后重新添加

### Q3: 推送时提示需要登录
**解决**：使用Token而不是密码
1. 访问 https://github.com/settings/tokens
2. 点击 **Generate new token (classic)**
3. 勾选 `repo` 权限
4. 生成后复制Token
5. 推送时在密码处粘贴Token

### Q4: 提示 "fatal: refusing to merge unrelated histories"
**解决**：执行 `git pull origin main --allow-unrelated-histories`，然后再推送

---

## 一键脚本（复制粘贴即可）

如果你的仓库地址是 `https://github.com/你的用户名/operations-management.git`，可以直接复制以下命令：

```bash
# 初始化
git init

# 添加文件
git add .

# 提交
git commit -m "初始化运营管理系统"

# 连接远程仓库（替换你的用户名）
git remote add origin https://github.com/你的用户名/operations-management.git

# 推送
git branch -M main
git push -u origin main
```

---

## 下一步：部署到Vercel

代码上传成功后，继续部署：

1. 访问 https://vercel.com
2. 点击 **Continue with GitHub**
3. 点击 **Add New... → Project**
4. 选择 `operations-management` 仓库
5. Root Directory 设置为 `frontend`
6. 点击 **Deploy**
7. 等待2-3分钟，获得在线访问链接！
