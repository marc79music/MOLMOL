#!/usr/bin/env bash
# ==============================================================================
# MOLMOL (dépôt https://github.com/marc79music/MOLMOL)
# Compilation native vérifiée pour macOS 26+ (et macOS 14/15) sur Apple Silicon (arm64)
# Prérequis : Xcode Command Line Tools (xcode-select --install) + Homebrew
# ==============================================================================
set -euo pipefail

if ! command -v git >/dev/null 2>&1 || ! command -v python3 >/dev/null 2>&1 || ! command -v clang >/dev/null 2>&1 || ! command -v make >/dev/null 2>&1; then
  echo "Erreur : installez d'abord les Xcode Command Line Tools : xcode-select --install"
  exit 1
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "Erreur : Homebrew est requis (https://brew.sh)."
  exit 1
fi

ARCH="$(uname -m)"
BREW_PREFIX="$(brew --prefix)"
WORKDIR="$HOME/.cache/molmol-marc79-macos"
PREFIX="$HOME/Applications/molmol-runtime"
REPO_URL="https://github.com/marc79music/MOLMOL.git"

echo "[1/6] Mise à jour de Homebrew et installation de XQuartz, OpenMotif, Mesa/OpenGL et codecs ($ARCH)..."
brew update || true
export HOMEBREW_NO_AUTO_UPDATE=1

if [ ! -d /opt/X11 ]; then
  brew install --cask xquartz || true
fi
if [ ! -d /opt/X11 ]; then
  echo "Erreur : XQuartz (/opt/X11) est requis pour X11/OpenGL : https://www.xquartz.org/"
  exit 1
fi

brew_install_safe() {
  local pkg="$1"
  if brew list "$pkg" >/dev/null 2>&1; then
    return 0
  fi
  if ! brew install "$pkg"; then
    echo "Pas de bouteille précompilée pour $pkg — compilation locale (--build-from-source)..."
    brew install --build-from-source "$pkg"
  fi
}

# Utilise git/python3 système (Xcode CLT) et OpenMotif/X11/codecs Homebrew
for pkg in openmotif libtiff jpeg-turbo libpng; do
  brew_install_safe "$pkg"
done

# Tente d'installer les bouteilles Mesa Homebrew (évite le conflit double libX11 avec /opt/X11/lib/libGL)
# Sans --build-from-source afin de ne jamais compiler LLVM localement.
brew install mesa mesa-glu >/dev/null 2>&1 || true

USE_HOMEBREW_MESA=0
if [ -f "$BREW_PREFIX/opt/mesa/lib/libGL.dylib" ] && [ -f "$BREW_PREFIX/opt/mesa-glu/lib/libGLU.dylib" ]; then
  USE_HOMEBREW_MESA=1
  echo "OpenGL Mesa Homebrew détecté (pile X11 unifiée sur $BREW_PREFIX)."
else
  echo "Mesa Homebrew indisponible — repli sur OpenGL XQuartz (/opt/X11)."
fi

echo "[2/6] Clonage de https://github.com/marc79music/MOLMOL ..."
rm -rf "$WORKDIR"
git clone --depth 1 "$REPO_URL" "$WORKDIR"
cd "$WORKDIR"

echo "[3/6] Normalisation CRLF (code + setup + tips) et correctifs C macOS 26 Apple Silicon..."
mkdir -p lib tools/lib sg/lib compat/X11/GLw
touch makedep

cat > compat/values.h <<'EOF'
#ifndef _MOLMOL_COMPAT_VALUES_H
#define _MOLMOL_COMPAT_VALUES_H
#include <limits.h>
#include <float.h>
#ifndef MAXFLOAT
#define MAXFLOAT FLT_MAX
#endif
#ifndef MINFLOAT
#define MINFLOAT FLT_MIN
#endif
#ifndef MAXDOUBLE
#define MAXDOUBLE DBL_MAX
#endif
#ifndef MINDOUBLE
#define MINDOUBLE DBL_MIN
#endif
#ifndef MAXINT
#define MAXINT INT_MAX
#endif
#ifndef MAXSHORT
#define MAXSHORT SHRT_MAX
#endif
#endif
EOF

