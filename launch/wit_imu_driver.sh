#!/bin/bash

export ROS_DOMAIN_ID=5
source /opt/ros/humble/setup.bash
export ROS_LOCALHOST_ONLY=1
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp

mkdir -m a=rwx -p /var/log/bzlrobot/wit_imu_driver
export ROS_LOG_DIR="/var/log/bzlrobot/wit_imu_driver"

/usr/bin/python3 /opt/ros/humble/bin/ros2 launch wit_imu_driver wit_imu_driver.launch.py
