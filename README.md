# tpl-guns-lite

Guns 8.4.0 单体模板，由 `ruoyi-boom` 拆出的独立仓。目录平铺，模块名 = Maven `artifactId`，与源仓一致。

## 构成

- 聚合：`pom-guns.xml`（JDK 17）
- 后端模块 32 个，见各目录
- 前端：`tpl-vue3-admin-guns`（保留原目录名与 `@boom/tpl-vue3-admin-guns` 包名）
- 建库脚本：`sql/`；启动脚本：`bin/`

## 依赖

- 库：guns（空库，Flyway 自建表）
- 中间件：MySQL / Redis（要口令）
- 端口：单体 11100；可选 gateway 11101 / monitor 11102（需 Nacos）

## 构建

```bash
export JAVA_HOME=<JDK 17 路径>
mvn -f pom-guns.xml clean package -DskipTests -B
```

## 起服务

1. 起 MySQL / Redis / Nacos，按 `sql/` 顺序建库导表（`ry_config` 类脚本要先建 Nacos 的 `config_info` 表）。
2. 注入环境变量：`set -a; . env/dev.env; set +a`（模板见 `env/.env.example`，真实值不进库）。
3. 启动顺序：srv-jdk17-boot3-guns-server（11100）。

## 前端

```bash
pnpm install
pnpm -C tpl-vue3-admin-guns dev
```

代理目标见 `tpl-vue3-admin-guns/vite.config.*`。

## 安全约定

仓库里只有占位值：口令统一 `admin123456`，地址统一 `127.0.0.1` / `localhost`。真实口令放本机 `env/*.env`（已 gitignore）。提交前跑：

```bash
node scripts/audit.mjs .
```

## 来源

源仓 `service-java/ruoyi-boom`；本仓由 `.agents/skills/tpl-repo` 导出，重新同步仍走该技能，不手工改目录名。

本仓基于 [stylefeng/guns](https://gitee.com/stylefeng/guns) 8.4.0（Apache License 2.0）拆分导出；Guns 源码头部的版权声明、根 LICENSE 与出处（https://gitee.com/stylefeng/guns）须保留。