cat > compat/X11/GLw/GLwMDrawA.h <<'EOF'
#ifndef _GLwMDrawA_h
#define _GLwMDrawA_h
#include <string.h>
#include <Xm/Xm.h>
#include <Xm/DrawingA.h>
#include <GL/glx.h>
#define GLwNvisualInfo "visualInfo"
#define GLwNexposeCallback XmNexposeCallback
#define GLwNresizeCallback XmNresizeCallback
typedef struct {
  int reason;
  XEvent *event;
} GLwDrawingAreaCallbackStruct;
static inline Widget GLwCreateMDrawingArea(Widget parent, String name, ArgList args, Cardinal nargs) {
  Arg filtered[32];
  Cardinal fn = 0;
  for (Cardinal i = 0; i < nargs && fn < 31; i++) {
    if (strcmp(args[i].name, GLwNvisualInfo) != 0) {
      filtered[fn++] = args[i];
    }
  }
  return XmCreateDrawingArea(parent, name, filtered, fn);
}
#endif
EOF

python3 - <<'PY'
import pathlib, re

root = pathlib.Path(".")
bin_exts = {".exe", ".ttf", ".gif", ".png", ".jpg", ".jpeg", ".tif", ".tiff", ".bmp", ".ico", ".zip", ".gz"}
for p in root.rglob("*"):
    if ".git" in p.parts or not p.is_file():
        continue
    if p.suffix.lower() in bin_exts:
        continue
    try:
        raw = p.read_bytes()
        if b"\r\n" in raw and b"\x00" not in raw:
            p.write_bytes(raw.replace(b"\r\n", b"\n"))
    except Exception:
        pass

gf = root / "src/os/GFile.c"
s = gf.read_text()
s = re.sub(r"#ifndef __linux__.*?extern int errno;", "#include <errno.h>\n#include <string.h>", s, flags=re.S)
s = s.replace("sys_errlist[errno]", "strerror(errno)")
s = s.replace(
    "GFileClose(GFile gf)\n{\n  MemBlockP thisP, nextP;",
    "GFileClose(GFile gf)\n{\n  MemBlockP thisP, nextP;\n\n  if (gf == NULL)\n    return;",
)
s = s.replace(
    "  if (! err) {\n    len = strlen(s);\n    if (s[len - 1] == '\\n') {\n      /* remove '\\n' */\n      s[len - 1] = '\\0';\n    } else {",
    "  if (! err) {\n    len = strlen(s);\n    if (len > 0 && s[len - 1] == '\\n') {\n      while (len > 0 && (s[len - 1] == '\\n' || s[len - 1] == '\\r'))\n        s[--len] = '\\0';\n    } else {\n      while (len > 0 && s[len - 1] == '\\r')\n        s[--len] = '\\0';",
)
gf.write_text(s)

uim = root / "src/ui/UiMenu.c"
us = uim.read_text()
us = us.replace(
    "    if (gfSub != NULL) {\n      DStrAssignStr(menuStr, menuName);\n      makeOneMenu(menu, menuStr, gfSub);\n    }\n\n    GFileClose(gfSub);",
    "    if (gfSub != NULL) {\n      DStrAssignStr(menuStr, menuName);\n      makeOneMenu(menu, menuStr, gfSub);\n      GFileClose(gfSub);\n    }",
)
uim.write_text(us)

md = root / "src/motif/MotifDial.c"
mds = md.read_text()
mds = mds.replace(
    "      if (gType == GIZMO_LIST) {\n\tinfoP->u.list.autoDesel = val;\n      }\n    case PU_BC_SHOW_BOTTOM:",
    "      if (gType == GIZMO_LIST) {\n\tinfoP->u.list.autoDesel = val;\n      }\n      break;\n    case PU_BC_SHOW_BOTTOM:",
)
mds = mds.replace(
    "if (gType == GIZMO_TEXT_FIELD || GIZMO_TEXT)",
    "if (gType == GIZMO_TEXT_FIELD || gType == GIZMO_TEXT)",
)
md.write_text(mds)

