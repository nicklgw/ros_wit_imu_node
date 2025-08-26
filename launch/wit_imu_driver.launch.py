
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch_ros.actions import Node
import os

def generate_launch_description():

    params_file = os.path.join(get_package_share_directory("wit_imu_driver"), "config", "wit_imu_driver.yaml")

    return LaunchDescription([
        Node(
            package='wit_imu_driver',
            executable='wit_imu_node',
            name='wit_imu_driver',
            output="screen",
            parameters=[params_file],
            # arguments=['--ros-args', '--log-level', 'ERROR']
        )
    ])
