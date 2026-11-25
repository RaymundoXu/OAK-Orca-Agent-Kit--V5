# AGENTS.md — OAK V5 仓库

本仓库是 OAK（Orca Agent Kit）V5 的源文件。Owner 是 Raymond。Codex 在这里通常做两件事：

1. **安装或升级**：Raymond 说“安装 OAK V5”“按这个 repo 执行”“升级到最新版”时，按 `install/INSTALL.md` 从第 0 步开始逐步执行。
2. **维护规则**：Raymond 要求改规则时，修改本仓库的文件，开 PR 给他审；合并后重新运行 `install/install.sh --apply` 和 `install/verify.sh`。

## 先读什么
1. `README.md`：整体结构和文件地图。
2. `install/INSTALL.md`：安装步骤和硬性边界。
3. 需要理解规则时，读 `oak/OAK.md`。

## 安装时的硬性边界（摘要，完整版见 INSTALL.md）
- 不修改、不删除 `~/.config/orca-oak/`（V4，Beam Wallet 还在用）。
- 不停用、不修改 V4 的四个 Bot：product-director、qa-director、delivery-manager、engineering-director。
- 不改任何项目仓库的 AGENTS.md，除非 Raymond 对该项目明确说“切换到 V5”。
- 不删除任何 Bot 或文件夹，只暂停，删不删列给 Raymond 决定。
- 不改模型、账号、计费、权限设置，不新开付费服务，不重新登录。
- 界面操作写成清单给 Raymond，做完后由你读回验证。

## 维护规则
- 每条规则只写在一个文件里，位置见 README 的文件地图。新增规则前，先用 `oak/OAK.md` 第 2 节的六条原则检验。
- 每次修改都更新 `CHANGELOG.md` 和 `VERSION`：只改措辞，升修订号（5.0.1）；增删规则，升次版本号（5.1.0）；改变角色或流程，升主版本号（6.0.0）。
- 纯文档修改不需要试点。用户手册（`docs/USER_MANUAL.md`）要和规则保持一致，改规则时同步修改手册。
- 不往仓库里放凭据、真实业务数据、患者资料或 LOCAL.md 一类的本机记录。
