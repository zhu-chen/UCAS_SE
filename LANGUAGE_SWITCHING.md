# 中英文切换功能实现说明

## 功能概述

系统现已支持中文（简体）和英文两种语言切换。用户可以通过导航栏右侧的"Language"菜单快速切换。

## 实现细节

### 1. 文件结构

```
config/
├── locales/
│   ├── en.yml        # 英文翻译
│   └── zh.yml        # 中文翻译
└── application.rb    # i18n配置

app/
├── controllers/
│   ├── application_controller.rb  # 设置locale
│   └── locales_controller.rb      # 语言切换控制器
└── views/
    └── layouts/
        └── application.html.erb   # 导航栏+语言切换
```

### 2. 配置说明

**config/application.rb**
- 配置默认语言为英文 (`:en`)
- 支持语言列表：英文 (`:en`) 和中文 (`:zh`)

**config/locales/en.yml 和 zh.yml**
- 包含所有UI文本的翻译
- 使用 `t()` 辅助方法调用

### 3. 使用方式

**在视图中使用翻译：**
```erb
<!-- 原始 -->
<%= link_to "Home", root_path %>

<!-- 使用翻译后 -->
<%= link_to t("home"), root_path %>
```

**在控制器中使用翻译：**
```ruby
flash[:notice] = t("courses.created")
```

### 4. 语言切换流程

1. 用户点击导航栏的"Language"下拉菜单
2. 选择"English"或"中文"
3. 系统发送POST请求到 `/locales` 端点
4. `LocalesController#create` 处理请求：
   - 验证选择的语言是否有效
   - 将语言设置保存到 session (临时)
   - 如果用户已登录，也保存到数据库 (持久化)
5. 重定向到前一页面，应用新语言设置

### 5. 语言选择优先级

1. **Session中的语言** (最高优先级)
   - 临时存储用户在本次会话中的选择
   
2. **用户的偏好语言** (需要用户登录)
   - 从数据库读取用户之前保存的偏好
   
3. **系统默认语言** (最低优先级)
   - 默认为英文 (`:en`)

### 6. 迁移说明

需要运行迁移以向 `users` 表添加 `preferred_language` 字段：

```bash
rails db:migrate
```

这会为每个现有用户设置默认语言为 `"en"`。

### 7. 添加新语言的步骤

1. 在 `config/application.rb` 中添加新语言到 `available_locales`：
   ```ruby
   config.i18n.available_locales = [:en, :zh, :ja]  # 添加日文
   ```

2. 创建新的翻译文件 `config/locales/ja.yml`

3. 在 `app/views/layouts/application.html.erb` 中添加语言选项：
   ```erb
   <li>
     <%= button_to t("japanese"), set_locale_path(locale: "ja"), method: :post, ... %>
   </li>
   ```

### 8. 翻译密钥命名规范

- 通用文本（导航、按钮等）：全小写，用下划线分隔
  - 例：`home`, `log_out`, `course_selection_system`
  
- 分类文本：使用嵌套结构（可选）
  - 例：`course.type`, `user.role`

### 9. 故障排除

**语言不切换？**
- 检查 `session[:locale]` 是否正确设置
- 确认翻译键是否存在于相应的 `.yml` 文件中
- 检查浏览器缓存，清除后重试

**翻译缺失？**
- 运行 `rails I18n:missing_keys` 找出缺失的翻译
- 在相应的 `.yml` 文件中添加翻译

**Turbo导航后语言重置？**
- 确认 `set_locale` 在 `before_action` 中执行
- 检查session是否在Turbo导航中保持

## 现已支持的功能

- ✅ 导航菜单（Home, Courses, Timetable, Credits等）
- ✅ 用户管理（Sign up, Account, Log in, Log out）
- ✅ 课程相关（Course Management, Selection, Roster等）
- ✅ 学生功能（Timetable, Credits, Credit Summary）
- ✅ UI文本和标签
- ✅ 语言持久化（用户登录时保存偏好）

## 下一步计划

- [ ] 添加更多语言支持
- [ ] 多语言搜索和过滤
- [ ] 导出功能支持多语言
- [ ] 邮件模板多语言
