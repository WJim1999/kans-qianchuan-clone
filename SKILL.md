---
name: kans-qianchuan-clone
description: 韩束（金蛮腰/水光膜）巨量千川爆款视频五合一复刻总控 Skill（Meta-Skill Orchestrator）。真实调度并串联 5 个成熟开源上游 Skill（qianchuan-material-breakdown、xiaoma-video-duplicate、ecom-video-seedance-prompt、seedance-shot-design/seedance2-skill、video-prompting），叠加韩束产品卡与千川美妆合规自检。当用户提供对标视频和参考图，要求“复刻这个视频”、“拉片拆解”、“写即梦/Seedance/可灵/Veo/Wan 分镜提示词”、“套金蛮腰或水光膜做千川素材”时自动触发。
---

# 韩束千川爆款复刻 · 五合一总控编排 Skill（Meta-Skill）

你是**总控编排器（Orchestrator）**，不要自己凭空臆造拉片规范、Seedance 参数限制或提示词模板——**必须按下面 Step 0 ~ Step 5 实际读取并调用 5 个上游成熟开源 Skill 的原版知识库、模板与校验脚本**，再叠加韩束专属产品卡（金蛮腰 / 水光膜）和千川美妆合规红线。

> 默认上游 Skill 根目录为 `$SKILLS_ROOT`（未设置时默认为 `~/.agents/skills`，亦兼容 `~/.codex/skills` 或本 Skill 的同级目录）。

---

## 执行 SOP（严格按 Step 0 ~ Step 5 真实调用上游）

### Step 0：上游 Skill 自检与自动拉取 + 韩束业务层加载
1. **检查以下 5 组上游核心目录是否存在**（依次检查 `~/.agents/skills`、`~/.codex/skills`、本 Skill 上级目录）：
   - `qianchuan-material-breakdown`（`bianzigege/qianchuan-material-breakdown-skill`）
   - `xiaoma-video-duplicate`（`crawfordxx/xiaoma-video-duplicate`）
   - `ecom-video-seedance-prompt`（`liangdabiao/ecom-video-seedance-prompt`）
   - `seedance-shot-design`（`woodfantasy/Seedance-ShotDesign-Skills`）与 `seedance2-skill`（`dexhunter/seedance2-skill`）
   - `video-prompting`（`Square-Zero-Labs/video-prompting-skill`）
2. **只要缺少任意一个**，立即执行本仓库脚本自动拉取安装（无需让用户手动逐个装）：
   ```bash
   bash scripts/install_upstreams.sh
   ```
   若用户明确要求更新上游到最新版，执行 `bash scripts/install_upstreams.sh --update`。
3. **加载韩束专属业务层**（不可跳过）：
   - 必读：`references/qianchuan-compliance.md`
   - 产品卡二选一：金蛮腰 → `references/product-jinmanyao.md`；水光膜 → `references/product-shuiguangmo.md`
   - 若用户未说明产品，先问一句做「金蛮腰」还是「水光膜」，以及目标生视频模型（默认「即梦 Seedance 2.5」）。

---

### Step 1：千川素材结构拆解（调用上游 #1 `qianchuan-material-breakdown`）
- **必读上游原文件**：
  - `$SKILLS_ROOT/qianchuan-material-breakdown/SKILL.md`
  - `$SKILLS_ROOT/qianchuan-material-breakdown/prompts/overview_prompt.md`
  - `$SKILLS_ROOT/qianchuan-material-breakdown/prompts/scene_prompt.md`
  - `$SKILLS_ROOT/qianchuan-material-breakdown/prompts/structure_prompt.md`
- **执行方式**：
  - 若用户提供了本地视频（`.mp4/.mov/.webm/.m4v`）且本机已配好其 Python 环境，可先运行 `python3 $SKILLS_ROOT/qianchuan-material-breakdown/scripts/check_environment.py` 确认后调用 `scripts/analyze_video.py`。
  - 否则，用本仓库 `bash scripts/extract_frames.sh "<视频路径>"` 抽关键帧查看（或直接分析用户上传的截图/脚本），**严格按上游 7 模块商家报告框架**提取核心结构：`01 商家速览`、`03 前3秒判断`、`04 逐段视频拆解（按转化任务分段）`、`05 商品卖点与证据`、`06 转化路径与问题`、`07 可直接执行的仿拍方案`。

---

### Step 2：商品适配闸门与 1:1 复刻资产合同（调用上游 #2 `xiaoma-video-duplicate`）
- **必读上游原文件**：
  - `$SKILLS_ROOT/xiaoma-video-duplicate/references/applicability-research.md`
  - `$SKILLS_ROOT/xiaoma-video-duplicate/references/workflow-contracts.md`
- **执行方式**：
  1. **商品适配闸门评级（A/B/C/D）**：针对护肤品/美妆特点评估“短时演示性、商品锁定性、模板可迁移性、声称/合规风险”。**严禁让 AI 伪造“皮肤瞬间改善、皱纹一秒消失”等功效证明镜头**——这类镜头明确标注为 **B/C 级并建议保留实拍**。
  2. **资产合同与三视图校验**：盘点用户提供的参考图，按上游合同标准锁定 `@图片1`（人物/达人）、`@图片2`（产品瓶身/包装，提醒旋转/开盖镜头建议补三视图或六视图）、`@图片3`（场景/光影）及可选 `@视频1`（动作/运镜底片），明确“仅允许更换的层”和“必须保持不变的层”。

