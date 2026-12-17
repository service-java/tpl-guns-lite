# tpl-vue3-admin-guns

Guns 8.4.0 后台管理前端（Vue 3 + Vite 4 + ant-design-vue 4 + vxe-table），由上游 `guns-front-project` 落位到本仓库模板目录。

## 开发

```bash
# 独立安装（上游 vite 4 / pinia 2 与主仓 overrides 不兼容）
pnpm -C tpl-vue3-admin-guns install --ignore-workspace
pnpm -C tpl-vue3-admin-guns dev        # http://localhost:40096
```

- 代理：`/api` → `VITE_API_URL`，开发默认 `http://localhost:11100`（Guns 单体 server）。
- 编译：`pnpm -C tpl-vue3-admin-guns build`。
- 环境变量：`.env.development` / `.env.production`；SSO 地址与 client id 均为本地占位，真实值由部署环境覆盖。

## 登录

默认关闭图形验证码与密码 RSA 传输加密：`admin / 123456`（与后端种子一致）。开启后需配置 `BOOM_RSA_PUBLIC_KEY` / `BOOM_RSA_PRIVATE_KEY`。
