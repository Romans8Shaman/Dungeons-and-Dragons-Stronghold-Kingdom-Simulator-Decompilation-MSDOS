#include "../sks.h"
extern u8 FAR g_90de[];
extern u8 FAR g_89a7, g_89a8;
extern u8 FN f_1315_003e();
extern void FN f_12a6_00f2();
void FN x_1ed2_0000(int idx, int arg2)
{
    u16 n; int y;
    if (idx < 5 && g_90de[idx] != 0xff) {
        n = (int)f_1315_003e((u8)idx) * 0x17 / 0x51;
        y = idx * 0xd + 0x91;
        if (n != 0)
            f_12a6_00f2(0x124, y, n + 0x123, y, g_89a7, arg2);
        if (n < 0x16)
            f_12a6_00f2(n + 0x124, y, 0x139, y, g_89a8, arg2);
    }
}
