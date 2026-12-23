/*
 * SPDX-FileCopyrightText: The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 *
 * The Codec2 libraries from gold call DpAsyncBlitStream entry points that
 * differ from the ones in our libdpframework only by extra trailing
 * arguments. A callee ignores extra arguments under AAPCS64, so each one is
 * a tail call to the entry point we have.
 */

    .text

    .macro forward new, old
    .globl \new
    .type \new, %function
    .balign 4
\new:
    b \old
    .size \new, . - \new
    .endm

    /* setSrcConfig(..., DpColorDesc*, unsigned int) */
    forward _ZN17DpAsyncBlitStream12setSrcConfigEiiii13DP_COLOR_ENUM15DP_PROFILE_ENUM17DpInterlaceFormat8DpSecurebjP11DpColorDescj, _ZN17DpAsyncBlitStream12setSrcConfigEiiii13DP_COLOR_ENUM15DP_PROFILE_ENUM17DpInterlaceFormat8DpSecurebj

    /* setDstConfig(..., DpColorDesc*) */
    forward _ZN17DpAsyncBlitStream12setDstConfigEjiiii13DP_COLOR_ENUM15DP_PROFILE_ENUM17DpInterlaceFormatP6DpRect8DpSecurebjiP11DpColorDesc, _ZN17DpAsyncBlitStream12setDstConfigEjiiii13DP_COLOR_ENUM15DP_PROFILE_ENUM17DpInterlaceFormatP6DpRect8DpSecurebji

    /* queryHWSupport(..., unsigned int) */
    forward _ZN17DpAsyncBlitStream14queryHWSupportEjjjji13DP_COLOR_ENUMS0_P9DpPqParamP6DpRectjj, _ZN17DpAsyncBlitStream14queryHWSupportEjjjji13DP_COLOR_ENUMS0_P9DpPqParamP6DpRectj

    /*
     * MMLPQParamParser::getV4L2PQParmaAndEnableConfig(). Our libpqparamparser
     * does not have it, and the one in gold is an empty function too.
     */
    .globl _ZN16MMLPQParamParser29getV4L2PQParmaAndEnableConfigEPK13v4l2_pq_paramP14v4l2_pq_submit
    .type _ZN16MMLPQParamParser29getV4L2PQParmaAndEnableConfigEPK13v4l2_pq_paramP14v4l2_pq_submit, %function
    .balign 4
_ZN16MMLPQParamParser29getV4L2PQParmaAndEnableConfigEPK13v4l2_pq_paramP14v4l2_pq_submit:
    ret
    .size _ZN16MMLPQParamParser29getV4L2PQParmaAndEnableConfigEPK13v4l2_pq_paramP14v4l2_pq_submit, . - _ZN16MMLPQParamParser29getV4L2PQParmaAndEnableConfigEPK13v4l2_pq_paramP14v4l2_pq_submit
