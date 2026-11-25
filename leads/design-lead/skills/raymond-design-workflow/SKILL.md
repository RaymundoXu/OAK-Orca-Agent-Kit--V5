---
name: raymond-design-workflow
description: "Raymond 的 UI/UX 设计总流程（总指挥）。任何新建或重做网站、App、后台、仪表盘、组件界面的任务，动手写前端代码之前先读这个 skill。它规定先找参考、再用 DESIGN.md 锁定风格、再出页面、最后截图验收和等反馈的顺序，并说明每一步调用哪个 skill。不用于纯后端、接口、无界面变化的代码整理，或改文案、调间距这类改法已经明确的小改动。"
---

# Raymond 的 UI/UX 设计流程

Raymond 不懂设计，也不会自己在 Figma 里拖图改稿。他的做法是挑一个好看的参考当底子，再在浏览器里看实时预览、给反馈，一轮轮微调。不要从零"自由发挥"。

## 审美原则

**唯一的硬原则：展示不是阅读。** 用户一眼就能看懂，信息分层，次要信息收起来，别堆字和数字。

**Raymond 喜欢过的东西（参考，不是限制）**：卡片式布局、叠卡或抽卡交互、点击展开、毛玻璃效果。这只是他目前见过、说得出来的偏好，不代表他只想要这些。如果别的交互或质感更适合这个产品，就大胆提出来，让他看过再决定。

**尽量避免**：AI 味的默认模板（千篇一律的左右分栏、渐变紫按钮、满屏 emoji、"SECTION 01" 这类标签）、信息塞满的表格墙。

风格一旦写进 DESIGN.md，所有页面都照它来，不要每个页面换一套。

## 流程

### 第 0 步：读现状
- 项目根目录有 `DESIGN.md` 就先读它，直接跳到第 3 步。
- 没有的话，从第 1 步开始。项目已有界面就先截图看现状。

### 第 1 步：找参考（Mobbin + Raymond 的截图）
Raymond 有 Mobbin Pro。Mobbin 收录了大量已上线 App 和网站的真实界面，是这一步的主要来源。

**接入**：Mobbin 是官方在线 MCP（`https://api.mobbin.com/mcp`），用 Mobbin 账号 OAuth 登录，不需要 API key。
- Codex CLI：`codex mcp add mobbin --url https://api.mobbin.com/mcp`，再跑 `codex mcp login mobbin`。
- 其他客户端见 https://docs.mobbin.com/mcp/clients/overview
- 当前环境没接 Mobbin，就提醒 Raymond 接上，或者请他发截图。不要假装参考过 Mobbin。

**怎么搜**
- `search_screens`：搜单个界面，例如 "clinic appointment booking screen"、"settings screen"。
- `search_flows`：搜完整的多步流程，例如注册引导、预约、付款。做 App 时优先用它看页面之间怎么衔接。
- `search_sections`：搜网站版块，例如 Pricing、Hero、Footer。做网站或落地页时用。
- App 用 `platform: ios`，网站和后台用 `platform: web`。
- 一次只描述一种界面，写清楚 App 类型；不要写 "modern"、"clean" 这种空泛的风格词。想看某个 App 就直接写它的名字（例如 "Fresha booking flow"）。
- 每次搜 5–10 个就够了，速率限制是每分钟 60 次。

**怎么用结果**
- 一定要看返回的图片本身，不要只看元数据。
- 挑 3–5 个最值得借鉴的，每个写一两句：借鉴它的什么（布局、交互、信息层级），附上 `mobbin_url` 链接。
- 要下载图片放进项目或文档时，用 `image_url` 的高清图并下载到本地，图片链接 30 天后会失效。
- 值得长期保留的参考，用 `create_collection` 建一个以项目命名的收藏夹（例如 "Siskin Workdock"），再用 `save_content` 存进去，下次直接用 `get_collection_contents` 取。
- 结果里如果有 `ai_usage_notice`，按原文展示给 Raymond。

**Raymond 的截图**：他发来的参考截图（他喜欢的 App 或网页）优先级最高，和 Mobbin 的结果一起用。

### 第 2 步：定风格，生成 DESIGN.md
- 用 **awesome-design-md**：从它的站点库里挑 2–3 个最贴合产品气质的参考（例如 Linear、Apple、Raycast）。其中至少 1 个要跳出 Raymond 已知的偏好，给他看一个他自己想不到的方向。
- 用 **oil-ui-pro** 的风格对比能力，把这 2–3 个方向做成同屏对比页，交给 Raymond 选。**在他选定之前，不要开始写正式页面。**
- 选定后，把那份 DESIGN.md 复制到项目根目录，按本 skill 附带的 `DESIGN-template.md` 补上"Raymond 偏好"一节，定下颜色、字体、间距、圆角、阴影/毛玻璃和组件状态。

### 第 3 步：出页面
- 用 **oil-ui-pro** 作为主力：负责布局、视觉层级、交互状态（hover、加载、空状态、报错）。
- 组件用 shadcn 打底：项目还没装就先跑 `npx shadcn@latest init`，有 shadcn MCP 就用它查找和添加组件。样式全部取自 DESIGN.md 的 token，不要写死颜色。
- 需要出彩的地方（登录页、空状态、加载、亮点交互）用 **lucian-uxui** 的元素，并改成 DESIGN.md 的配色。
- 只有做营销落地页、需要滚动动效时，才参考 **gpt-taste** 的动效写法。后台和工具类界面不要用它的重动效。

- **预览必须能点通**：交付的是可运行、可交互的原型，不是静态效果图。
  - 主要流程从头到尾都能点通，页面之间能真实跳转，不能有点了没反应的按钮或死链接。
  - 每个可点的元素都有反馈：按下、悬停、加载、成功或失败状态，以及页面转场。
  - 没有后端时用看起来真实的假数据（mock data）把页面填满，并在交付时说明哪些是假数据。
  - App 项目默认给手机尺寸的预览。用 Expo（React Native）做的，同时给 Expo Go 二维码，让 Raymond 在自己手机上真机试。推送、相机、震动这类浏览器试不了的功能，交付时说明需要真机测。

### 第 4 步：截图自查
- 启动本地预览，桌面和手机两个宽度各截一张图，自己先看。
- 把主要流程自己从头点一遍，确认没有点不动的按钮、跳错的页面和缺失的状态。
- 用 **redesign-existing-projects** 的检查思路挑 AI 味和不一致的地方，对照 DESIGN.md 和上面的审美原则修一遍。
- 环境里有 **ui-ux-pro-max** 的话，可以用它补查可访问性、对比度和响应式。

### 第 5 步：交给 Raymond，等反馈
- 给他：预览链接或截图，加上三五句话说明改了什么、为什么。不要发长篇设计说明。
- 按他的反馈改，每轮只改他点到的地方。他说"定了"之后，把新确定的规则补回 DESIGN.md，下一个页面沿用。

## 各 skill 的分工（不要重叠）

| Skill | 角色 |
|---|---|
| oil-ui-pro | 主力：风格对比、出页面、打磨交互 |
| awesome-design-md | 提供参考风格，生成 DESIGN.md |
| redesign-existing-projects | 自查 AI 味，重做旧界面 |
| shadcn | 基础组件打底 |
| lucian-uxui | 亮点交互元素 |
| gpt-taste | 只在落地页动效时参考 |
| ui-ux-pro-max | 可选：可访问性和响应式补查 |
| Mobbin（MCP）+ Raymond 的截图 | 找真实 App 的界面和完整流程，存进项目收藏夹 |

某个 skill 在当前环境里找不到，就跳过它对应的部分，并在交付时说明，不要自己编一套替代。