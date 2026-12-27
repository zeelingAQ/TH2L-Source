#!/usr/bin/env python3
"""把 CI 上安装的 lime 安卓模板改成官方 0.5 包（FreakEngine-release.apk）那套骨架。

官方包特征（反查得到的证据）：
  META-INF/com/android/build/gradle/app-metadata.properties -> androidGradlePluginVersion=8.9.2
  META-INF/androidx.core_core.version 1.16.0 / profileinstaller 1.3.0 / startup 1.1.1
  META-INF/kotlinx_coroutines_{core,android}.version 1.6.4
  assets/dexopt/baseline.prof + baseline.profm
  res/ 全是短名混淆（aapt2 shrinkResources + R8）
  单个 classes.dex 5,068,456 B（R8 合并，不再多 dex）
=> 官方是 release + minifyEnabled true + shrinkResources true 的 AGP 8.9.2 构建。
lime 8.1.2 模板默认 minifyEnabled false、AGP 7.4.2，所以这里就地改模板。
"""
import os
import pathlib
import re
import subprocess

PROGUARD = """-keep class org.haxe.** { *; }
-keep class org.haxe.lime.** { *; }
-keep class org.haxe.hxcpp.** { *; }
-keep class org.haxe.openfl.** { *; }
-keep class * extends android.app.Activity { *; }
-keepclassmembers class * { native <methods>; }
-dontwarn **
-dontoptimize
"""

# kotlin-stdlib 1.8 之后把 jdk7/jdk8 的类并进主包，旧版本 jdk7/jdk8 会和它重复，
# 官方用的就是 androidx.core 1.16.0(core 带 stdlib 1.8.22) + coroutines 1.6.4(jdk8 1.6.21)，
# 所以要强制对齐到同一版本。
DEPS = """configurations.all {
	resolutionStrategy.eachDependency { details ->
		if (details.requested.group == 'org.jetbrains.kotlin') {
			details.useVersion '1.8.22'
		}
	}
}

dependencies {
\timplementation 'androidx.core:core:1.16.0'
\timplementation 'androidx.profileinstaller:profileinstaller:1.3.0'
\timplementation 'androidx.startup:startup-runtime:1.1.1'
\timplementation 'androidx.documentfile:documentfile:1.0.1'
\timplementation 'org.jetbrains.kotlinx:kotlinx-coroutines-android:1.6.4'
}

"""


def lime_root() -> pathlib.Path:
    """haxelib path lime 输出的是 -L .../ndll/ 与 .../src/ 这类包含路径，
    根目录得自己往上找（找带 haxelib.json + templates 的那一层）。"""
    override = os.environ.get("LIME_ROOT")
    if override:
        return pathlib.Path(override)

    cands = []
    for line in subprocess.check_output(["haxelib", "path", "lime"], text=True).splitlines():
        c = line.strip()
        if c.startswith("-L "):
            c = c[3:].strip()
        elif c.startswith("-"):
            continue
        if c.startswith("/"):
            cands.append(pathlib.Path(c))

    try:
        libdir = pathlib.Path(subprocess.check_output(["haxelib", "config"], text=True).strip())
        cands.extend(sorted(libdir.glob("lime/*")))
    except Exception:
        pass

    for c in cands:
        for p in (c, c.parent, c.parent.parent):
            if (p / "templates").is_dir() and (p / "haxelib.json").is_file():
                return p
    raise SystemExit("找不到 lime 根目录，候选：" + repr([str(c) for c in cands]))


