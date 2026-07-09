#!/system/bin/sh

sleep 20

thermal() {
    for zone in /sys/class/thermal/thermal_zone*; do
        if [ -f "$zone/mode" ]; then
        
            if [ "$(cat "$zone/mode")" != "disabled" ]; then
                echo "disabled" > "$zone/mode"
            fi
        fi
    done
}

(
    SUKSES_COUNT=0
    for i in $(seq 1 60); do
        thermal
        sleep 10
    done
) &

sleep 30

stop thermal-engine
stop perf-hal-2-2
stop vendor.power-hal-1-0
