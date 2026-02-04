# 课程选课系统（Rails）

本文档提供**完整、可直接执行**的 Docker Compose 部署说明，适用于生产服务器。

## 一、前置条件

1. 目标服务器已安装 Docker 和 Docker Compose（或 Docker Compose v2 插件）。
2. 已准备好应用密钥文件：`config/master.key`（用于解密 `config/credentials.yml.enc`）。
3. 服务器可开放 80 端口供访问（或自行改为其他端口）。

## 二、部署文件说明

本项目已提供以下文件：

- [docker-compose.yml](docker-compose.yml)：应用与数据库的编排配置
- [docker/init-multi-db.sql](docker/init-multi-db.sql)：为 Rails 多数据库（primary/cache/queue/cable）初始化创建库
- [Dockerfile](Dockerfile)：生产镜像构建脚本

## 三、部署步骤（完整流程）

### 1. 上传代码到服务器

将整个项目目录上传到服务器，并进入项目根目录。

### 2. 配置密钥与环境变量

在 [docker-compose.yml](docker-compose.yml) 中替换以下变量（必填）：

- `RAILS_MASTER_KEY`：填写 `config/master.key` 的实际内容

如需自定义数据库账号密码，可同步修改：

- `POSTGRES_USER`
- `POSTGRES_PASSWORD`
- `DATABASE_URL` / `CACHE_DATABASE_URL` / `QUEUE_DATABASE_URL` / `CABLE_DATABASE_URL`

默认数据库配置：

- 用户名：`course_selection_system`
- 密码：`course_selection_system`
- 主库：`course_selection_system_production`
- 其他库：`course_selection_system_production_cache` / `course_selection_system_production_queue` / `course_selection_system_production_cable`

### 3. 构建并启动

在项目根目录执行：

```
docker compose up -d --build
```

首次启动会自动创建数据库（由 [docker/init-multi-db.sql](docker/init-multi-db.sql) 执行）。

### 4. 初始化数据库结构

如果 entrypoint 未自动完成迁移，可手动执行：

```
docker compose exec web ./bin/rails db:prepare
```

### 5. 访问系统

浏览器访问：

```
http://<服务器IP>
```

## 四、常用运维命令

### 查看容器状态

```
docker compose ps
```

### 查看日志

```
docker compose logs -f web
```

### 进入应用容器

```
docker compose exec web bash
```

### 停止并清理

```
docker compose down
```

如需同时删除数据库数据卷：

```
docker compose down -v
```

## 五、注意事项（重要）

1. **务必保护 `RAILS_MASTER_KEY`**，不要提交到仓库或暴露到日志。
2. 生产环境建议使用反向代理（如 Nginx）进行 TLS（HTTPS）终止与访问控制。
3. 默认暴露了数据库端口 `5432`，如不需要外部访问可删除 [docker-compose.yml](docker-compose.yml) 中 `db` 的 `ports` 映射。
4. 应用资产已在镜像构建时预编译，无需额外处理。

## 六、最小化一键部署总结

1) 填写 [docker-compose.yml](docker-compose.yml) 的 `RAILS_MASTER_KEY`

2) 执行：

```
docker compose up -d --build
```

3) 若需要迁移：

```
docker compose exec web ./bin/rails db:prepare
```

完成后访问：`http://<服务器IP>`
