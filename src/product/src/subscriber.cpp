#include "ros/ros.h"
#include "product/Operation.h"

void productCallback(const product::Operation::ConstPtr& msg)
{
    ROS_INFO("Diterima: ID: %d, Produk: %s, Harga: %.2f, Jumlah: %d",
             msg->product_id, msg->name.c_str(), msg->price, msg->quantity);
}

int main(int argc, char **argv)
{
    ros::init(argc, argv, "subscriber");
    ros::NodeHandle nh;

    ros::Subscriber sub = nh.subscribe("product_info", 10, productCallback);

    ros::spin();
    return 0;
}
