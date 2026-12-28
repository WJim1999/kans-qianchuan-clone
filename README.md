# kans-qianchuan-clone

面向美妆/护肤巨量千川编导的 **五合一 AI 视频复刻 Agent Skill**（内置韩束金蛮腰 / 水光膜产品卡模板与千川美妆合规自检）。

融合了以下工作流能力：
1. **千川素材拉片**：本地视频自动抽帧、前 3 秒钩子诊断、硬切点节奏拆解
2. **1:1 资产锁定复刻**：锁定原片切点与运镜，将人物/产品/场景精准替换为你上传的参考图
3. **千川付费强转化脚本**：自动适配千川强转化/自然流种草节奏 + 美妆合规红线自检
4. **即梦 / Seedance 2.0 & 2.5 提示词**：原生 `@图片X` / `@视频X` 多模态绑定语法与防畸变约束
5. **多模型语法路由**：一键切换输出可灵（Kling）/ Sora / Veo / Wan 提示词

## 一键安装

### 方式 A：使用 `skills` CLI（推荐，自动适配 Codex / Claude Code / Cursor）
```bash
npx skills add WJim1999/kans-qianchuan-clone
```

### 方式 B：直接让你的 Agent 安装
把下面这句话发给 Codex / Claude Code：
> 帮我安装这个 GitHub Skill：`https://github.com/WJim1999/kans-qianchuan-clone`

### 方式 C：手动克隆到 Codex / Claude Code 全局目录
```bash
# Codex
git clone https://github.com/WJim1999/kans-qianchuan-clone.git ~/.agents/skills/kans-qianchuan-clone

# Claude Code
git clone https://github.com/WJim1999/kans-qianchuan-clone.git ~/.claude/skills/kans-qianchuan-clone
```

> 可选依赖（支持直接解析本地 `.mp4/.mov` 视频抽帧）：macOS 运行 `brew install ffmpeg`。

## 使用示例

安装并重启会话后，在 Codex 中直接输入：
> `$kans-qianchuan-clone` 用**金蛮腰**复刻这个对标视频 `/path/to/ref.mp4`，参考图：`图1`达人 `/path/to/model.png`，`图2`产品 `/path/to/product.png`，出即梦 Seedance 提示词。

## 自定义你的产品卡
编辑以下文件即可替换为你当前主推 SKU 的外观细节、备案卖点与当期机制：
- `references/product-jinmanyao.md`
- `references/product-shuiguangmo.md`
- `references/qianchuan-compliance.md`
