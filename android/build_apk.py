"""Build PaintPen APK: javac -> D8(r8) -> apktool -> jarsigner.

Run with: python build_apk.py
Requires JDK 27 (java/javac/jarsigner/keytool), apktool 3.0.3,
tools/android.jar and tools/r8.jar (already downloaded).
"""
import os
import sys
import glob
import shutil
import subprocess

BASE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(BASE)
TOOLS = os.path.join(BASE, "tools")
BUILD = os.path.join(BASE, "build")
APKROOT = os.path.join(BASE, "apkroot")
OUT = os.path.join(ROOT, "out")
JAVA_HOME = os.environ.get("JAVA_HOME") or r"D:\developer\Java\jdk-27.0.1.0.3"
JAVAC = os.path.join(JAVA_HOME, "bin", "javac.exe")
JAVA = os.path.join(JAVA_HOME, "bin", "java.exe")
JARSIGNER = os.path.join(JAVA_HOME, "bin", "jarsigner.exe")
KEYTOOL = os.path.join(JAVA_HOME, "bin", "keytool.exe")
APKTOOL_JAR = r"D:\developer\apktool\apktool.jar"
ANDROID_JAR = os.path.join(TOOLS, "android.jar")
R8_JAR = os.path.join(TOOLS, "r8.jar")
KEYSTORE = os.path.join(BUILD, "paintpen.jks")
STOREPASS = "paintpen123"


def run(cmd, cwd=None):
    print("RUN", " ".join(cmd), flush=True)
    # Windows 中文工具链按系统 ANSI (CP936/GBK) 输出；用 UTF-8 解会得到乱码。
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True,
                       encoding="gbk", errors="replace")
    if p.stdout:
        print(p.stdout[-6000:], flush=True)
    if p.stderr:
        print(p.stderr[-6000:], flush=True)
    if p.returncode != 0:
        raise SystemExit("FAILED: " + cmd[0] + " rc=" + str(p.returncode))


def main():
    for d in [BUILD, APKROOT, OUT]:
        os.makedirs(d, exist_ok=True)
    classes = os.path.join(BUILD, "classes")
    dexdir = os.path.join(BUILD, "dex")
    for d in [classes, dexdir]:
        if os.path.isdir(d):
            shutil.rmtree(d)
        os.makedirs(d)

    sources = glob.glob(os.path.join(BASE, "src", "com", "gcx", "paintpen", "*.java"))
    if not sources:
        raise SystemExit("no java sources")
    run([JAVAC, "--release", "11", "-encoding", "UTF-8",
         "-cp", ANDROID_JAR, "-d", classes] + sources)

    classfiles = glob.glob(os.path.join(classes, "**", "*.class"), recursive=True)
    run([JAVA, "-cp", R8_JAR, "com.android.tools.r8.D8",
         "--lib", ANDROID_JAR, "--min-api", "16", "--output", dexdir] + classfiles)

    shutil.copyfile(os.path.join(BASE, "AndroidManifest.xml"),
                    os.path.join(APKROOT, "AndroidManifest.xml"))
    dex = os.path.join(dexdir, "classes.dex")
    if not os.path.exists(dex):
        raise SystemExit("classes.dex not produced")
    shutil.copyfile(dex, os.path.join(APKROOT, "classes.dex"))

    unsigned = os.path.join(OUT, "paintpen-unsigned.apk")
    if os.path.exists(unsigned):
        os.remove(unsigned)
    run([JAVA, "-jar", APKTOOL_JAR, "build", APKROOT, "-o", unsigned])

    if not os.path.exists(KEYSTORE):
        run([KEYTOOL, "-genkeypair", "-alias", "paintpen", "-keyalg", "RSA",
             "-keysize", "2048", "-validity", "10000", "-keystore", KEYSTORE,
             "-storepass", STOREPASS, "-keypass", STOREPASS,
             "-dname", "CN=PaintPen, OU=GCX, O=GCX, L=CN, C=CN"])

    signed = os.path.join(OUT, "paintpen.apk")
    if os.path.exists(signed):
        os.remove(signed)
    run([JARSIGNER, "-keystore", KEYSTORE, "-storepass", STOREPASS,
         "-keypass", STOREPASS, "-signedjar", signed, unsigned, "paintpen"])
    run([JARSIGNER, "-verify", "-keystore", KEYSTORE, signed])
    print("APK OK:", signed, os.path.getsize(signed), flush=True)


if __name__ == "__main__":
    main()
