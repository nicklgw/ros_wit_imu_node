编译
orangepi@orangepi5plus:~/wit_imu_ws$ colcon build

运行
orangepi@orangepi5plus:~/wit_imu_ws$ source install/setup.bash 
orangepi@orangepi5plus:~/wit_imu_ws$ ros2 launch wit_imu_driver wit901.launch.py 

安装自启脚本
sudo install -Dm644 wit_imu_driver.service  /usr/lib/systemd/system/wit_imu_driver.service

服务管理的常用操作

#重新使能服务
systemctl enable wit_imu_driver.service
# 启动服务：
systemctl start wit_imu_driver.service
# 关闭服务：
systemctl stop wit_imu_driver.service
# 重启服务：
systemctl restart wit_imu_driver.service
# 显示服务状态：
systemctl status wit_imu_driver.service
# 禁用服务开机启动：
systemctl disable wit_imu_driver.service

systemctl daemon-reload
systemctl start wit_imu_driver.service

查看system.service自启服务日志
nick@nick-dell:~$ journalctl -n 100 -u wit_imu_driver.service

$ bloom-generate rosdebian
$ fakeroot debian/rules binary

ros2 topic hz /imu/data
ros2 topic echo /imu/data