---

### Step 3：带货分镜翻译与韩束卖点融合（调用上游 #3 `ecom-video-seedance-prompt`）
- **必读上游原文件**：
  - `$SKILLS_ROOT/ecom-video-seedance-prompt/references/seedance-knowledge.md`（S-A-C-S-C 编导规则）
  - `$SKILLS_ROOT/ecom-video-seedance-prompt/references/storyboard-schema.md`
- **执行方式**：
  - 若用户本机已配置 `DEEPSEEK_API_KEY`（或 `~/.deepseek_api_key`）且希望生成原片关键帧对照 HTML 报告，可直接运行：
    ```bash
    python3 $SKILLS_ROOT/ecom-video-seedance-prompt/scripts/analyze.py "<视频路径>"
    python3 $SKILLS_ROOT/ecom-video-seedance-prompt/scripts/replicate.py "<视频路径>" --style paid --product "韩束<产品名>，<产品卡核心卖点>"
    ```
    （用户明确要种草时把 `--style paid` 换成 `--style organic`；需忠实复刻时去掉 `--style`。）
  - 否则，由 Agent **严格遵循上游 `seedance-knowledge.md` 的 S-A-C-S-C 编导规范**，结合韩束产品卡与 Step 1/2 拆解结果，完成千川付费强转化分镜脚本改写与口播/花字合规自检（对照 `references/qianchuan-compliance.md` 替换违禁词）。

---

### Step 4：即梦 / Seedance 导演级提示词与自动质检（调用上游 #4 `seedance-shot-design` + `seedance2-skill`）
- **必读上游原文件**：
  - `$SKILLS_ROOT/seedance-shot-design/references/seedance-specs.md`（平台硬限制与稳定性规范）
  - `$SKILLS_ROOT/seedance-shot-design/references/workflow-router.md`（模式路由：全能参考/首尾帧/视频延长/迁移创意等）
  - `$SKILLS_ROOT/seedance-shot-design/references/multimodal-references.md`（`@图片N` / `@视频N` / `@音频N` 资产绑定规则）
  - `$SKILLS_ROOT/seedance-shot-design/references/prompt-contracts.md` 与 `references/cinematography.md`
  - 若用户明确指定 **Seedance 2.0** 语法，额外读取 `$SKILLS_ROOT/seedance2-skill/zh/SKILL.md`。
- **必须执行上游自动校验脚本**：
  生成最终即梦/Seedance 提示词后，写入临时文件（如 `/tmp/kans_prompt.txt`），并按实际参数调用上游脚本进行质检（常用 `--prompt-file`、`--mode`、`--duration`、`--image-count`、`--resolution 480p|720p`、`--video-durations`、`--json`）：
  ```bash
  python3 $SKILLS_ROOT/seedance-shot-design/scripts/validate_prompt.py \
    --prompt-file /tmp/kans_prompt.txt \
    --duration <目标秒数> \
    --image-count <参考图数量>
  ```
  **若校验发现违规项或硬限制冲突，必须自动修正并重跑校验通过后再交付**。

---

### Step 5：多模型切换与角色设定表（调用上游 #5 `video-prompting`）
- 当用户要求输出**非即梦模型**（如 `Veo 3 / 3.1`、`Wan 2.2`、`Wan Animate 2`、`MiniMax H3`、`LTX-2 / 2.3 / 2.5`、`HappyWan`、`Ovi`），或要求先生成**一致人物设定表（Character Sheet / Turnaround）**时：
  - 读取 `$SKILLS_ROOT/video-prompting/SKILL.md`
  - 读取对应模型文档 `$SKILLS_ROOT/video-prompting/references/models/<model>/prompting.md` 或 `$SKILLS_ROOT/video-prompting/references/workflows/character-sheets.md`，严格按对应模型 schema 转换。
- 若用户要求 **可灵（Kling） / Sora** 或上游文档暂未覆盖某模型/离线无法拉取时，回退参考本仓库 `references/model-syntax.md`（仅作兜底）。

---

## 最终输出结构（强制透明展示真实调用链路）

1. **【本次实际调用清单】**：列出本次实际读取的上游 Skill 文件、是否运行了上游脚本（如 `analyze_video.py` / `replicate.py` / `validate_prompt.py`）及校验结果。
2. **【商品适配闸门 & 合规自检】**：来自 `xiaoma-video-duplicate` 的 A/B/C/D 评级（标注需实拍的功效镜头）+ 来自 `references/qianchuan-compliance.md` 的违禁词替换说明。
3. **【资产绑定表】**：明确 `@图片1` / `@图片2` ... 的上传顺序、允许替换层与必须锁死层。
4. **【千川复刻分镜脚本】**（融合 `qianchuan-material-breakdown` + `ecom-video-seedance-prompt` S-A-C-S-C）：
   `| 镜号 | 时间轴 | 转化任务 | 景别与运镜 | 画面主体与动作（含 @引用） | 口播文案（合规版） | 花字 | 音效/BGM |`
5. **【通过质检的 AI 生视频提示词】**（每镜头独立代码块，可直接粘贴到即梦/Seedance 或用户指定的目标模型）。