mm = root / "src/motif/MotifMenu.c"
mms = mm.read_text()
mms = mms.replace(
    "XtVaSetValues(cascButtW, XmNmnemonic, mnemonic, NULL);",
    "XtVaSetValues(cascButtW, XmNmnemonic, (XtArgVal)(unsigned char) mnemonic, NULL);",
)
mms = mms.replace(
    "XtVaSetValues(entryW, XmNmnemonic, mnemonic, NULL);",
    "XtVaSetValues(entryW, XmNmnemonic, (XtArgVal)(unsigned char) mnemonic, NULL);",
)
mm.write_text(mms)

for rel in ("src/motif/MotifMainW.c", "src/motif/MotifText.c"):
    f = root / rel
    txt = f.read_text()
    if "<string.h>" not in txt:
        txt = txt.replace("#include <stdlib.h>", "#include <stdlib.h>\n#include <string.h>", 1)
        f.write_text(txt)

xc = root / "sg/src/x11/X11Clear.c"
xcs = xc.read_text()
xcs = xcs.replace(
    "    WinWidth = attr.width;\n    WinHeight = attr.height;",
    "    WinWidth = attr.width > 0 ? attr.width : 1;\n    WinHeight = attr.height > 0 ? attr.height : 1;",
)
xcs = xcs.replace(
    "  GC gc = X11GetGC();\n\n  XCopyArea(dpy, pMap, win, gc, 0, 0, WinWidth, WinHeight, 0, 0);",
    "  GC gc = X11GetGC();\n\n  if (pMap == 0 || WinWidth <= 0 || WinHeight <= 0)\n    return;\n\n  XCopyArea(dpy, pMap, win, gc, 0, 0, WinWidth, WinHeight, 0, 0);",
)
xc.write_text(xcs)

molc = root / "src/main/MolMol.c"
molcs = molc.read_text()
if "backtrace_symbols_fd" not in molcs:
    molcs = molcs.replace(
        "#include <stdio.h>",
        "#include <stdio.h>\n#include <stdlib.h>\n#include <signal.h>\n#include <unistd.h>\n#include <execinfo.h>\n\nstatic void\ncrashHandler(int sig)\n{\n  void *frames[64];\n  int n = backtrace(frames, 64);\n  fprintf(stderr, \"\\nMOLMOL fatal signal %d:\\n\", sig);\n  backtrace_symbols_fd(frames, n, STDERR_FILENO);\n  _exit(128 + sig);\n}",
        1,
    )
    molcs = molcs.replace(
        "  return MolInit(",
        "  signal(SIGSEGV, crashHandler);\n  signal(SIGBUS, crashHandler);\n  signal(SIGABRT, crashHandler);\n  return MolInit(",
        1,
    )
    molc.write_text(molcs)

dump = root / "src/motogl/MotOGLDump.c"
ds = dump.read_text()
ds = ds.replace("pngErrHand(png_structp pngStrucP, char *errMsg)", "pngErrHand(png_structp pngStrucP, png_const_charp errMsg)")
ds = ds.replace("pngStrucP->jmpbuf", "png_jmpbuf(pngStrucP)")
ds = re.sub(
    r"pngInfoP->width\s*=\s*imgW;\s*pngInfoP->height\s*=\s*imgH;\s*pngInfoP->bit_depth\s*=\s*8;\s*pngInfoP->color_type\s*=\s*PNG_COLOR_TYPE_RGB;",
    "png_set_IHDR(pngStrucP, pngInfoP, imgW, imgH, 8, PNG_COLOR_TYPE_RGB, PNG_INTERLACE_NONE, PNG_COMPRESSION_TYPE_DEFAULT, PNG_FILTER_TYPE_DEFAULT);",
    ds,
)
dump.write_text(ds)

