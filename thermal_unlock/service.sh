#!/system/bin/sh
MODDIR=${0%/*}
LOG=$MODDIR/log.txt
[ -f "$LOG" ] && [ "$(wc -c < $LOG 2>/dev/null)" -gt 300000 ] && : > "$LOG"
(
  last=""
  while [ ! -f "$MODDIR/disable" ]; do
    hot=0
    for z in /sys/class/thermal/thermal_zone*; do
      t=$(cat "$z/temp" 2>/dev/null)
      [ -n "$t" ] || continue
      [ "$t" -gt "$hot" ] 2>/dev/null && hot=$t
    done
    if [ "$hot" -lt 110000 ]; then
      for p in /sys/devices/system/cpu/cpufreq/policy*; do
        m=$(cat "$p/cpuinfo_max_freq" 2>/dev/null)
        [ -n "$m" ] && echo "$m" > "$p/scaling_max_freq" 2>/dev/null
      done
      for c in /sys/class/thermal/cooling_device*; do
        ty=$(cat "$c/type" 2>/dev/null)
        case "$ty" in
          cpub*|cpufreq-*|cpu-hotplug*|pause-cpu*|thermal-pause-*|cpuss-*) echo 0 > "$c/cur_state" 2>/dev/null ;;
        esac
      done
      [ "$last" != unlocked ] && echo "$(date +%H:%M:%S) 解除中 hot=$hot" >> "$LOG" && last=unlocked
    else
      [ "$last" != guarded ] && echo "$(date +%H:%M:%S) 超 110℃ 交还系统 hot=$hot" >> "$LOG" && last=guarded
    fi
    sleep 2
  done
) &
