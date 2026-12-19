# Kernel Features
The following features have been added to the kernel
- [KernelSU Next / BakaSU](./KSU.md)
- [SUSFS](./SUSFS.md)
- [BORE Scheduler](./BORE.md)
- [Droidspaces](./Droidspaces.md)
- Various build config changes in [lahaina-qgki_defconfig](../arch/arm64/configs/vendor/lahaina-qgki_defconfig#L986)

## Other features
### Force Fast Charge on USB 2.0
Allows forcing fast charging up to 900mA in USB 2.0 mode

Adds ``force_fast_charge`` module parameter
```
echo 0 /sys/module/oplus_chg/parameters/force_fast_charge (disable)
echo 1 /sys/module/oplus_chg/parameters/force_fast_charge (enable)
```
On crDroid, this option is exposed in userspace in ``OnePlus Settings`` section, under ``USB->Fast charge``

Commit: [7e06603](https://github.com/Gamesmes90/android_kernel_oneplus_sm8350/commit/7e066034e3eba9378ccd32a8af8b4e5b29141650)

Source: [crDroid](https://github.com/crdroidandroid/android_kernel_oneplus_sm8350/commit/ecd4fd900611)

### Haptic Level Adjustment
Allows adjusting the strenght of the vibrator from 0 to 5

Adds the attribute ``level`` to the ``aw8697`` driver, under ``/sys/class/leds/vibrator``
```
echo 1 > /sys/class/leds/vibrator/level
echo 4 > /sys/class/leds/vibrator/level
```
Default value is 3

On crDroid, this option is exposed in userspace in ``OnePlus Settings`` section, under ``Vibrator->Strength``

Commit: [ec28cb2](https://github.com/Gamesmes90/android_kernel_oneplus_sm8350/commit/ec28cb223141128988de45a0c0a84487e3ebf8b1)

Source: [crDroid](https://github.com/crdroidandroid/android_kernel_oneplus_sm8350/commit/e24e38b)