mot = root / "src/motogl/MotOGL.c"
ms = mot.read_text()
ms = ms.replace("#include <stdio.h>", "#include <stdio.h>\n#include <string.h>", 1)
ms = ms.replace("static Widget CurrW;", "static Widget CurrW;\nstatic XVisualInfo *SavedVisP = NULL;")
ms = re.sub(
    r"resizeCB\(Widget w, XtPointer clientData, XtPointer callData\)\s*\{.*?\n\}",
    "resizeCB(Widget w, XtPointer clientData, XtPointer callData)\n{\n  Dimension width = 0, height = 0;\n  XtVaGetValues(w, XmNwidth, &width, XmNheight, &height, NULL);\n  PuCallResizeCB((PuWindow) w, width, height);\n}",
    ms,
    flags=re.S,
)
ms = ms.replace(
    'fontP = XLoadQueryFont(dpy, "fixed");\n  if (fontP == NULL)\n    return IO_RES_ERR;',
    'fontP = XLoadQueryFont(dpy, "fixed");\n  if (fontP == NULL) fontP = XLoadQueryFont(dpy, "*");\n  if (fontP == NULL) return IO_RES_OK;',
)
ms = ms.replace(
    "if (base == 0)\n    return IO_RES_ERR;",
    "if (base == 0) { XFreeFontInfo(NULL, fontP, 0); return IO_RES_OK; }",
)
ms = re.sub(
    r"findVisual\(Display \*dpy, BOOL stereo\)\s*\{.*?\n\}",
    lambda _m: (
        "findVisual(Display *dpy, BOOL stereo)\n"
        "{\n"
        "  int errBase = 0, evtBase = 0;\n"
        "  int attrFull[20], attrDepth[10], attrDb[6], attrMin[4];\n"
        "  int n;\n"
        "  XVisualInfo *visP = NULL;\n\n"
        "  if (! glXQueryExtension(dpy, &errBase, &evtBase)) {\n"
        "    fprintf(stderr, \"MotOGL: GLX extension not available on display %s\\n\",\n"
        "        DisplayString(dpy) ? DisplayString(dpy) : \"(null)\");\n"
        "    return NULL;\n"
        "  }\n\n"
        "  if (! stereo) {\n"
        "    XVisualInfo tmpl;\n"
        "    int nvis = 0;\n"
        "    tmpl.visualid = XVisualIDFromVisual(DefaultVisual(dpy, DefaultScreen(dpy)));\n"
        "    XVisualInfo *dv = XGetVisualInfo(dpy, VisualIDMask, &tmpl, &nvis);\n"
        "    if (dv != NULL) {\n"
        "      int useGl = 0, rgba = 0;\n"
        "      if (glXGetConfig(dpy, dv, GLX_USE_GL, &useGl) == 0 && useGl &&\n"
        "          glXGetConfig(dpy, dv, GLX_RGBA, &rgba) == 0 && rgba) {\n"
        "        return dv;\n"
        "      }\n"
        "      XFree(dv);\n"
        "    }\n"
        "  }\n\n"
        "  n = 0;\n"
        "  attrFull[n++] = GLX_RGBA;\n"
        "  attrFull[n++] = GLX_DOUBLEBUFFER;\n"
        "  if (stereo)\n"
        "    attrFull[n++] = GLX_STEREO;\n"
        "  attrFull[n++] = GLX_RED_SIZE; attrFull[n++] = 1;\n"
        "  attrFull[n++] = GLX_GREEN_SIZE; attrFull[n++] = 1;\n"
        "  attrFull[n++] = GLX_BLUE_SIZE; attrFull[n++] = 1;\n"
        "  attrFull[n++] = GLX_DEPTH_SIZE; attrFull[n++] = 1;\n"
        "  attrFull[n++] = None;\n"
        "  visP = glXChooseVisual(dpy, DefaultScreen(dpy), attrFull);\n"
        "  if (visP != NULL || stereo)\n"
        "    return visP;\n\n"
        "  n = 0;\n"
        "  attrDepth[n++] = GLX_RGBA;\n"
        "  attrDepth[n++] = GLX_DOUBLEBUFFER;\n"
        "  attrDepth[n++] = GLX_DEPTH_SIZE; attrDepth[n++] = 1;\n"
        "  attrDepth[n++] = None;\n"
        "  visP = glXChooseVisual(dpy, DefaultScreen(dpy), attrDepth);\n"
        "  if (visP != NULL)\n"
        "    return visP;\n\n"
        "  n = 0;\n"
        "  attrDb[n++] = GLX_RGBA;\n"
        "  attrDb[n++] = GLX_DOUBLEBUFFER;\n"
        "  attrDb[n++] = None;\n"
        "  visP = glXChooseVisual(dpy, DefaultScreen(dpy), attrDb);\n"
        "  if (visP != NULL)\n"
        "    return visP;\n\n"
        "  n = 0;\n"
        "  attrMin[n++] = GLX_RGBA;\n"
        "  attrMin[n++] = None;\n"
        "  visP = glXChooseVisual(dpy, DefaultScreen(dpy), attrMin);\n"
        "  if (visP == NULL)\n"
        "    fprintf(stderr, \"MotOGL: glXChooseVisual returned NULL on screen %d\\n\",\n"
        "        DefaultScreen(dpy));\n"
        "  return visP;\n"
        "}"
    ),
    ms,
    flags=re.S,
)
ms = ms.replace(
    "  if (visP == NULL)\n    return IO_RES_ERR;",
    "  if (visP == NULL) {\n    fprintf(stderr, \"MotOGL: no compatible GLX visual found\\n\");\n    return IO_RES_ERR;\n  }",
)
ms = ms.replace("glW = GLwCreateMDrawingArea(", "SavedVisP = visP;\n  glW = GLwCreateMDrawingArea(")
ms = ms.replace(
    "  if (glW == 0)\n    return IO_RES_ERR;",
    "  if (glW == 0) {\n    fprintf(stderr, \"MotOGL: GLwCreateMDrawingArea failed\\n\");\n    return IO_RES_ERR;\n  }",
)
ms = ms.replace(
    "  windows[0] = XtWindow(glW);\n  windows[1] = XtWindow(topW);\n  XSetWMColormapWindows(XtDisplay(topW), XtWindow(topW), windows, 2);",
    "  if (XtWindow(glW) != 0 && XtWindow(topW) != 0) {\n    windows[0] = XtWindow(glW);\n    windows[1] = XtWindow(topW);\n    XSetWMColormapWindows(XtDisplay(topW), XtWindow(topW), windows, 2);\n  }",
)
ms = ms.replace(
    "XtVaGetValues(w, GLwNvisualInfo, &visP, NULL);\n    glxContext = glXCreateContext(dpy, visP, NULL, True);",
    "visP = SavedVisP;\n    glxContext = glXCreateContext(dpy, visP, NULL, True);\n    if (glxContext == NULL)\n      glxContext = glXCreateContext(dpy, visP, NULL, False);\n    if (glxContext == NULL) {\n      fprintf(stderr, \"MotOGL: glXCreateContext failed\\n\");\n      return IO_RES_ERR;\n    }",
)
ms = ms.replace(
    "  glXMakeCurrent(dpy, XtWindow(w), glxContext);",
    "  if (! glXMakeCurrent(dpy, XtWindow(w), glxContext)) {\n    fprintf(stderr, \"MotOGL: glXMakeCurrent failed\\n\");\n    return IO_RES_ERR;\n  }",
)
mot.write_text(ms)
PY

