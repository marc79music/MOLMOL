# Microsoft Developer Studio Project File - Name="pu" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Static Library" 0x0104

CFG=pu - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "pu.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "pu.mak" CFG="pu - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "pu - Win32 Release" (based on "Win32 (x86) Static Library")
!MESSAGE "pu - Win32 Debug" (based on "Win32 (x86) Static Library")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "pu - Win32 Release"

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
# ADD CPP /nologo /W3 /GX- /O2 /I "..\..\winclude" /I "..\..\tools\include" /I "..\..\include" /D "NDEBUG" /D "_LIB" /D "WIN32" /D "_MBCS" /D sqrtf=(float)sqrt /D expf=(float)exp /D logf=(float)log /D powf=(float)pow /D sinf=(float)sin /D cosf=(float)cos /D tanf=(float)tan /D asinf=(float)asin /D acosf=(float)acos /D atanf=(float)atan /D atan2f=(float)atan2 /D fabsf=(float)fabs /D ceilf=(float)ceil /YX /FD /c
# ADD BASE RSC /l 0x409 /d "NDEBUG"
# ADD RSC /l 0x409 /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LIB32=link.exe -lib
# ADD BASE LIB32 /nologo
# ADD LIB32 /nologo

!ELSEIF  "$(CFG)" == "pu - Win32 Debug"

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
# ADD BASE CPP /nologo /W3 /Gm /GX /ZI /Od /D "WIN32" /D "_DEBUG" /D "_MBCS" /D "_LIB" /YX /FD /GZ  /c
# ADD CPP /nologo /W3 /Gm /GX- /ZI /Od /I "..\..\winclude" /I "..\..\tools\include" /I "..\..\include" /D "_DEBUG" /D "_LIB" /D "WIN32" /D "_MBCS" /D sqrtf=(float)sqrt /D expf=(float)exp /D logf=(float)log /D powf=(float)pow /D sinf=(float)sin /D cosf=(float)cos /D tanf=(float)tan /D asinf=(float)asin /D acosf=(float)acos /D atanf=(float)atan /D atan2f=(float)atan2 /D fabsf=(float)fabs /D ceilf=(float)ceil /YX /FD /GZ  /c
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

# Name "pu - Win32 Release"
# Name "pu - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;rc;def;r;odl;idl;hpj;bat"
# Begin Source File

SOURCE=..\pudev\PuBusy.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuCB.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuCmdField.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuDev.c
# ADD CPP /D "PU_DEV_WIN" /D "PU_DEV_TTY"
# End Source File
# Begin Source File

SOURCE=..\pudev\PuDial.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuEvent.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuExtIn.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuHelp.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuInit.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuMainW.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuMenu.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuMsg.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuTextW.c
# End Source File
# Begin Source File

SOURCE=..\pudev\PuVal.c
# End Source File
# Begin Source File

SOURCE=..\tty\TTY.c
# End Source File
# Begin Source File

SOURCE=..\tty\TTYDev.c
# End Source File
# Begin Source File

SOURCE=..\win\WinDev.c
# End Source File
# Begin Source File

SOURCE=..\win\WinDial.c
# End Source File
# Begin Source File

SOURCE=..\win\WinEvent.c
# End Source File
# Begin Source File

SOURCE=..\win\WinExtIn.c
# End Source File
# Begin Source File

SOURCE=..\win\WinHelp.c
# End Source File
# Begin Source File

SOURCE=..\win\WinInit.c
# End Source File
# Begin Source File

SOURCE=..\win\WinMainW.c
# End Source File
# Begin Source File

SOURCE=..\win\WinMenu.c
# End Source File
# Begin Source File

SOURCE=..\win\WinMsg.c
# End Source File
# Begin Source File

SOURCE=..\win\WinPlace.c
# End Source File
# Begin Source File

SOURCE=..\win\WinText.c
# End Source File
# Begin Source File

SOURCE=..\win\WinTextW.c
# End Source File
# End Group
# Begin Group "Header Files"

# PROP Default_Filter "h;hpp;hxx;hm;inl"
# Begin Source File

SOURCE=..\tty\tty.h
# End Source File
# Begin Source File

SOURCE=..\win\win_dial.h
# End Source File
# Begin Source File

SOURCE=..\win\win_event.h
# End Source File
# Begin Source File

SOURCE=..\win\win_ext_in.h
# End Source File
# Begin Source File

SOURCE=..\win\win_help.h
# End Source File
# Begin Source File

SOURCE=..\win\win_init.h
# End Source File
# Begin Source File

SOURCE=..\win\win_main_w.h
# End Source File
# Begin Source File

SOURCE=..\win\win_menu.h
# End Source File
# Begin Source File

SOURCE=..\win\win_msg.h
# End Source File
# Begin Source File

SOURCE=..\win\win_place.h
# End Source File
# Begin Source File

SOURCE=..\win\win_text.h
# End Source File
# Begin Source File

SOURCE=..\win\win_text_w.h
# End Source File
# End Group
# End Target
# End Project
