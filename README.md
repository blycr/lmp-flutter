# LMP Flutter 前端

## 构建与运行
在仓库根目录执行：

```bash
cd flutter_app
flutter pub get
```

运行（注意 `--dart-define=BASE_URL=` 等号后不要有空格）：

```bash
flutter run --dart-define=BASE_URL=http://localhost:8080/api/v1
```

运行 Web（联调后端时会有跨域预检，后端已支持 localhost 与私网 Origin）：

```bash
flutter run -d chrome --web-port 8455 --dart-define=BASE_URL=http://localhost:8080/api/v1
```

## 目录结构
- lib/models: 数据模型（FileItem、分页、认证响应、浏览响应）
- lib/services: API 客户端与服务（认证/文件）
- lib/views: 登录、顶层列表、目录浏览、搜索、详情、设置
- lib/widgets: 复用组件（列表项、分页、三态）
- lib/utils: 工具（配置、格式化、令牌存储、LRU 缓存）
- test: 单元与组件测试

## API 映射
- POST /auth/device/code
- POST /auth/device/verify
- GET /files
- GET /browse
- GET /search
- GET /meta
- GET /download

更详细接口说明与示例：
- flutter_app/docs/API.md
- docs/API.md（后端详细版）

