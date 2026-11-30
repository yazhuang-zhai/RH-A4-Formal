# RH-A4-Formal

黎曼猜想RH-A4等价重述的Lean 4形式化判例 · 亚庄

## 核心声明

本仓库包含黎曼猜想RH-A4等价重述的Lean 4形式化证明框架，基于亚庄CBQ全域统摄逻辑域范式构建。

## 文件结构

- `RH-A4.lean` — 主证明文件，包含RH-A4等价重述的形式化定义与证明
- `lakefile.lean` — Lake构建配置
- `lean-toolchain` — Lean工具链版本锁定

## 一键复现

```bash
git clone https://github.com/yazhuang-zhai/RH-A4-Formal.git
cd RH-A4-Formal
lake build
## 理论背景
本工作运用亚庄CBQ全域统摄逻辑域范式，将黎曼猜想转化为可形式化验证的代数结构问题。详细理论推导见Zenodo预印本。
## 权属声明
本仓库所有内容的知识产权归属于亚庄。未经书面许可，不得用于商业用途。
## 引用
若使用本工作，请引用：
亚庄. (2026). 黎曼猜想RH-A4等价重述的Lean 4形式化判例 [Computer software]. GitHub. https://github.com/yazhuang-zhai/RH-A4-Formal
