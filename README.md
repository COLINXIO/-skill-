# 🎬 AIGC Storyboard Pipeline · 短剧分镜五阶段 Skills

> 基于 [Claude Code](https://github.com/anthropics/claude-code) 的 AIGC 短剧分镜流水线 Skill 套件。
> 5 个独立 skill，按顺序串联即可把 **剧本 + 人物小传** 转化为 **专业级高级分镜表**（含景别 / 角度 / 运镜 / 景深 / 视点 / 九宫格构图 / 时长预估）。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill-orange)](https://github.com/anthropics/claude-code)

---

## 🎯 五阶段流水线

```
┌─────────────┐   ┌─────────────┐   ┌─────────────┐   ┌─────────────┐   ┌──────────────────┐
│ ① 剧本分幕  │ → │ ② 人物表演  │ → │ ③ 动作分镜  │ → │ ④ 中级分镜表│ → │ ⑤ 高级分镜-无轴线│
└─────────────┘   └─────────────┘   └─────────────┘   └─────────────┘   └──────────────────┘
       ▼                ▼                ▼                ▼                    ▼
  情绪划分幕次     微表情/肢体语言    S值量化动作分镜    姿态/道具连续性     专业景别/运镜补充
  空镜独立成幕     输出文本H        独立或组合判定    过渡描述插入       极致画面描述+九宫格
```

每个 skill 独立可调用，前一阶段的输出文件即下一阶段的输入文件，便于断点续跑、单阶段调试与替换。

---

## 📦 包含的 5 个 Skill

| Skill | 输入 → 输出 | 核心能力 |
|------|------------|---------|
| **剧本分幕** | 剧本 → 分幕文件 | 按情绪划分幕次，空镜独立成幕，绝不在台词中间分幕 |
| **人物表演** | 分幕 + 人物小传 → 文本H | 逐幕角色微表情/肢体语言分析，跨幕预测与修正 |
| **动作分镜** | 文本H → 初级分镜表 | S值量化评分，判定独立成镜/组合成镜，标注镜头类型 |
| **中级分镜表** | 初级分镜表 → 中级分镜表 | 跨镜头/跨幕的姿态-道具-视线连续性审查与过渡补充 |
| **高级分镜-无轴线** | 中级分镜表 → 高级分镜JSON | 景别/角度/运镜/景深/视点 + 九宫格构图扩写 + 时长预估 |

---

## 🚀 快速开始

### 前置条件

- 已安装 [Claude Code](https://github.com/anthropics/claude-code) CLI
- 你的系统上有 `~/.claude/skills/` 目录（首次启动 Claude Code 后自动创建）

### 安装

#### macOS / Linux

```bash
git clone https://github.com/COLINXIO/aigc-storyboard-pipeline-SKILL.git
cd aigc-storyboard-pipeline-SKILL
bash install.sh
```

#### Windows (PowerShell)

```powershell
git clone https://github.com/COLINXIO/aigc-storyboard-pipeline-SKILL.git
cd aigc-storyboard-pipeline-SKILL
pwsh ./install.ps1
```

#### 手动安装

把 `skills/` 下的 5 个目录全部复制到 `~/.claude/skills/`：

```bash
cp -r skills/* ~/.claude/skills/
```

> 安装位置自定义：`bash install.sh /path/to/your/skills`

### 使用：按顺序调用

在 Claude Code 中按下面顺序依次执行（前一阶段输出 → 下一阶段输入）：

```
/剧本分幕                   ← 输入剧本
/人物表演                   ← 输入分幕结果 + 人物小传
/动作分镜                   ← 输入人物表演的文本H
/中级分镜表                 ← 输入初级分镜表
/高级分镜-无轴线            ← 输入中级分镜表，得到最终高级分镜JSON
```

> 💡 人物小传应包含：年龄、性格、人种、作风、身体特征、社会身份等。

---

## 📐 项目结构

```
.
├── skills/
│   ├── 剧本分幕/
│   │   └── SKILL.md
│   ├── 人物表演/
│   │   └── SKILL.md
│   ├── 动作分镜/
│   │   └── SKILL.md
│   ├── 中级分镜表/
│   │   └── SKILL.md
│   └── 高级分镜-无轴线/
│       └── SKILL.md
├── docs/
│   └── 分镜知识参考手册.md   ← 22 节专业分镜知识手册（景别/轴线/运镜/构图等）
├── install.sh             ← macOS/Linux 安装脚本
├── install.ps1            ← Windows 安装脚本
├── LICENSE                ← MIT
└── README.md
```

---

## 📚 分镜知识参考手册

[`docs/分镜知识参考手册.md`](./docs/分镜知识参考手册.md) 整合了 22 节专业分镜知识，可作为各阶段 skill 的理论依据，也可独立查阅：

1. 景别体系 / 轴线规则（180度法则）/ 运镜手法 / 正反打与对话场景
2. 视角与视点 / 蒙太奇 / 景深与对焦 / 电影感营造 / 构图法则
3. 人物出场与角色表现 / 特定场景拍摄模板 / 动作-恐怖-悬疑场景
4. 剪辑转场与镜头衔接 / 分镜易错点 / 影视术语速查
5. 电影标点系统 / 运动镜头规则 / 景深层次与焦点控制
6. 角色距离与情感关系 / AIGC 短剧特化规则 / 双人画面静止角色描写规则

---

## 🎨 输出特色

- **按情绪划分幕次**：不在台词中间分幕，空镜独立成幕
- **角色驱动表演**：基于人物小传的微表情 + 肢体语言细节
- **S值量化分镜**：综合评估动作幅度、时间特性、信息密度
- **连续性审查**：跨幕检测姿态/道具/视线的不连续，自动插入过渡
- **专业景别运镜**：覆盖景别、运镜、视角、蒙太奇、景深、构图
- **极致画面描述**：让盲人也能理解画面内容
- **九宫格构图标注**：精确到画面元素位置
- **时长预估**：台词按逗号拆分到对应镜头，估算每镜时长

---

## 📝 License

[MIT](./LICENSE) © 2026 COLINXIO

---

## 🙋 致谢

- 基于 [Anthropic Claude Code](https://github.com/anthropics/claude-code) 的 Skill 系统
- 受经典电影分镜理论启发
