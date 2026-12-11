#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: 2024 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from os import path
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)
from extract_utils.postprocess import PostprocessCtx

namespace_imports = [
    'device/xiaomi/pudding-miuicamera',
]


blob_fixups: blob_fixups_user_type = {
    'system/lib64/libcamera_algoup_jni.xiaomi.so': blob_fixup()
        .add_needed('libgui_shim_miuicamera.so')
        .sig_replace('08 AD 40 F9', '08 A9 40 F9'),
    'system/lib64/libcamera_mianode_jni.xiaomi.so': blob_fixup()
        .add_needed('libgui_shim_miuicamera.so'),
    'system/lib64/libmicampostproc_client.so': blob_fixup()
        .remove_needed('libhidltransport.so'),
    'system/priv-app/MiuiCamera/MiuiCamera.apk': blob_fixup()
        .apktool_patch('patches'),
}  # fmt: skip

module = ExtractUtilsModule(
    'pudding-miuicamera',
    'xiaomi',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
)
module.vendor_rel_path = path.join(module.device_rel_path, 'prebuilts')
module.vendor_path = path.join(module.device_path, 'prebuilts')
module.vendor_rro_path = path.join(module.vendor_path, 'rro_overlays')


def split_camera_apk(_ctx: PostprocessCtx):
    apk = Path(module.vendor_path) / 'proprietary/system/priv-app/MiuiCamera/MiuiCamera.apk'
    if not apk.is_file():
        return

    part_pattern = f'{apk.name}.part[0-9][0-9]'
    with TemporaryDirectory(dir=apk.parent) as temporary:
        output = Path(temporary)
        run(['split', '-b', '50M', '-d', apk, output / f'{apk.name}.part'], check=True)
        new_parts = {part.name: part for part in output.glob(part_pattern)}
        for part in new_parts.values():
            part.replace(apk.parent / part.name)
        for part in apk.parent.glob(part_pattern):
            if part.name not in new_parts:
                part.unlink()


module.add_postprocess_fn(split_camera_apk)

if __name__ == '__main__':
    utils = ExtractUtils.device(module)
    utils.run()
