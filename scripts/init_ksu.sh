#!/bin/bash

no_susfs(){
    # Remove SUSFS definitions
    python3 -c 'p="arch/arm64/configs/vendor/lahaina-qgki_defconfig"; s=open(p).read(); s=s.replace("""#\n# SUSFS\n#\nCONFIG_KSU_SUSFS=y\nCONFIG_KSU_SUSFS_SUS_PATH=y\nCONFIG_KSU_SUSFS_SUS_MOUNT=y\nCONFIG_KSU_SUSFS_SUS_KSTAT=y\nCONFIG_KSU_SUSFS_SPOOF_UNAME=y\nCONFIG_KSU_SUSFS_ENABLE_LOG=y\nCONFIG_KSU_SUSFS_HIDE_KSU_SUSFS_SYMBOLS=y\nCONFIG_KSU_SUSFS_SPOOF_CMDLINE_OR_BOOTCONFIG=y\nCONFIG_KSU_SUSFS_OPEN_REDIRECT=y\nCONFIG_KSU_SUSFS_SUS_MAP=y\nCONFIG_KSU_SUSFS_PRIORITY_UID_FILTER=y\n# end of SUSFS\n""", ""); open(p,"w").write(s)'
}

if [ "${1:-}" = "bakasu" ]; then
    curl -LSs "https://raw.githubusercontent.com/Baka-SU/BakaSU/main/kernel/setup.sh" | bash
    no_susfs
    exit 0
fi

if [ "${1:-}" = "susfs" ]; then
    curl -LSs "https://raw.githubusercontent.com/Gamesmes90/KernelSU-Next/refs/heads/sync/kernel/setup.sh" | bash -s legacy-susfs
else
    curl -LSs "https://raw.githubusercontent.com/Gamesmes90/KernelSU-Next/refs/heads/sync/kernel/setup.sh" | bash -s legacy
    no_susfs
fi

# Removing ksu_handle_post_execveat as it doesn't exist in KernelSU Next
sed -i '/__attribute__((hot))/{N;N;/ksu_handle_post_execveat/d;}' fs/exec.c
sed -i '/	ksu_handle_post_execveat(&fd, &filename, &argv, &envp, &flags, &retval);/d' fs/exec.c

# Spoofing if needed
sed -i 's|KSU_GIT_TAG := $(shell cd $(GIT_ROOT) && $(LPATH) git describe --tags --abbrev=0 2>/dev/null)|KSU_GIT_TAG := v3.4.2-legacy|g' KernelSU-Next/kernel/Kbuild
sed -i 's|KSU_GIT_VERSION := $(shell cd $(GIT_ROOT) && $(LPATH) git rev-list --count HEAD 2>/dev/null)|KSU_GIT_VERSION := 3066|g' KernelSU-Next/kernel/Kbuild