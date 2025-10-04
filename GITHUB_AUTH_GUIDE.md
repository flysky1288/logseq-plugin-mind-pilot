# GitHub 认证配置指南

## 问题
推送代码到 GitHub 时出现：`fatal: could not read Username for 'https://github.com'`

这是因为 Git 需要您的 GitHub 登录凭证。

## 解决方案（3个方法，选最简单的）

### 方法 1：使用 Personal Access Token（推荐，最简单）⭐

#### 步骤 1：创建 Personal Access Token
1. 访问：https://github.com/settings/tokens/new
2. Note: 填写 `mind-pilot-upload`
3. Expiration: 选择 `90 days`（或您喜欢的期限）
4. 勾选权限：
   - ✅ `repo`（所有权限）
5. 滚动到底部，点击 "Generate token"
6. **重要：复制显示的 token**（类似：`ghp_xxxxxxxxxxxx`）
   - 这个 token 只显示一次，务必复制保存！

#### 步骤 2：配置 Git 凭证
在终端运行以下命令（我会帮您执行）：

```bash
# 设置 Git 记住密码
git config --global credential.helper store

# 推送代码（会提示输入用户名和密码）
# Username: 您的 GitHub 用户名（flysky1288）
# Password: 粘贴刚才复制的 token（不是GitHub密码！）
```

### 方法 2：使用 GitHub CLI（如果已安装）

```bash
# 登录 GitHub
gh auth login

# 选择：
# - GitHub.com
# - HTTPS
# - Login with a web browser
```

### 方法 3：使用 SSH（如果已配置 SSH key）

修改远程仓库 URL：
```bash
git remote set-url origin git@github.com:flysky1288/logseq-plugin-mind-pilot.git
git push -u origin main
```

## 快速操作步骤（推荐方法1）

1. **创建 Token**：访问 https://github.com/settings/tokens/new
2. **勾选 `repo` 权限**
3. **生成并复制 token**
4. **告诉我您准备好了**，我会继续执行推送命令
5. **输入凭证时**：
   - Username: `flysky1288`
   - Password: `粘贴您的token`（不是密码！）

## 需要帮助？

告诉我您选择哪个方法，或者如果您已经有 token，直接告诉我，我会继续推送！