echo "[4/6] Génération de makedef pour Clang macOS 26+ ($ARCH)..."
if [ "$USE_HOMEBREW_MESA" = "1" ]; then
  GL_CPPFLAGS="-I$BREW_PREFIX/opt/mesa/include -I$BREW_PREFIX/opt/mesa-glu/include"
  GL_LIBDIR="-L$BREW_PREFIX/opt/mesa/lib -L$BREW_PREFIX/opt/mesa-glu/lib"
  OPENGL_INC="-I$BREW_PREFIX/opt/mesa/include -I$BREW_PREFIX/opt/mesa-glu/include"
else
  GL_CPPFLAGS="-I/opt/X11/include"
  GL_LIBDIR="-L/opt/X11/lib"
  OPENGL_INC="-I/opt/X11/include"
fi

cat > makedef <<EOF
MOLMOL_ROOT = $WORKDIR
TOOLSDIR    = $WORKDIR/tools
SGDIR       = $WORKDIR/sg

TIFFDIR = $BREW_PREFIX/opt/libtiff
JPEGDIR = $BREW_PREFIX/opt/jpeg-turbo
PNGDIR  = $BREW_PREFIX/opt/libpng

MCPPFLAGS = -I$WORKDIR/compat $GL_CPPFLAGS -I$BREW_PREFIX/include -I/opt/X11/include \
            -D__APPLE__ -DNMR \
            -DTIFF_SUPPORT -DJPEG_SUPPORT -DPNG_SUPPORT \
            -DSG_DEV_OGL -DSG_DEV_NO -DSG_DEV_X11 -DSG_DEV_PS -DSG_DEV_CPS \
            -DSG_DEV_POV -DSG_DEV_RIB -DSG_DEV_VRML1 -DSG_DEV_VRML2 -DSG_DEV_FM3 -DSG_DEV_FM4
