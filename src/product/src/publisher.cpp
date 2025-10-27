#include "ros/ros.h"
#include "product/Operation.h"
#include <iostream>

int main(int argc, char **argv)
{
    ros::init(argc, argv, "publisher");
    ros::NodeHandle nh;

    ros::Publisher pub = nh.advertise<product::Operation>("product_info", 10);

    ros::Rate rate(1);

    while (ros::ok())
    {
        product::Operation msg;

        std::cout << "\nMasukkan nama produk (atau '-' untuk keluar): ";
        std::cin >> msg.name;
        if (msg.name == "-") break;

        std::cout << "Masukkan ID produk: ";
        std::cin >> msg.product_id;

        std::cout << "Masukkan harga: ";
        std::cin >> msg.price;

        std::cout << "Masukkan jumlah: ";
        std::cin >> msg.quantity;

        pub.publish(msg);

        ROS_INFO("Dikirim: ID: %d, Produk: %s, Harga: %.2f, Jumlah: %d",
                 msg.product_id, msg.name.c_str(), msg.price, msg.quantity);

        rate.sleep();
    }

    return 0;
}

