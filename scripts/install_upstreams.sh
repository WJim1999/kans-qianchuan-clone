#!/usr/bin/env bash
set -euo pipefail

SKILLS_ROOT="${SKILLS_ROOT:-$HOME/.agents/skills}"
UPDATE=0

for arg in "$@"; do
  case "$arg" in
    --update)
      UPDATE=1
      ;;
    -h|--help)
      echo "Usage: SKILLS_ROOT=~/.agents/skills bash scripts/install_upstreams.sh [--update]"
      exit 0
      ;;
    *)
      echo "Unknown argument: $arg" >&2
      exit 1
      ;;
  esac
done

mkdir -p "$SKILLS_ROOT"

clone_or_update() {
  local name="$1"
  local repo_url="$2"
  local dest="$SKILLS_ROOT/$name"

  if [ -d "$dest/.git" ]; then
    if [ "$UPDATE" -eq 1 ]; then
      echo "[UPDATE] $name ..."
      git -C "$dest" pull --ff-only
    else
      echo "[SKIP]   $name (already exists at $dest)"
    fi
  elif [ -e "$dest" ]; then
    echo "[WARN]   $name exists at $dest but is not a git repo; skipping clone"
  else
    echo "[CLONE]  $name <- $repo_url"
    git clone --depth 1 "$repo_url" "$dest"
  fi
}

# 安装 6 个上游开源成熟 Skill 仓库（其中 video-prompting 为子目录软链）
clone_or_update "qianchuan-material-breakdown" "https://github.com/bianzigege/qianchuan-material-breakdown-skill.git"
clone_or_update "xiaoma-video-duplicate"       "https://github.com/crawfordxx/xiaoma-video-duplicate.git"
clone_or_update "ecom-video-seedance-prompt"   "https://github.com/liangdabiao/ecom-video-seedance-prompt.git"
clone_or_update "seedance-shot-design"         "https://github.com/woodfantasy/Seedance-ShotDesign-Skills.git"
clone_or_update "seedance2-skill"              "https://github.com/dexhunter/seedance2-skill.git"
clone_or_update "video-prompting-repo"         "https://github.com/Square-Zero-Labs/video-prompting-skill.git"

# 将 Square-Zero-Labs 仓库内的 video-prompting/ 子目录软链到 SKILL 根目录
if [ -d "$SKILLS_ROOT/video-prompting-repo/video-prompting" ]; then
  ln -sfn "$SKILLS_ROOT/video-prompting-repo/video-prompting" "$SKILLS_ROOT/video-prompting"
  echo "[LINK]   video-prompting -> video-prompting-repo/video-prompting"
fi

# 使用默认路径且本机存在 Codex 目录时，补建 ~/.codex/skills 兼容软链
if [ "$SKILLS_ROOT" = "$HOME/.agents/skills" ] && [ -d "$HOME/.codex" ]; then
  mkdir -p "$HOME/.codex/skills"
  for s in \
    qianchuan-material-breakdown \
    xiaoma-video-duplicate \
    ecom-video-seedance-prompt \
    seedance-shot-design \
    seedance2-skill \
    video-prompting; do
    if [ -e "$SKILLS_ROOT/$s" ]; then
      ln -sfn "$SKILLS_ROOT/$s" "$HOME/.codex/skills/$s"
    fi
  done
  echo "[COMPAT] Linked upstream skills into $HOME/.codex/skills"
fi

echo ""
echo "=== Verifying upstream entry files ==="
REQUIRED_FILES=(
  "qianchuan-material-breakdown/SKILL.md"
  "qianchuan-material-breakdown/prompts/overview_prompt.md"
  "qianchuan-material-breakdown/prompts/scene_prompt.md"
  "qianchuan-material-breakdown/prompts/structure_prompt.md"
  "qianchuan-material-breakdown/scripts/analyze_video.py"
  "xiaoma-video-duplicate/SKILL.md"
  "xiaoma-video-duplicate/references/applicability-research.md"
  "xiaoma-video-duplicate/references/workflow-contracts.md"
  "ecom-video-seedance-prompt/SKILL.md"
  "ecom-video-seedance-prompt/references/seedance-knowledge.md"
  "ecom-video-seedance-prompt/references/storyboard-schema.md"
  "ecom-video-seedance-prompt/scripts/analyze.py"
  "ecom-video-seedance-prompt/scripts/replicate.py"
  "seedance-shot-design/SKILL.md"
  "seedance-shot-design/references/seedance-specs.md"
  "seedance-shot-design/references/workflow-router.md"
  "seedance-shot-design/references/multimodal-references.md"
  "seedance-shot-design/references/prompt-contracts.md"
  "seedance-shot-design/references/cinematography.md"
  "seedance-shot-design/scripts/validate_prompt.py"
  "seedance2-skill/zh/SKILL.md"
  "video-prompting/SKILL.md"
  "video-prompting/references/workflows/character-sheets.md"
)

MISSING=0
for rel in "${REQUIRED_FILES[@]}"; do
  if [ -f "$SKILLS_ROOT/$rel" ]; then
    echo "  [OK]      $rel"
  else
    echo "  [MISSING] $rel" >&2
    MISSING=1
  fi
done

if [ "$MISSING" -ne 0 ]; then
  echo ""
  echo "❌ 部分上游关键文件缺失，请检查网络或仓库路径。" >&2
  exit 1
fi

echo ""
echo "✅ 全部 5 大上游开源 Skill（含 seedance2-skill）校验通过：$SKILLS_ROOT"
