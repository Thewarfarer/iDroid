#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later

# Mesa's RADV for Samsung's Xclipse GPUs (github.com/JimVulkan/radv-xclipse, MIT), the driver
# the GPU's host takes on an Exynos in place of Samsung's (app/src/.../Gpu.java): Samsung's
# draws Core Animation's materials as noise on the Xclipse 920. The release's Android build, at
# the version and checksum below, into build/gpu/radv as libvulkan_radeon.so (its soname), with
# its notices.
set -eu
cd "$(dirname "$0")/.."
VERSION=v1.9.5
ZIP=radv-xclipse-27.0.0-devel-1fb017b.zip
SHA256=fb3e499f9f15ace690423a983f07cb40d7288384895f64a286ba75aed141f216
O=build/gpu/radv
mkdir -p "$O"
curl -fsSL -o "$O/$ZIP" "https://github.com/JimVulkan/radv-xclipse/releases/download/$VERSION/$ZIP"
echo "$SHA256  $O/$ZIP" | shasum -a 256 -c - >/dev/null
unzip -o -q "$O/$ZIP" vulkan.radeon.so NOTICE.txt -d "$O"
mv "$O/vulkan.radeon.so" "$O/libvulkan_radeon.so"
{
  echo "== RADV for Xclipse ($VERSION, github.com/JimVulkan/radv-xclipse)"
  cat "$O/NOTICE.txt"
  echo
} > "$O/LICENSES.txt"
rm "$O/$ZIP" "$O/NOTICE.txt"
