#!/bin/bash
# SPDX-License-Identifier: Apache-2.0

(
    set -e
    pudding_top=.
    if command -v gettop >/dev/null 2>&1; then
        pudding_top=$(gettop)
    fi
    pudding_apk="$pudding_top/device/xiaomi/pudding-miuicamera/prebuilts/proprietary/system/priv-app/MiuiCamera/MiuiCamera.apk"
    pudding_apk_tmp=$(mktemp "${pudding_apk}.XXXXXX")
    trap 'rm -f -- "$pudding_apk_tmp"' EXIT

    cat -- "$pudding_apk".part[0-9][0-9] > "$pudding_apk_tmp"
    if cmp -s "$pudding_apk_tmp" "$pudding_apk"; then
        exit 0
    fi
    chmod 0644 "$pudding_apk_tmp"
    mv -f -- "$pudding_apk_tmp" "$pudding_apk"
)
