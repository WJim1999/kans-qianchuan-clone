# kans-qianchuan-clone

面向韩束（金蛮腰 / 水光膜）巨量千川编导的 **五合一总控编排 Skill（Meta-Skill Orchestrator）**。

本仓库**不是**另起炉灶的简陋重写版，而是一个**真正调用并串联 5 大成熟开源上游 Skill 原版知识库、模板与校验脚本**的总控入口，并叠加了韩束产品卡与千川美妆审核合规层。

## 五合一真实调用架构

```text
Step 0  自动检测/拉取全部上游 Skill（scripts/install_upstreams.sh）+ 加载韩束产品卡与合规红线
   ↓
Step 1  [qianchuan-material-breakdown]   千川素材 7 模块拆解（前3秒/转化任务/卖点证据）
   ↓
Step 2  [xiaoma-video-duplicate]         商品适配闸门(A/B/C/D) + 1:1 复刻资产合同与三视图锁定
   ↓
Step 3  [ecom-video-seedance-prompt]     S-A-C-S-C 带货分镜翻译 + 可选关键帧对照 HTML 报告
   ↓
Step 4  [seedance-shot-design + seedance2-skill]  即梦/Seedance 2.0 & 2.5 导演级提示词 + validate_prompt.py 自动质检
   ↓
Step 5  [video-prompting]                多模型切换（Veo 3/Wan 2.2/MiniMax H3/LTX）& 人物设定表
```

### 集成的上游开源仓库致谢

| 环节 | 上游仓库 | 协议 | 核心作用 |
| :--- | :--- | :--- | :--- |
| #1 千川拉片 | [`bianzigege/qianchuan-material-breakdown-skill`](https://github.com/bianzigege/qianchuan-material-breakdown-skill) | 未声明 | 7 模块千川素材结构拆解、转化任务分段与卖点证据 |
| #2 1:1 复刻合同 | [`crawfordxx/xiaoma-video-duplicate`](https://github.com/crawfordxx/xiaoma-video-duplicate) | MIT | 商品 A/B/C/D 适配闸门、资产三视图与不可变商品合同 |
| #3 带货分镜翻译 | [`liangdabiao/ecom-video-seedance-prompt`](https://github.com/liangdabiao/ecom-video-seedance-prompt) | 未声明 | S-A-C-S-C 编导规则、付费/自然流分镜与 HTML 关键帧对照 |
| #4 Seedance 2.5 导演 | [`woodfantasy/Seedance-ShotDesign-Skills`](https://github.com/woodfantasy/Seedance-ShotDesign-Skills) | MIT-0 | Seedance 2.5 全模式路由、规格限制与 `validate_prompt.py` 自动质检 |
| #4 辅 Seedance 2.0 | [`dexhunter/seedance2-skill`](https://github.com/dexhunter/seedance2-skill) | MIT | Seedance 2.0 中文 `@引用` 与提示词指南 |
| #5 多模型提示词 | [`Square-Zero-Labs/video-prompting-skill`](https://github.com/Square-Zero-Labs/video-prompting-skill) | Apache-2.0 | Veo 3 / Wan 2.2 / MiniMax H3 / LTX-2.5 与人物设定表工作流 |

> 说明：本仓库不重新分发上游源码，安装后通过 `scripts/install_upstreams.sh` 直接从官方 GitHub 拉取原版仓库到你的本地 Skills 目录。

## 安装方式

### 方式 A：CLI 一键安装（推荐，兼容 Codex / Claude Code / Cursor）
```bash
npx skills add WJim1999/kans-qianchuan-clone
```

### 方式 B：直接让你的 Agent 安装
把这句话发给 Codex / Claude Code：
> 帮我安装这个 GitHub Skill：`https://github.com/WJim1999/kans-qianchuan-clone`

### 方式 C：手动克隆
```bash
# Codex
git clone https://github.com/WJim1999/kans-qianchuan-clone.git ~/.agents/skills/kans-qianchuan-clone

# 可选：提前拉齐 5 个上游成熟 Skill（不提前跑也没关系，首次对话时 Agent 会自动触发）
bash ~/.agents/skills/kans-qianchuan-clone/scripts/install_upstreams.sh
```

以后想把全部上游 Skill 一起更新到最新版：
```bash
bash ~/.agents/skills/kans-qianchuan-clone/scripts/install_upstreams.sh --update
```

> 可选依赖：
> - 本地 `.mp4/.mov` 自动抽帧：macOS 运行 `brew install ffmpeg`
> - 想直接跑 `ecom-video-seedance-prompt` 的关键帧对照 HTML 自动生成脚本：配置环境变量 `DEEPSEEK_API_KEY`（未配置时 Agent 会直接读取其原版规则文档完成同等编导拆解）。

## 使用示例

安装并重启会话后，在 Codex 中直接输入：
> `$kans-qianchuan-clone` 用**金蛮腰**复刻这个对标视频 `/path/to/ref.mp4`，参考图：`图1`达人 `/path/to/model.png`，`图2`产品 `/path/to/product.png`，按千川付费强转化节奏出即梦 Seedance 2.5 提示词并跑上游质检。

切换模型或先做一致人物设定表：
> 基于同一组分镜，调用 `video-prompting` 转成 **Veo 3** / **Wan 2.2** 提示词，或者先生成达人 **Character Sheet** 提示词。

## 自定义韩束业务层
编辑以下文件即可维护最新 SKU 视觉特征、备案卖点与千川合规红线：
- `references/product-jinmanyao.md`
- `references/product-shuiguangmo.md`
- `references/qianchuan-compliance.md`
- `references/model-syntax.md`（仅作上游不可用/未覆盖模型时的离线兜底）
