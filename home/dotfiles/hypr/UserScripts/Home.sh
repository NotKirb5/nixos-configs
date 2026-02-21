open=$($HOME/eww/target/release/eww active-windows)

elements=("homemusic" "homeclock" "resource-monitor" "uptime" "device-control" "homesys" "osage" "notifications" "custom-calendar")
i=1

echo $(($i + 2))

for window in $open; do
  if ((i % 2 == 0)); then
    echo "${window} is open"
  fi
  i=$(($i + 1))
done
