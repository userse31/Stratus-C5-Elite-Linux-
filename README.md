# Stratus-C5-Elite-Linux
Linux, but on an "Obama Phone"!

Tired of that drab Android? Want to turn that crappy but perfectly functional phone into something that's objectively worse by being unable to make phone calls or send text messages but is way cooler? Do you merely have a very specific phone gathering dust in a drawer?

Well you've come to the right place!

# The Stratus C5 Elite

This is a run-of-the-mill generic MT6739 smartphone from China, just with TruConnect's branding slapped on it.

It has an MT6739WW with 2GiB of RAM and 16GiB of NAND flash. Screen is 480x960, uses USB Micro-B supporting USB-OTG. The battery is 2200mAh with a nominal voltage of 3.8V and is soldered in, which made flashing and debugging the phone slightly annoying. Thanks for that! .....Whoever actually made this phone.

There's an SD card slot and two slots for nano sims. Supports Wifi, Bluetooth, and GSM/WCDMA. The phone is network locked to TruConnect and de facto can't be network unlocked as TruConnect's network unlock conditions are somehow stricter then Tracfone's. Unless you count using suspicious programs like Miracle Box which can do unauthorized network unlocking. I do count that, but unfortunately I live in the fascist shit hole that is the United States where fun isn't allowed. No idea if the phone supports Voice-over-LTE (VoLTE).

It has two cameras: 5.0MP rear and 2.0MP front; Both of whom are not worth going into detail. There is an LED flash on the back of the phone which some people would consider more useful then the crap cameras. I'm one such person.

Comes with an ARMv7 build of Android 11 "Go" which is basically stock but with a few random apps like the """"Brave"""" web browser preinstalled. Why is Brave installed? No idea. There then Google's garbage apps there's little bloat on the phone.

With all the Google Play bloatware removed the phone runs plenty fine. It's no powerhouse, and the fact it's not running AARCH64 build of Android really stings, but it can run [Avelog's Mouse Simulator!](https://apkpure.com/mouse-simulator-forest-home/com.avelog.mouse/download/1.23) Especially version 1.23. Will probably run the last version that supports ARMv7 too.

On the topic of CPU architectures: I have no idea why the all three of my MT6739 based phones run the 32 bit builds of Android. The Alcatel 5041c I can understand as it's from 2018, but the Stratus C5 Elite and HPP-L55B both run ARMv7 builds of Android. Online resources say the MT6739 is 64bit, yet these phones run 32 bit builds of Android. [Perhaps little kernel is 32 bit on these phones?](https://xdaforums.com/t/stratus-c5-elite-why-does-this-mt6739-phone-run-32bit-android.4810651/post-90851625) If true that would present a similar situation to a lot of Intel Atom machines where the CPU is 64 bit but the UEFI is 32bit and thus presents a massive headache. If that is the case with the MT6739.... Oh girl I'm in for many migraines!

# Nura (PostmarketOS)

But you know, those internals deserve way better then Android!

I decided to go with Nura (which is apparently the new name for PostmarketOS) as apparently I must hate myself or something because that means I have to deal with "pmbootstrap".

If anyone at the team behind Nura is reading this: Please, for the love of God and all that is holy, scrap "pmbootstrap" and go copy Armbian's "build.sh" or something. Your build utility is the slowest, most broken and hard to understand OS build utility I have ever had the displeasure of using. Or at the very least please **PLEASE** assemble a team who's sole task is writing the documentation/wiki. A lot of the wiki is either not very in depth, lacks details, or is just flat out outdated.

Multiple days were spend just trying to get "pmbootstrap" happy and working. It was not fun.

# Project Stage.

The phone will boot the custom kernel and I've convinced "pmbootstrap" to compile the kernel inside its Alpine Linux chroot session. The Micro USB B connector on the phone broke so I'm waiting on replacement connectors to arrive, otherwise I would've tried booting Nura's minimal console ramdisk on the phone already.

I have tested the custom kernel under Android though. Everything works except:

- There is no wireless connectivity. Wifi, Bluetooth, and Cellular, all rely on kernel modules stored in /vendor/lib/modules. This is very standard behavior so naturally I wasn't surprised when those didn't load due to symbol mismatches. Hopefully this one is somewhat easy to fix.

- The Cameras do not work and they will continue to not work as I'm not wasting my time decompiling the stock kernel just for two crappy cameras. If anyone else is interested in decompiling those MIPI image sensor drivers, be my guest! I, for one, am not.

- Only the "xingbangda_jd9161z_fwvgap_dsi_vdo_boe545" LCM driver works. There are three other LCM drivers the stock kernel comes with: "xingbangda_gc9503v_fwvgap_dsi_vdo_boe545", "xingbangda_jd9161z_fwvgap_dsi_vdo_inx545_h55", and "xingbangda_st7701s_fwvgap_dsi_vdo_boe545_ips". This hints that the Status C5 Elite has a few bill-of-material variants with different LCDs in them. Unlike the cameras, there is a decent chance I'll come back and decompile those.

- ~~**I2C doesn't work.** This sucks because the touchscreen and sensors rely on that. I have no idea how to fix this one.~~ I2C does work, it just doesn't have the drivers for multiple of the things.

- **The phone doesn't charge when booted up.** This also sucks, although it might be related to I2C not working so the kernel can't talk to the power management IC. But then like..... If it can't talk to the power management IC, then how the hell is it still able to get the battery percentage!?

- **USB-OTG mode doesn't output 5V and the CPU is throttled to 300Mhz.**

# Getting Started/Documentation

Documentation is in the Documentation folder.

# AI Usage

I used DeepSeek to play "25 Questions: Technical Support Edition".

(Angry mob noises.)

I know! I know! I hate the AI crap too! But I must admit they can be mildly useful for troubleshooting this sort of stuff.

I did not, however, use DeepSeek to "write" any "code". It was only used for figuring issues out and a part of the diagnostics process. LLMs can't even code very well anyways, programming requires abstract thinking!

Anyone who says LLMs can code is either a marketing agent or an idiot. Whatever the case, ignore those people. (Ideally we'd purse far more **effective** measures against those sorts of charlatans.)

Deepseek did, however, have some very """"interesting"""" suggestions like manually bumping the power management IC's watchdog timer and forcefully using the i2c-mt65xx driver instead of the i2c-mtk one.

Now why did I choose DeepSeek? It's Chinese. That's... Kind of it. Figured if I'm going to use an LLM I might as well choose a Chinese one out of pure unadulterated spite for my evil country.
