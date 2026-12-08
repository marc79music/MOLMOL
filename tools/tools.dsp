# Microsoft Developer Studio Project File - Name="tools" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Static Library" 0x0104

CFG=tools - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "tools.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "tools.mak" CFG="tools - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "tools - Win32 Release" (based on "Win32 (x86) Static Library")
!MESSAGE "tools - Win32 Debug" (based on "Win32 (x86) Static Library")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "tools - Win32 Release"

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
# ADD CPP /nologo /W3 /GX- /O2 /I "..\winclude" /I ".\include" /D "NDEBUG" /D "_LIB" /D "WIN32" /D "_MBCS" /D sqrtf=(float)sqrt /D expf=(float)exp /D logf=(float)log /D powf=(float)pow /D sinf=(float)sin /D cosf=(float)cos /D tanf=(float)tan /D asinf=(float)asin /D acosf=(float)acos /D atanf=(float)atan /D atan2f=(float)atan2 /D fabsf=(float)fabs /D ceilf=(float)ceil /YX /FD /c
# ADD BASE RSC /l 0x409 /d "NDEBUG"
# ADD RSC /l 0x409 /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LIB32=link.exe -lib
# ADD BASE LIB32 /nologo
# ADD LIB32 /nologo

!ELSEIF  "$(CFG)" == "tools - Win32 Debug"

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
# ADD CPP /nologo /W3 /Gm /GX- /ZI /Od /I "..\winclude" /I ".\include" /D "_DEBUG" /D "_LIB" /D "WIN32" /D "_MBCS" /D sqrtf=(float)sqrt /D expf=(float)exp /D logf=(float)log /D powf=(float)pow /D sinf=(float)sin /D cosf=(float)cos /D tanf=(float)tan /D asinf=(float)asin /D acosf=(float)acos /D atanf=(float)atan /D atan2f=(float)atan2 /D fabsf=(float)fabs /D ceilf=(float)ceil /YX /FD /GZ  /c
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

# Name "tools - Win32 Release"
# Name "tools - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;rc;def;r;odl;idl;hpj;bat"
# Begin Source File

SOURCE=.\src\Break.c
# End Source File
# Begin Source File

SOURCE=.\src\Callback.c
# End Source File
# Begin Source File

SOURCE=.\src\Cluster.c
# End Source File
# Begin Source File

SOURCE=.\src\CubicSpline.c
# End Source File
# Begin Source File

SOURCE=.\src\DStr.c
# End Source File
# Begin Source File

SOURCE=.\src\EllInteg.c
# End Source File
# Begin Source File

SOURCE=.\src\FileName.c
# End Source File
# Begin Source File

SOURCE=.\src\FitCylinder.c
# End Source File
# Begin Source File

SOURCE=.\src\Grid.c
# End Source File
# Begin Source File

SOURCE=.\src\Hashtab.c
# End Source File
# Begin Source File

SOURCE=.\src\IsoSurface.c
# End Source File
# Begin Source File

SOURCE=.\src\LeastSqr.c
# End Source File
# Begin Source File

SOURCE=.\src\Linlist.c
# End Source File
# Begin Source File

SOURCE=.\src\MapCoord.c
# End Source File
# Begin Source File

SOURCE=.\src\MatVec.c
# End Source File
# Begin Source File

SOURCE=.\src\Potential.c
# End Source File
# Begin Source File

SOURCE=.\src\PrincipAxis.c
# End Source File
# Begin Source File

SOURCE=.\src\RandNum.c
# End Source File
# Begin Source File

SOURCE=.\src\RectSet.c
# End Source File
# Begin Source File

SOURCE=.\src\SimulAnneal.c
# End Source File
# Begin Source File

SOURCE=.\src\SingVal.c
# End Source File
# Begin Source File

SOURCE=.\src\Sphere.c
# End Source File
# Begin Source File

SOURCE=.\src\StrMatch.c
# End Source File
# Begin Source File

SOURCE=.\src\StrTab.c
# End Source File
# Begin Source File

SOURCE=.\src\SurfaceDots.c
# End Source File
# Begin Source File

SOURCE=.\src\SurfaceSolid.c
# End Source File
# Begin Source File

SOURCE=.\src\SurfCheck.c
# End Source File
# Begin Source File

SOURCE=.\src\TrackBall.c
# End Source File
# Begin Source File

SOURCE=.\src\Tree.c
# End Source File
# End Group
# Begin Group "Header Files"

# PROP Default_Filter "h;hpp;hxx;hm;inl"
# Begin Source File

SOURCE=.\include\bool.h
# End Source File
# Begin Source File

SOURCE=.\include\break.h
# End Source File
# Begin Source File

SOURCE=.\include\callback.h
# End Source File
# Begin Source File

SOURCE=.\include\cluster.h
# End Source File
# Begin Source File

SOURCE=.\include\cubic_spline.h
# End Source File
# Begin Source File

SOURCE=.\include\dstr.h
# End Source File
# Begin Source File

SOURCE=.\include\ell_integ.h
# End Source File
# Begin Source File

SOURCE=.\include\file_name.h
# End Source File
# Begin Source File

SOURCE=.\include\fit_cylinder.h
# End Source File
# Begin Source File

SOURCE=.\include\grid.h
# End Source File
# Begin Source File

SOURCE=.\include\hashtab.h
# End Source File
# Begin Source File

SOURCE=.\include\iso_surface.h
# End Source File
# Begin Source File

SOURCE=.\include\least_sqr.h
# End Source File
# Begin Source File

SOURCE=.\include\linlist.h
# End Source File
# Begin Source File

SOURCE=.\include\map_coord.h
# End Source File
# Begin Source File

SOURCE=.\include\mat_vec.h
# End Source File
# Begin Source File

SOURCE=.\include\potential.h
# End Source File
# Begin Source File

SOURCE=.\include\princip_axis.h
# End Source File
# Begin Source File

SOURCE=.\include\rand_num.h
# End Source File
# Begin Source File

SOURCE=.\include\rect_set.h
# End Source File
# Begin Source File

SOURCE=.\include\simul_anneal.h
# End Source File
# Begin Source File

SOURCE=.\include\sing_val.h
# End Source File
# Begin Source File

SOURCE=.\include\sphere.h
# End Source File
# Begin Source File

SOURCE=.\include\strmatch.h
# End Source File
# Begin Source File

SOURCE=.\include\strtab.h
# End Source File
# Begin Source File

SOURCE=.\include\surf_check.h
# End Source File
# Begin Source File

SOURCE=.\include\surface.h
# End Source File
# Begin Source File

SOURCE=.\include\track_ball.h
# End Source File
# Begin Source File

SOURCE=.\include\tree.h
# End Source File
# End Group
# End Target
# End Project
