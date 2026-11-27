# 📋 版本记录

本项目的所有重要变更都记录在这里。

- 格式参考 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)
- 版本号遵循 [语义化版本 SemVer](https://semver.org/lang/zh-CN/)：
  - **主版本**（X.0.0）：改变用法、需要用户重新适应，例如调用命令改名、顾问阵容大换
  - **次版本**（1.X.0）：新增功能，例如新的顾问能力、安装脚本的新选项
  - **修订版本**（1.0.X）：修正问题、调整文案或文档，不影响用法

每个版本的分类：✨ 新增 · 🔧 变更 · 🐛 修复 · 📝 文档 · 🗑️ 移除

---

## [未发布]

_暂无_

## [1.1.0] - 2026-11-28

### ✨ 新增

- 版本管理：新增 `VERSION` 文件、本版本记录，以及推送版本标签后自动创建 GitHub Release 的工作流
- `./install.sh --version` 显示当前版本，安装完成时也会显示安装的版本号

### 📝 文档

- README 顶部加入动画演示图（`assets/demo.svg`）：从输入 `/think-tank`、追问处境，到五位顾问依次发言、给出行动计划，循环播放
- README 加入版本徽章和「版本记录」入口
- 新增 `AGENTS.md` / `CLAUDE.md`，写明每次更新都要同步版本号和版本记录

## [1.0.2] - 2026-11-28

### 📝 文档

- README 全文加入图标
- README 加入 6 张图表：象限图（大事还是小事）、思维导图（会问清哪些情况）、时序图（一次完整对话）、饼图（推演篇幅构成）、柱状图（顾问引用用户条件的次数）、时间线（四周行动计划）

## [1.0.1] - 2026-11-28

### 📝 文档

- README 加入「说明与免责」：个人分享、模拟推演、AI 生成、不构成专业建议、后果自负、危机援助、示例虚构、不收集数据、安装脚本说明、商标
- 效果示例标注为虚构情境

## [1.0.0] - 2026-11-27

### ✨ 新增

- 私人智囊团 skill：乔布斯、芒格、巴菲特、曾国藩、王阳明五位顾问，按「掂量分量 → 问清处境 → 顾问发言 → 收拢」四步，帮普通人推演人生中的重要选择
- 一键安装脚本 `install.sh`：支持 Claude Code、Codex、Antigravity，三处都设为只能手动调用；支持卸载，旧版本自动备份
- MIT 许可证

[未发布]: https://github.com/ming2363/think-tank/compare/v1.1.0...HEAD
[1.1.0]: https://github.com/ming2363/think-tank/compare/v1.0.2...v1.1.0
[1.0.2]: https://github.com/ming2363/think-tank/compare/v1.0.1...v1.0.2
[1.0.1]: https://github.com/ming2363/think-tank/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/ming2363/think-tank/releases/tag/v1.0.0
