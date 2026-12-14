# thermal_unlock（温度墙解除）

Magisk / KernelSU / APatch 模块，解除 cpufreq 冷却设备的降频/停核，把 CPU 各频率策略组的 `scaling_max_freq` 顶回 `cpuinfo_max_freq`。

## 行为

- `service.sh` 后台每 2 秒检查一次：
  - 把各 `policy*/scaling_max_freq` 写回 `cpuinfo_max_freq`；
  - 把 `cpub*` / `cpufreq-*` / `cpu-hotplug*` / `pause-cpu*` / `thermal-pause-*` / `cpuss-*` 类 cooling device 的 `cur_state` 归零；
  - 最热热敏传感器（`/sys/class/thermal/thermal_zone*/temp`）超过 110℃ 时停止干预，把控制权交还系统。
- 日志写在模块目录的 `log.txt`，超过 300 KB 自动清空。
- 在模块目录放一个 `disable` 文件即可停止循环（或直接卸载模块后重启）。

## 安装

下载 [thermal_unlock-v1.0.zip](https://github.com/XioRiHong/my-small-home/releases/download/v1.0/thermal_unlock-v1.0.zip)，在 Magisk / KernelSU / APatch 里本地安装，重启生效。

## 注意

- 需要 root。
- 放宽温控会带来更高发热和耗电，长时间高负载使用请加散热措施，风险自负。
- 不同机型热区编号和 cooling device 类型可能不同，模块逻辑按常见类型匹配，未做机型适配。
