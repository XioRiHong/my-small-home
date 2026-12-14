# my-small-home

一些小模块的存放处。

## 模块列表

| 模块 | 版本 | 说明 |
| --- | --- | --- |
| [thermal_unlock](thermal_unlock/) | 1.0 | 温度墙解除（110℃ 兜底）：把 CPU 频率顶回满频，解除 cpufreq 降频/停核 |

## 安装

1. 下载 [thermal_unlock-v1.0.zip](https://github.com/XioRiHong/my-small-home/releases/download/v1.0/thermal_unlock-v1.0.zip)（或仓库里的 [dist/thermal_unlock-v1.0.zip](dist/thermal_unlock-v1.0.zip)）
2. 用 Magisk / KernelSU / APatch 刷入（需要 root）
3. 重启生效

> 刷机有风险，模块会放宽温度限制，可能增加发热和耗电，请自行评估、注意散热。超 110℃ 时模块会自动把控制权交还给系统。