def main() -> int:
    root = lime_root()
    tpl = root / "templates" / "android" / "template"
    app = tpl / "app" / "build.gradle"
    top = tpl / "build.gradle"
    if not app.exists():
        raise SystemExit(f"找不到模板 {app}")

    s = app.read_text()

    # 1) release 打开 R8 + 资源收缩，并挂我们的 keep 规则
    s = s.replace(
        "minifyEnabled false",
        "minifyEnabled true\n\t\t\tshrinkResources true\n\t\t\tproguardFile 'proguard-freak.pro'",
    )
    # 1b) AGP 8 必须在 build.gradle 里声明 namespace（AGP 7 靠 manifest 的 package）
    if "namespace" not in s:
        s = s.replace("android {", 'android {\n\tnamespace "::APP_PACKAGE::"', 1)
    # 2b) AGP 8：所有 library 模块也要 namespace（lime 的 deps/extension-api 等）
    sweep = 0
    for f in root.rglob("build.gradle"):
        try:
            txt = f.read_text()
        except Exception:
            continue
        if "com.android.library" not in txt or "namespace" in txt:
            continue
        ns = "org.haxe." + re.sub(r"[^a-z0-9]", "", f.parent.name.lower())
        block = "\\1\nandroid {\n\tnamespace '" + ns + "'\n}\n"
        txt2, n = re.subn(r"(apply plugin:\s*'com\.android\.library'[^\n]*\n)", block, txt, count=1)
        if n:
            f.write_text(txt2)
            sweep += 1
    print("library 模块补 namespace:", sweep)

    # 2b2) AGP 8 禁止用 manifest 的 package 属性声明命名空间，模块里的要删掉
    mf_fixed = 0
    for mf in list(root.rglob("AndroidManifest.xml")):
        if "templates/android" not in str(mf) and "dependencies" not in str(mf):
            continue
        mt = mf.read_text()
        mt2 = re.sub(r'\s+package="[^"]*"', '', mt, count=1)
        if mt2 != mt:
            mf.write_text(mt2)
            mf_fixed += 1
    print("删掉 manifest 的 package 属性:", mf_fixed)

    # 2c) 我们自己用 apksigner 签，gradle 的 release 不要再挂空 signingConfig
    #     （没配 KEY_STORE 时模板会留一个空 signingConfig，AGP 8 会报 Keystore file not set）
    s = s.replace("signingConfig signingConfigs.release", "// 签名交给 CI 的 apksigner")

    # 1c) release 会跑 lintVital，别让它因为警告把构建拦下来
    if "abortOnError" not in s:
        s = s.replace("android {", "android {\n\tlint {\n\t\tabortOnError false\n\t\tcheckReleaseBuilds false\n\t}", 1)
    # 2a) 只打 arm64-v8a：<architecture> 只管编译，jniLibs 里 haxelib 带的多 ABI 还得靠 abiFilters 过滤
    if "abiFilters" not in s:
        s = s.replace("\tdefaultConfig {", "\tdefaultConfig {\n\t\tndk { abiFilters 'arm64-v8a' }", 1)
    # 2) 官方 compileSdk 35 / build-tools 35.0.0（androidx.core 1.16.0 要求 35）
    s = s.replace(
        "compileSdkVersion Integer.parseInt(project.ANDROID_BUILD_SDK_VERSION)",
        "compileSdkVersion 35",
    )
    s = s.replace("buildToolsVersion project.ANDROID_BUILD_TOOLS_VERSION", "buildToolsVersion '35.0.0'")
    # 3) 与官方一致的依赖集合
    if "androidx.core:core" not in s:
        s = s.replace("def getPassword(message) {", DEPS + "def getPassword(message) {", 1)
    app.write_text(s)

    # 4) AGP 8.9.2 + Gradle 8.11.1（官方 app-metadata 里写的 8.9.2）
    t = top.read_text()
    t = t.replace("::ANDROID_GRADLE_PLUGIN::", "8.9.2")
    t = t.replace("::ANDROID_GRADLE_VERSION::", "8.11.1")
    top.write_text(t)

    (app.parent / "proguard-freak.pro").write_text(PROGUARD)

    # 4b) wrapper 真正决定下载哪个 Gradle（AGP 8.9.2 需要 >= 8.11.1）
    props = tpl / "gradle" / "wrapper" / "gradle-wrapper.properties"
    if props.exists():
        props.write_text(props.read_text().replace("::ANDROID_GRADLE_VERSION::", "8.11.1"))
        print("wrapper ->", [l for l in props.read_text().splitlines() if "distributionUrl" in l])

    # 4c) 用 androidx 依赖必须显式开 useAndroidX，否则 AGP 直接报错
    gp = tpl / "gradle.properties"
    gp_txt = gp.read_text() if gp.exists() else ""
    gp_txt = gp_txt.replace("android.useAndroidX=::ANDROID_USE_ANDROIDX::", "android.useAndroidX=true")
    if "android.useAndroidX=true" not in gp_txt:
        if "android.useAndroidX" in gp_txt:
            gp_txt = re.sub(r"android\.useAndroidX=.*", "android.useAndroidX=true", gp_txt)
        else:
            gp_txt += "\nandroid.useAndroidX=true\n"
    # 包体 ~300MB 未压缩 + R8 + 资源收缩，默认 512M 堆不够，packageRelease 会无声失败
    if "org.gradle.jvmargs" not in gp_txt:
        gp_txt += "org.gradle.jvmargs=-Xmx4g -XX:MaxMetaspaceSize=1024m -Dfile.encoding=UTF-8\n"
    gp.write_text(gp_txt)
    print("jvmargs ->", [l for l in gp_txt.splitlines() if "jvmargs" in l])
    print("useAndroidX ->", [l for l in gp_txt.splitlines() if "useAndroidX" in l])

    # 5) 自检 + 打日志
    for p in (app, top, app.parent / "proguard-freak.pro"):
        print(f"patched {p} ({p.stat().st_size} B)")
    txt = app.read_text()
    for key in ("minifyEnabled true", "shrinkResources true", "compileSdkVersion 35", "androidx.core:core:1.16.0"):
        print(("OK   " if key in txt else "MISS ") + key)
    print("AGP:", re.search(r"com\.android\.tools\.build:gradle:([\d.]+)", top.read_text()).group(1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
