#!/usr/bin/env bash
# ==============================================================================
# MOLMOL (dépôt https://github.com/marc79music/MOLMOL)
# Compilation native vérifiée pour Ubuntu 22.04 LTS, 24.04 LTS et versions supérieures
# Corrige : CRLF Windows (code + setup), GFile.c (strerror/GFileClose/CRLF),
#           UiMenu.c, MotifDial.c, MotifMainW.c, MotifText.c, X11Clear.c,
#           MotOGLDump.c (libpng 1.6), compat/values.h, GLwMDrawA/MotOGL.c, GCC 11-15.
# ==============================================================================
set -euo pipefail

PREFIX="/home/quinte98/MOLMOL_INSTALL"
WORKDIR="$HOME/.cache/molmol-marc79-ubuntu"
REPO_URL="https://github.com/marc79music/MOLMOL.git"

echo "[1/6] Installation des dépendances Motif, X11, OpenGL et codecs sur Ubuntu 22+..."
sudo apt-get update
sudo apt-get install -y \
  build-essential git python3 \
  libmotif-dev libxmu-dev libxi-dev libxt-dev libx11-dev libxext-dev \
  libgl1-mesa-dev libglu1-mesa-dev \
  libtiff-dev libjpeg-dev libpng-dev zlib1g-dev

echo "[2/6] Clonage de https://github.com/marc79music/MOLMOL ..."
rm -rf "$WORKDIR"
git clone --depth 1 "$REPO_URL" "$WORKDIR"
cd "$WORKDIR"

echo "[3/6] Normalisation CRLF et application des correctifs C modernes (POSIX/glibc/libpng1.6/Motif)..."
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

HAVE_SYS_GLW=0
if [ -f /usr/include/X11/GLw/GLwMDrawA.h ]; then
  HAVE_SYS_GLW=1
else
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
fi

export HAVE_SYS_GLW
python3 - <<'PY'
import os, pathlib, re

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
    "  windows[0] = XtWindow(glW);\n  windows[1] = XtWindow(topW);\n  XSetWMColormapWindows(XtDisplay(topW), XtWindow(topW), windows, 2);",
    "  if (XtWindow(glW) != 0 && XtWindow(topW) != 0) {\n    windows[0] = XtWindow(glW);\n    windows[1] = XtWindow(topW);\n    XSetWMColormapWindows(XtDisplay(topW), XtWindow(topW), windows, 2);\n  }",
)
if os.environ.get("HAVE_SYS_GLW") != "1":
    ms = ms.replace("static Widget CurrW;", "static Widget CurrW;\nstatic XVisualInfo *SavedVisP = NULL;")
    ms = re.sub(
        r"resizeCB\(Widget w, XtPointer clientData, XtPointer callData\)\s*\{.*?\n\}",
        "resizeCB(Widget w, XtPointer clientData, XtPointer callData)\n{\n  Dimension width = 0, height = 0;\n  XtVaGetValues(w, XmNwidth, &width, XmNheight, &height, NULL);\n  PuCallResizeCB((PuWindow) w, width, height);\n}",
        ms,
        flags=re.S,
    )
    ms = ms.replace("glW = GLwCreateMDrawingArea(", "SavedVisP = visP;\n  glW = GLwCreateMDrawingArea(")
    ms = ms.replace(
        "XtVaGetValues(w, GLwNvisualInfo, &visP, NULL);\n    glxContext = glXCreateContext(dpy, visP, NULL, True);",
        "visP = SavedVisP;\n    glxContext = glXCreateContext(dpy, visP, NULL, True);\n    if (glxContext == NULL)\n      glxContext = glXCreateContext(dpy, visP, NULL, False);\n    if (glxContext == NULL) {\n      fprintf(stderr, \"MotOGL: glXCreateContext failed\\n\");\n      return IO_RES_ERR;\n    }",
    )
else:
    ms = ms.replace(
        "    glxContext = glXCreateContext(dpy, visP, NULL, True);",
        "    glxContext = glXCreateContext(dpy, visP, NULL, True);\n    if (glxContext == NULL)\n      glxContext = glXCreateContext(dpy, visP, NULL, False);\n    if (glxContext == NULL) {\n      fprintf(stderr, \"MotOGL: glXCreateContext failed\\n\");\n      return IO_RES_ERR;\n    }",
    )
