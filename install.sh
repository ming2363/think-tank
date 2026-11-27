#!/usr/bin/env bash
# 把 think-tank skill 安装到 Claude Code、Codex、Antigravity，三处都设为只能手动调用。
# 用法：
#   ./install.sh                 装到本机已安装的所有软件
#   ./install.sh claude codex    只装到指定软件（claude / codex / antigravity）
#   ./install.sh --uninstall     卸载（同样可以指定软件）
#   ./install.sh --version       显示版本号
# 已存在的旧版本会移到 ~/.think-tank-backups/ 下，不会直接删除。

set -euo pipefail

SKILL_NAME="think-tank"
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="$REPO_DIR/skill/$SKILL_NAME"
VERSION="$(tr -d '[:space:]' < "$REPO_DIR/VERSION" 2>/dev/null || echo unknown)"
BACKUP_ROOT="$HOME/.think-tank-backups"
STAMP="$(date +%Y%m%d-%H%M%S)"

# Antigravity 没有"禁止自动调用"的开关，只能靠 description 告诉模型不要自动启用
AGY_DESCRIPTION="description: 私人智囊团：五位顾问帮普通人推演人生中的重要选择。只在用户输入 /$SKILL_NAME 时启用；用户没有输入这个命令时一律不启用，即使用户在描述人生选择、表达纠结或点名其中某位人物。"

skills_dir() {
  case "$1" in
    claude)      echo "$HOME/.claude/skills" ;;
    codex)       echo "${CODEX_HOME:-$HOME/.codex}/skills" ;;
    antigravity) echo "$HOME/.gemini/config/skills" ;;
  esac
}

# 判断本机是否装了对应软件
app_present() {
  case "$1" in
    claude)      [ -d "$HOME/.claude" ] ;;
    codex)       [ -d "${CODEX_HOME:-$HOME/.codex}" ] ;;
    antigravity) [ -d "$HOME/.gemini/antigravity" ] || [ -d "$HOME/.gemini/config" ] ;;
  esac
}

# 把已有的版本移到备份目录（放在 skills 目录外，避免被当成第二个同名 skill 加载）
backup_existing() {
  local app="$1" target="$2"
  if [ -e "$target" ]; then
    mkdir -p "$BACKUP_ROOT"
    mv "$target" "$BACKUP_ROOT/$app-$STAMP"
    echo "  旧版本已移到 $BACKUP_ROOT/$app-$STAMP"
  fi
}

# 删除 SKILL.md 里只有 Claude Code 认识的开关
strip_claude_flag() {
  local f="$1/SKILL.md"
  awk '!/^disable-model-invocation:/' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
}

install_one() {
  local app="$1"
  local dir target
  dir="$(skills_dir "$app")"
  target="$dir/$SKILL_NAME"
  echo "[$app] 安装到 $target"
  mkdir -p "$dir"
  backup_existing "$app" "$target"
  cp -R "$SRC_DIR" "$target"

  case "$app" in
    claude)
      # Claude Code：SKILL.md 自带 disable-model-invocation: true；agents/ 是 Codex 专用
      rm -rf "$target/agents"
      ;;
    codex)
      # Codex：靠 agents/openai.yaml 里的 allow_implicit_invocation: false
      strip_claude_flag "$target"
      ;;
    antigravity)
      strip_claude_flag "$target"
      rm -rf "$target/agents"
      awk -v d="$AGY_DESCRIPTION" '!done && /^description:/ { print d; done=1; next } { print }' \
        "$target/SKILL.md" > "$target/SKILL.md.tmp" && mv "$target/SKILL.md.tmp" "$target/SKILL.md"
      ;;
  esac
  echo "  完成"
}

uninstall_one() {
  local app="$1" target
  target="$(skills_dir "$app")/$SKILL_NAME"
  if [ -e "$target" ]; then
    echo "[$app] 卸载 $target"
    backup_existing "$app" "$target"
  else
    echo "[$app] 没有安装，跳过"
  fi
}

main() {
  local mode="install" apps=()
  for arg in "$@"; do
    case "$arg" in
      --uninstall) mode="uninstall" ;;
      claude|codex|antigravity) apps+=("$arg") ;;
      -h|--help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
      -v|--version) echo "think-tank v$VERSION"; exit 0 ;;
      *) echo "未知参数：$arg（可用：claude codex antigravity --uninstall）" >&2; exit 1 ;;
    esac
  done

  local explicit=1
  if [ ${#apps[@]} -eq 0 ]; then
    apps=(claude codex antigravity)
    explicit=0
  fi

  [ -f "$SRC_DIR/SKILL.md" ] || { echo "找不到 $SRC_DIR/SKILL.md，请在仓库根目录运行" >&2; exit 1; }

  for app in "${apps[@]}"; do
    if [ "$mode" = "uninstall" ]; then
      uninstall_one "$app"
    elif [ $explicit -eq 1 ] || app_present "$app"; then
      install_one "$app"
    else
      echo "[$app] 本机没有检测到，跳过"
    fi
  done

  if [ "$mode" = "install" ]; then
    echo
    echo "已安装 think-tank v$VERSION"
    echo "调用方式：Claude Code 和 Antigravity 输入 /$SKILL_NAME，Codex 输入 \$$SKILL_NAME"
  fi
}

main "$@"
