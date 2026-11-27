# 仓库规则

## 每次更新都要记录版本

任何会推送到 GitHub 的改动（包括只改 README），提交前都要完成：

1. **定版本号**：按 [SemVer](https://semver.org/lang/zh-CN/) 判断：
   - 主版本：改变用法，例如调用命令改名、顾问阵容大换
   - 次版本：新增功能，例如新增安装选项、新增顾问能力
   - 修订版本：修正问题、调整文案或文档
2. **改 `VERSION`**：写入新版本号。
3. **写 `CHANGELOG.md`**：在 `## [未发布]` 下方新增 `## [x.y.z] - YYYY-MM-DD`，按 ✨ 新增 / 🔧 变更 / 🐛 修复 / 📝 文档 / 🗑️ 移除 分类，写清楚这次改了什么；同时更新文件末尾的版本对比链接。
4. **提交**：提交信息用中文，开头带版本号，例如 `v1.2.0：新增……`。
5. **打标签并推送**：`git tag -a vX.Y.Z -m "vX.Y.Z"`，然后 `git push origin main --follow-tags`。推送标签后，GitHub Actions 会自动用 CHANGELOG 中这一版的内容创建 Release。

## 其他约定

- `skill/think-tank/` 下的文字都是原创，不要从其他仓库复制句子。
- 改了 `skill/` 或 `install.sh`，提交前先用 `./install.sh` 在本机重装，并实际调用一次 `/think-tank` 验证。
- README 中的图表数据必须来自真实统计，不编造数字。
