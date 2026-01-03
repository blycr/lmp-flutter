# API 文档（Flutter 前端视角）

本文档是 Flutter 前端对后端 API 的映射说明，重点强调“如何正确传参、如何联调”。后端更完整的错误码、鉴权与 Range 细节见：`docs/API.md`。

默认 Base URL：

- `http://localhost:8080/api/v1`

## 认证
- POST /auth/device/code
  - 入参：{ device_name: string }
  - 返回：{ code: string, expires_in: number } 或 { disabled: true }
- POST /auth/device/verify
  - 入参：{ code: string }
  - 返回：{ token: string, expires_in: number } 或 { disabled: true }

示例（curl）：

```bash
curl -X POST "http://localhost:8080/api/v1/auth/device/code" \
  -H "Content-Type: application/json" \
  -d '{"device_name":"my-phone"}'
```

```bash
curl -X POST "http://localhost:8080/api/v1/auth/device/verify" \
  -H "Content-Type: application/json" \
  -d '{"code":"123456"}'
```

## 顶层列表
- GET /files
  - 参数：filter、sort=name|size|time|type、order=asc|desc、page、page_size
  - 返回：{ items: FileItem[], page: number, total: number }

## 目录浏览
- GET /browse
  - 参数：path（必须 urlEncode）、filter、sort、order、page、page_size
  - 返回：{ items: FileItem[], page: number, total: number, current: string, parent: string }

示例（PowerShell，包含 path 编码）：

```powershell
$token = "<token>"
$path = [System.Uri]::EscapeDataString("C:\Share\subdir")
Invoke-RestMethod -Method GET -Uri "http://localhost:8080/api/v1/browse?path=$path&page=1&page_size=20" -Headers @{ Authorization = "Bearer $token" }
```

## 搜索
- GET /search
  - 参数：q、type=file|dir、sort、order、min_size、max_size、modified_after、modified_before、page、page_size
  - 返回：{ items: FileItem[], page: number, total: number }

## 元数据
- GET /meta
  - 参数：path（必须 urlEncode）
  - 返回：FileItem

## 下载
- GET /download
  - 参数：path（必须 urlEncode）
  - 说明：二进制响应；支持 HTTP Range

Range 示例（curl 下载前 100 字节）：

```bash
curl -L -G "http://localhost:8080/api/v1/download" \
  -H "Authorization: Bearer $TOKEN" \
  -H "Range: bytes=0-99" \
  --data-urlencode "path=C:\Share\a.txt" \
  -o a.part
```

## Flutter Web 联调（跨域）

Flutter Web 默认运行在 `http://localhost:<port>`，访问后端 `http://localhost:8080` 会触发浏览器预检（OPTIONS）。

后端已允许：

- Origin 为 `localhost` 或私网 IP 的跨域请求
- 预检请求自动返回 204

如果你看到控制台出现大量 `OPTIONS` 或 “复制为 PowerShell”的请求片段，一般表示浏览器在做预检；确认后端已重启到最新版本即可。

## 数据模型
```ts
FileItem {
  name: string
  path: string
  size: number
  type: 'file' | 'dir'
  mod_time: string // RFC3339
  parent: string
}
```