MCFLAGS   = -arch $ARCH -g -O2 -Wno-implicit-function-declaration -Wno-implicit-int \
            -Wno-int-conversion -Wno-incompatible-pointer-types \
            -Wno-incompatible-function-pointer-types -Wno-return-type \
            -Wno-deprecated-non-prototype
CC        = clang
RANLIB    = true
AR        = ar
WAIT      =

SGDEVDIR  = ogl no x11 ps pov rib vrml1 vrml2 fm
SGDEVDEF  =
PUDEVDIR  = motif tty
PUDEVDEF  = -DPU_DEV_MOTIF -DPU_DEV_TTY
IODEVDIR  = motogl motx11 ttyno
IODEVDEF  = -DIO_DEV_MOTIF_OGL -DIO_DEV_MOTIF_X11 -DIO_DEV_TTY_NO
MOTIFDEF  = -I$BREW_PREFIX/opt/openmotif/include -I$BREW_PREFIX/include -I/opt/X11/include
OPENGLDEF = $OPENGL_INC
IMGDEF    = -DTIFF_SUPPORT -DJPEG_SUPPORT -DPNG_SUPPORT
IMGINCL   = -I$BREW_PREFIX/opt/libtiff/include -I$BREW_PREFIX/opt/jpeg-turbo/include -I$BREW_PREFIX/opt/libpng/include
IMGLIB    =
SYSLIB    = -L$BREW_PREFIX/opt/libtiff/lib -ltiff -L$BREW_PREFIX/opt/jpeg-turbo/lib -ljpeg -L$BREW_PREFIX/opt/libpng/lib -lpng -lz \
            -L$BREW_PREFIX/opt/openmotif/lib -L$BREW_PREFIX/lib $GL_LIBDIR \
            -lXm -lXt -lXmu -lX11 -lXext -lGLU -lGL -lm
EOF

echo "[5/6] Compilation native arm64 (tools -> sg -> src -> indexation ranlib -> molmol)..."
make -C tools -j"$(sysctl -n hw.ncpu)"
make -C sg -j1
for d in os fileio attr data expr prim calc pudev motif tty iodev motogl motx11 ttyno graph ui cmdio cmddial cmdmisc cmdattr cmdrep cmdprop cmdprim cmdanim cmdstruc cmdcalc cmdfig cip; do
  make -C "src/$d" -j"$(sysctl -n hw.ncpu)"
done

