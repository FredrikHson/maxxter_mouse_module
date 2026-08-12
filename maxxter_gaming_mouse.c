#include <linux/module.h>
#include <linux/hid.h>

MODULE_LICENSE("GPL");
MODULE_DESCRIPTION("Maxxter gaming mouse side button fix");

static const struct hid_device_id devices[] =
{
    {HID_DEVICE(BUS_BLUETOOTH, HID_GROUP_GENERIC, 0x248A, 0x8266)},
    {}
};

static const __u8* fix_report(struct hid_device *hdev, __u8 *buf, unsigned int* size)
{
    if(*size >= 18)
    {
        if(buf[16] == 0x29 && buf[17] == 0x03)
        {
            buf[17] = 0x05;
        }
    }

    return buf;
}

static struct hid_driver maxxter_driver =
{
    .name = "maxxter_gaming_mouse",
    .id_table = devices,
    .report_fixup = fix_report
};

module_hid_driver(maxxter_driver);
