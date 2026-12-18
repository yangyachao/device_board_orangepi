#!/bin/bash
set -e

OHOS_SOURCE_ROOT=$1
KERNEL_BUILD_ROOT=$2

ln_list=(
    $OHOS_SOURCE_ROOT/drivers/hdf_core/adapter/khdf/linux    drivers/hdf/khdf
    $OHOS_SOURCE_ROOT/drivers/hdf_core/framework             drivers/hdf/framework
    $OHOS_SOURCE_ROOT/drivers/hdf_core/interfaces/inner_api  drivers/hdf/inner_api
    $OHOS_SOURCE_ROOT/drivers/hdf_core/framework/include     include/hdf
)

cp_list=(
    $OHOS_SOURCE_ROOT/third_party/bounds_checking_function  ./
    $OHOS_SOURCE_ROOT/device/soc/hisilicon/common/platform/wifi         drivers/hdf/
    $OHOS_SOURCE_ROOT/third_party/FreeBSD/sys/dev/evdev     drivers/hdf/
)

function copy_external_compents()
{
    for ((i=0; i<${#cp_list[*]}; i+=2))
    do
        dst_dir=${cp_list[$(expr $i + 1)]}/${cp_list[$i]##*/}
        mkdir -p $dst_dir
        [ -d "${cp_list[$i]}"/ ] && cp -arfL ${cp_list[$i]}/* $dst_dir/
    done
}

function ln_hdf_repos()
{
    for ((i=0; i<${#ln_list[*]}; i+=2))
    do
        ln -sf ${ln_list[$i]} ${ln_list[$(expr $i + 1)]}
    done
}

function main()
{
    cd $KERNEL_BUILD_ROOT
    patch -p1 < $OHOS_SOURCE_ROOT/kernel/linux/patches/linux-5.10/orangepi_5b_patch/hdf.patch
    ln_hdf_repos
    copy_external_compents
    cd -
}

main