echo "Assemblage des archives statiques Mach-O (libtool -static)..."
rm -f tools/lib/libtools.a sg/lib/libsg.a lib/*.a
/usr/bin/libtool -static -o tools/lib/libtools.a tools/src/*.o
/usr/bin/libtool -static -o sg/lib/libsg.a \
  sg/src/sgdev/*.o sg/src/def/*.o sg/src/pick/*.o sg/src/range/*.o \
  sg/src/ogl/*.o sg/src/no/*.o sg/src/x11/*.o sg/src/ps/*.o \
  sg/src/pov/*.o sg/src/rib/*.o sg/src/vrml1/*.o sg/src/vrml2/*.o sg/src/fm/*.o
/usr/bin/libtool -static -o lib/libos.a src/os/*.o
/usr/bin/libtool -static -o lib/libfileio.a src/fileio/*.o
/usr/bin/libtool -static -o lib/libattr.a src/attr/*.o
/usr/bin/libtool -static -o lib/libdata.a src/data/*.o src/expr/*.o
/usr/bin/libtool -static -o lib/libprim.a src/prim/*.o
/usr/bin/libtool -static -o lib/libcalc.a src/calc/*.o
/usr/bin/libtool -static -o lib/libpu.a src/pudev/*.o src/motif/*.o src/tty/*.o
/usr/bin/libtool -static -o lib/libio.a src/iodev/*.o src/motogl/*.o src/motx11/*.o src/ttyno/*.o
/usr/bin/libtool -static -o lib/libgraph.a src/graph/*.o
/usr/bin/libtool -static -o lib/libui.a src/ui/*.o
/usr/bin/libtool -static -o lib/libcmd.a src/cmd*/*.o
/usr/bin/libtool -static -o lib/libcip.a src/cip/*.o

make -C src/main

echo "[6/6] Création du paquet macOS ~/Applications/MOLMOL.app..."
rm -rf "$PREFIX"
mkdir -p "$PREFIX"
cp -R "$WORKDIR"/* "$PREFIX/"
cp "$WORKDIR/src/main/molmol" "$PREFIX/molmol.bin"
chmod +x "$PREFIX/molmol.bin"

APP_DIR="$HOME/Applications/MOLMOL.app"
rm -rf "$APP_DIR"
mkdir -p "$APP_DIR/Contents/MacOS"
cat > "$APP_DIR/Contents/MacOS/MOLMOL" <<EOF
#!/usr/bin/env bash
PREV_IGLX="\$(defaults read org.xquartz.X11 enable_iglx 2>/dev/null || echo 0)"
defaults write org.xquartz.X11 enable_iglx -bool true 2>/dev/null || true
if [ "\$PREV_IGLX" != "1" ] && pgrep -x X11.bin >/dev/null 2>&1; then
  osascript -e 'tell application "XQuartz" to quit' >/dev/null 2>&1 || killall X11.bin Xquartz 2>/dev/null || true
  sleep 1
fi
open -a XQuartz
if [ -z "\${DISPLAY:-}" ]; then
  for _i in 1 2 3 4 5 6 7 8 9 10; do
    [ -S /tmp/.X11-unix/X0 ] && break
    sleep 0.5
  done
  export DISPLAY=:0
fi
if [ "$USE_HOMEBREW_MESA" = "0" ]; then
  export LIBGL_ALWAYS_INDIRECT=1
fi
export MOLMOLHOME="$PREFIX"
export MOLMOLDEV="Motif/OpenGL"
export XAPPLRESDIR="$PREFIX/setup"
if ! "$PREFIX/molmol.bin" "\$@"; then
  echo "Motif/OpenGL indisponible sur cette session XQuartz — basculement vers Motif/X11..."
  export MOLMOLDEV="Motif/X11"
  exec "$PREFIX/molmol.bin" "\$@"
fi
EOF
chmod +x "$APP_DIR/Contents/MacOS/MOLMOL"

echo "Terminé ! Ouvrez $HOME/Applications/MOLMOL.app"
