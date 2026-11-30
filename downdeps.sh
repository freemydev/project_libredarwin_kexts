#!/usr/local/bin/bash

set -e

# source ../OSBuild/env.sh

SDK_URL="https://github.com/ravynsoft/ravynos/releases/download/linux_tc_0.2/ravynOS_Toolchain_Linux_x86.tar.xz"
MACKERNEL_SDK="https://github.com/acidanthera/MacKernelSDK.git"

# download stuff
mkdir -p .build/sdks
wget -O .build/sdks/ravynOS.sdk $SDK_URL
git clone $MACKERNEL_SDK .build/sdks/mackernelsdk

