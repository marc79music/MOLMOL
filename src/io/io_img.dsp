# Microsoft Developer Studio Project File - Name="io" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Static Library" 0x0104

CFG=io - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "io.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "io.mak" CFG="io - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "io - Win32 Release" (based on "Win32 (x86) Static Library")
!MESSAGE "io - Win32 Debug" (based on "Win32 (x86) Static Library")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "io - Win32 Release"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 0
# PROP BASE Output_Dir "Release"
# PROP BASE Intermediate_Dir "Release"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 0
# PROP Output_Dir "Release"
# PROP Intermediate_Dir "Release"
# PROP Target_Dir ""
# ADD BASE CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_MBCS" /D "_LIB" /YX /FD /c
# ADD CPP /nologo /W3 /GX- /O2 /I "..\..\winclude" /I "..\..\tools\include" /I "..\..\sg\include" /I "..\..\include" /D "NDEBUG" /D "_LIB" /D "WIN32" /D "_MBCS" /D sqrtf=(float)sqrt /D expf=(float)exp /D logf=(float)log /D powf=(float)pow /D sinf=(float)sin /D cosf=(float)cos /D tanf=(float)tan /D asinf=(float)asin /D acosf=(float)acos /D atanf=(float)atan /D atan2f=(float)atan2 /D fabsf=(float)fabs /D ceilf=(float)ceil /YX /FD /c
# ADD BASE RSC /l 0x409 /d "NDEBUG"
# ADD RSC /l 0x409 /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LIB32=link.exe -lib
# ADD BASE LIB32 /nologo
# ADD LIB32 /nologo

!ELSEIF  "$(CFG)" == "io - Win32 Debug"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 1
# PROP BASE Output_Dir "Debug"
# PROP BASE Intermediate_Dir "Debug"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 1
# PROP Output_Dir "Debug"
# PROP Intermediate_Dir "Debug"
# PROP Target_Dir ""
# ADD BASE CPP /nologo /W3 /Gm /GX /ZI /Od /D "WIN32" /D "_DEBUG" /D "_MBCS" /D "_LIB" /YX /FD /GZ /c
# ADD CPP /nologo /W3 /Gm /GX- /ZI /Od /I "..\..\winclude" /I "..\..\tools\include" /I "..\..\sg\include" /I "..\..\include" /D "_DEBUG" /D "_LIB" /D "WIN32" /D "_MBCS" /D sqrtf=(float)sqrt /D expf=(float)exp /D logf=(float)log /D powf=(float)pow /D sinf=(float)sin /D cosf=(float)cos /D tanf=(float)tan /D asinf=(float)asin /D acosf=(float)acos /D atanf=(float)atan /D atan2f=(float)atan2 /D fabsf=(float)fabs /D ceilf=(float)ceil /YX /FD /GZ /c
# ADD BASE RSC /l 0x409 /d "_DEBUG"
# ADD RSC /l 0x409 /d "_DEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LIB32=link.exe -lib
# ADD BASE LIB32 /nologo
# ADD LIB32 /nologo

!ENDIF 

# Begin Target

# Name "io - Win32 Release"
# Name "io - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;rc;def;r;odl;idl;hpj;bat"
# Begin Source File

SOURCE=..\iodev\IODev.c
# ADD CPP /D "IO_DEV_WIN_OGL" /D "IO_DEV_TTY_NO"
# End Source File
# Begin Source File

SOURCE=..\iodev\IOError.c
# End Source File
# Begin Source File

SOURCE=..\ttyno\TTYNO.c
# End Source File
# Begin Source File

SOURCE=..\ttyno\TTYNODev.c
# End Source File
# Begin Source File

SOURCE=..\winogl\WinOGL.c
# End Source File
# Begin Source File

SOURCE=..\winogl\WinOGLDev.c
# End Source File
# Begin Source File

SOURCE=..\winogl\WinOGLDump.c
# ADD CPP /I "C:\imglib\tiff-v3.5.7\libtiff" /I "C:\imglib\jpeg-6b" /I "C:\imglib\libpng-1.2.5" /I "C:\imglib\zlib-1.1.4" /D "TIFF_SUPPORT" /D "JPEG_SUPPORT" /D "PNG_SUPPORT"
# End Source File
# End Group
# Begin Group "Header Files"

# PROP Default_Filter "h;hpp;hxx;hm;inl"
# Begin Source File

SOURCE=..\ttyno\ttyno.h
# End Source File
# Begin Source File

SOURCE=..\winogl\winogl.h
# End Source File
# Begin Source File

SOURCE=..\winogl\winogl_int.h
# End Source File
# End Group
# End Target
# End Project