ms = ms.replace(
    "  glXMakeCurrent(dpy, XtWindow(w), glxContext);",
    "  if (! glXMakeCurrent(dpy, XtWindow(w), glxContext)) {\n    fprintf(stderr, \"MotOGL: glXMakeCurrent failed\\n\");\n    return IO_RES_ERR;\n  }",
)
mot.write_text(ms)
PY

echo "[4/6] Génération de makedef pour Ubuntu 22+ / 24+..."
cat > makedef <<EOF
MOLMOL_ROOT = $WORKDIR
TOOLSDIR    = $WORKDIR/tools
SGDIR       = $WORKDIR/sg

TIFFDIR = /usr
JPEGDIR = /usr
PNGDIR  = /usr

MCPPFLAGS = -I$WORKDIR/compat -D_POSIX_SOURCE -D_GNU_SOURCE -DNMR \
            -DTIFF_SUPPORT -DJPEG_SUPPORT -DPNG_SUPPORT \
            -DSG_DEV_OGL -DSG_DEV_NO -DSG_DEV_X11 -DSG_DEV_PS -DSG_DEV_CPS \
            -DSG_DEV_POV -DSG_DEV_RIB -DSG_DEV_VRML1 -DSG_DEV_VRML2 -DSG_DEV_FM3 -DSG_DEV_FM4
MCFLAGS   = -g -O2 -fPIC -Wno-implicit-function-declaration -Wno-implicit-int \
            -Wno-int-conversion -Wno-incompatible-pointer-types -Wno-return-type \
            -include sys/sysmacros.h
CC        = gcc
RANLIB    = ranlib
AR        = ar
WAIT      =

SGDEVDIR  = ogl no x11 ps pov rib vrml1 vrml2 fm
SGDEVDEF  =
PUDEVDIR  = motif tty
PUDEVDEF  = -DPU_DEV_MOTIF -DPU_DEV_TTY
IODEVDIR  = motogl motx11 ttyno
IODEVDEF  = -DIO_DEV_MOTIF_OGL -DIO_DEV_MOTIF_X11 -DIO_DEV_TTY_NO
MOTIFDEF  = -I/usr/include -I/usr/include/Xm
OPENGLDEF = -I/usr/include
IMGDEF    = -DTIFF_SUPPORT -DJPEG_SUPPORT -DPNG_SUPPORT
IMGINCL   =
IMGLIB    =
SYSLIB    = -ltiff -ljpeg -lpng -lz \
            -L/usr/lib/x86_64-linux-gnu -L/usr/lib/aarch64-linux-gnu \
            -lXm -lXt -lXmu -lX11 -lXext -lGLU -lGL -lm
EOF

echo "[5/6] Compilation (tools -> sg -> src, séquentiel pour ar/ranlib)..."
make -C tools -j"$(nproc)"
make -C sg -j1
make -C src -j1

echo "[6/6] Installation dans $PREFIX et création du lanceur..."
sudo rm -rf "$PREFIX"
sudo mkdir -p "$PREFIX"
sudo cp -r "$WORKDIR"/* "$PREFIX/"
sudo cp "$WORKDIR/src/main/molmol" "$PREFIX/molmol.bin"
sudo chmod +x "$PREFIX/molmol.bin"

sudo tee /usr/local/bin/molmol >/dev/null <<EOF
#!/usr/bin/env bash
export MOLMOLHOME="$PREFIX"
export MOLMOLDEV="Motif/OpenGL"
export XAPPLRESDIR="$PREFIX/setup"
if ! "$PREFIX/molmol.bin" "\$@"; then
  echo "Motif/OpenGL indisponible — basculement vers Motif/X11..."
  export MOLMOLDEV="Motif/X11"
  exec "$PREFIX/molmol.bin" "\$@"
fi
EOF
sudo chmod +x /usr/local/bin/molmol

sudo tee /usr/share/applications/molmol.desktop >/dev/null <<EOF
[Desktop Entry]
Name=MOLMOL
Comment=Station graphique moléculaire et RMN (marc79music/MOLMOL)
Exec=/usr/local/bin/molmol
Terminal=false
Type=Application
Categories=Science;Chemistry;Biology;
EOF

echo "Compilation et installation réussies ! Exécutez : molmol"
