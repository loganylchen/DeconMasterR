# DeconMasterR TODO

## 🔴 高优先级（发布前必须完成）

### 1. 跑通测试验证
- [ ] 解决 Docker 构建中 R 包依赖问题（devtools/basilisk）
- [ ] 方案 A: 在宿主机装系统依赖后直接跑 `R CMD INSTALL` + `testthat::test_dir()`
- [ ] 方案 B: 用 `rocker/rstudio` 镜像分步构建（基础包 → basilisk → 测试）
- [ ] 方案 C: 多阶段 Docker 构建，先装依赖再 COPY 代码
- [ ] 目标：所有测试通过

### 2. 修复测试中可能的错误
- [ ] R 代码由 Claude Code 生成但从未运行验证，预计有语法/逻辑错误
- [ ] 逐个修复 test-core, test-cibersort, test-mcpcounter 等
- [ ] 确保 S3 类和方法签名一致

### 3. 补充包文件
- [ ] `man/` 目录 — roxygen2 生成文档
- [ ] `README.md` — 项目介绍、安装、快速开始
- [ ] `LICENSE` — MIT 许可证文件
- [ ] `.gitignore` — 忽略 Rbuildignore 之外的临时文件
- [ ] `vignettes/` — 教程（基本用法 + 方法对比 + AI 选择）

## 🟡 中优先级（增强功能）

### 4. 更多去卷积方法
- [ ] ImmuCellAI-2（24 种细胞类型，ML-based）
- [ ] TRUST4（TCR/BCR VDJ 分析）
- [ ] Scaden（深度学习，Python via basilisk）
- [ ] Cell2location（空间转录组，Python via basilisk）
- [ ] MuSiC（单细胞引导去卷积）
- [ ] BSEQ-sc（贝叶斯方法）
- [ ] TIMER（肿瘤免疫浸润）
- [ ] ABIS（自适应免疫信号）
- [ ] 目标：20+ 种方法

### 5. 核心功能增强
- [ ] 跨平台归一化（RNA-seq vs Microarray vs Spatial）
- [ ] 单细胞参考数据自动预处理
- [ ] 批次效应校正（ComBat/limma）
- [ ] 基因 ID 转换（Ensembl ↔ Gene Symbol ↔ Entrez）
- [ ] 并行化（BiocParallel 支持）

### 6. AI 自适应选择增强
- [ ] 真实 benchmarking 数据训练（TIC 数据集）
- [ ] SHAP 值解释推荐理由
- [ ] 交叉验证评估推荐准确性

### 7. 贝叶斯不确定性增强
- [ ] 更好的先验分布（基于方法性能）
- [ ] 可视化不确定性（forest plot, CI 热图）

## 🟢 低优先级（锦上添花）

### 8. 可视化增强
- [ ] Shiny 交互式 Web 界面
- [ ] Circos plot（细胞间关系）
- [ ] Sankey plot（方法对比流程）

### 9. 发布准备
- [ ] PyPI / Bioconductor 提交
- [ ] bioconda recipe
- [ ] Docker Hub 发布
- [ ] CI/CD（GitHub Actions）
- [ ] Zenodo DOI
- [ ] 论文预印本

### 10. 文档
- [ ] 方法原理说明文档
- [ ] API 参考
- [ ] FAQ
- [ ] 性能 benchmark 报告
