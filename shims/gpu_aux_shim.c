/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

struct AHardwareBuffer;

/*
 * libGLES_mali from gold calls this to convert a MediaTek YUV or YV12
 * swapchain buffer to NV21 through the AIDL MMS HAL, which we do not have.
 * On an error it logs a warning and keeps the original buffer.
 */
int GpuAuxBlitAHardwareBuffer(struct AHardwareBuffer* src, struct AHardwareBuffer* dst) {
    (void)src;
    (void)dst;
    return -1;
}
