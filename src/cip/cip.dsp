# Microsoft Developer Studio Project File - Name="cip" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Static Library" 0x0104

CFG=cip - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "cip.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "cip.mak" CFG="cip - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "cip - Win32 Release" (based on "Win32 (x86) Static Library")
!MESSAGE "cip - Win32 Debug" (based on "Win32 (x86) Static Library")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "cip - Win32 Release"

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

!ELSEIF  "$(CFG)" == "cip - Win32 Debug"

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

# Name "cip - Win32 Release"
# Name "cip - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;rc;def;r;odl;idl;hpj;bat"
# Begin Source File

SOURCE=.\Arg.c
# End Source File
# Begin Source File

SOURCE=.\Cip.c
# ADD CPP /D "NO_EXT_CMD"
# End Source File
# Begin Source File

SOURCE=.\DrawobjCmd.c
# End Source File
# Begin Source File

SOURCE=.\History.c
# End Source File
# Begin Source File

SOURCE=.\SelHistory.c
# End Source File
# Begin Source File

SOURCE=.\TextCmd.c
# End Source File
# End Group
# Begin Group "Header Files"

# PROP Default_Filter "h;hpp;hxx;hm;inl"
# Begin Source File

SOURCE=.\arg_p.h
# End Source File
# Begin Source File

SOURCE=.\cmd_p.h
# End Source File
# Begin Source File

SOURCE=.\cmd_tab.h
# End Source File
# Begin Source File

SOURCE=.\drawobj_cmd.h
# End Source File
# Begin Source File

SOURCE=.\sel_history.h
# End Source File
# Begin Source File

SOURCE=.\text_cmd.h
# End Source File
# End Group
# End Target
# End Project
