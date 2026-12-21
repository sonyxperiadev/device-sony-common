#!/vendor/bin/sh
# Second stage kernel modules. First stage ones (vendor_boot) are loaded by
# first stage init.

MODPROBE=/vendor/bin/modprobe
SYSTEM_DLKM_DIR=/system_dlkm/lib/modules
VENDOR_DLKM_DIR=/vendor_dlkm/lib/modules

# Load every module of DIR/modules.load in parallel, so a failing module
# does not stop the others. -b skips the ones in DIR/modules.blocklist.
load_modules() {
    dir=$1
    shift
    for module in $(cat ${dir}/modules.load); do
        ${MODPROBE} -b -d ${dir} "$@" ${module} &
    done
    wait
}

# GKI modules first: vendor modules depend on them.
load_modules ${SYSTEM_DLKM_DIR}
load_modules ${VENDOR_DLKM_DIR} -d ${SYSTEM_DLKM_DIR}
