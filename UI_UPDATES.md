# UI统一更新总结

## 主题色调
- **主色调**：孔雀蓝 `#0B4C8E`
- **深色**：`#0a3d6e`
- **浅色**：`#1a6bbf`

## 更新内容

### 1. 全局CSS (app/assets/stylesheets/application.css)
- ✅ 添加了CSS变量 `--primary-color` 等，统一管理颜色
- ✅ 所有按钮 (`.btn-primary`, `.btn-outline-primary`) 更新为孔雀蓝
- ✅ Navbar (`navbar-dark`) 背景色改为孔雀蓝
- ✅ 卡片头部 (`.card-header`) 改为孔雀蓝
- ✅ Badge (`.badge-primary`) 改为孔雀蓝
- ✅ 链接颜色改为孔雀蓝
- ✅ 登录页表单焦点颜色改为孔雀蓝
- ✅ Alert样式优化

### 2. Navbar 导航栏 (app/views/layouts/application.html.erb)
- ✅ 添加国科大LOGO图片：`国科大标准Logo横式一（白色）.png`
- ✅ Logo高度设置为40px
- ✅ Brand文本改为"课程选课系统"
- ✅ 使用Flexbox布局对齐logo和文本

### 3. 课程选择页面 (app/views/courses/index.html.erb)
- ✅ "Apply" 按钮改为"应用"且使用 `btn-primary` (孔雀蓝)

### 4. 课程管理页面 (app/views/courses/courses_management.html.erb)
- ✅ 批量操作按钮改为 `btn-primary` (孔雀蓝)
- ✅ "Apply" 文本改为"应用"

### 5. 学分页面 (app/views/credits/show.html.erb)
- ✅ 总学分卡片背景色改为孔雀蓝
- ✅ 文字颜色改为白色
- ✅ 样式更突出显示总学分

### 6. 时间表页面 (app/views/timetables/show.html.erb)
- ✅ 课程块背景色改为孔雀蓝
- ✅ 文字颜色改为白色
- ✅ 链接颜色改为白色
- ✅ 更好的视觉层次感

### 7. 账户设置页面 (app/views/users/account.html.erb)
- ✅ 侧边栏活动项左边框改为孔雀蓝
- ✅ 角色徽章颜色统一为孔雀蓝
  - Admin, Teacher, Student 都使用孔雀蓝

### 8. 登录页面 (app/views/sessions/new.html.erb)
- ✅ 动态背景图片选择（随机d-1.jpg到d-6.jpg）
- ✅ 保持原有的白色叠加层和卡片设计
- ✅ 按钮和焦点颜色使用孔雀蓝主题

## 文件变动总结

| 文件路径 | 变动 |
|---------|------|
| `app/assets/stylesheets/application.css` | 添加颜色主题变量，更新全局样式 |
| `app/views/layouts/application.html.erb` | 添加UCAS Logo到navbar |
| `app/views/courses/index.html.erb` | 按钮样式更新 |
| `app/views/courses/courses_management.html.erb` | 按钮样式更新 |
| `app/views/credits/show.html.erb` | 总学分卡片改为孔雀蓝 |
| `app/views/timetables/show.html.erb` | 课程块改为孔雀蓝 |
| `app/views/users/account.html.erb` | 侧边栏和徽章改为孔雀蓝 |
| `app/views/sessions/new.html.erb` | 动态背景图片整合 |

## 视觉效果

### 颜色应用位置
- **导航栏**：孔雀蓝背景，白色文字，国科大LOGO
- **按钮**：主按钮为孔雀蓝（悬停时变深）
- **卡片头**：孔雀蓝背景，白色文字
- **课程块**：孔雀蓝背景，白色文字
- **链接**：孔雀蓝颜色（悬停时变深）
- **徽章**：孔雀蓝背景

## 学校标识

### 已使用的Logo文件
- `国科大标准Logo横式一（白色）.png` - 在导航栏中使用

### 可用但未使用的Logo文件
- `中国科学院院徽.png`
- `中国科学院院徽（白色）.png`
- `国科大标准Logo横式一（蓝色）.png`
- `国科大标准Logo横式三.png`

这些可以在未来的版本中用于页脚、主页、或其他合适的位置。

## 实施检查清单

- ✅ 主色调统一为孔雀蓝 #0B4C8E
- ✅ 导航栏添加国科大LOGO
- ✅ 所有主按钮使用孔雀蓝
- ✅ 卡片头部使用孔雀蓝
- ✅ 链接颜色使用孔雀蓝
- ✅ 重要数据展示区域（如总学分）突出显示
- ✅ 时间表课程块使用孔雀蓝
- ✅ 账户设置页面视觉一致性
- ✅ 登录页面集成动态背景图片
