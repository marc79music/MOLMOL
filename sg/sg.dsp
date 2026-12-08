# Microsoft Developer Studio Project File - Name="sg" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Static Library" 0x0104

CFG=sg - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "sg.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "sg.mak" CFG="sg - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "sg - Win32 Release" (based on "Win32 (x86) Static Library")
!MESSAGE "sg - Win32 Debug" (based on "Win32 (x86) Static Library")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "sg - Win32 Release"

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
# ADD CPP /nologo /W3 /GX- /O2 /I "..\winclude" /I "..\tools\include" /I ".\include" /D "NDEBUG" /D "_LIB" /D "WIN32" /D "_MBCS" /D sqrtf=(float)sqrt /D expf=(float)exp /D logf=(float)log /D powf=(float)pow /D sinf=(float)sin /D cosf=(float)cos /D tanf=(float)tan /D asinf=(float)asin /D acosf=(float)acos /D atanf=(float)atan /D atan2f=(float)atan2 /D fabsf=(float)fabs /D ceilf=(float)ceil /YX /FD /c
# ADD BASE RSC /l 0x409 /d "NDEBUG"
# ADD RSC /l 0x409 /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LIB32=link.exe -lib
# ADD BASE LIB32 /nologo
# ADD LIB32 /nologo

!ELSEIF  "$(CFG)" == "sg - Win32 Debug"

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
# ADD CPP /nologo /W3 /Gm /GX- /ZI /Od /I "..\winclude" /I "..\tools\include" /I ".\include" /D "_DEBUG" /D "_LIB" /D "WIN32" /D "_MBCS" /D sqrtf=(float)sqrt /D expf=(float)exp /D logf=(float)log /D powf=(float)pow /D sinf=(float)sin /D cosf=(float)cos /D tanf=(float)tan /D asinf=(float)asin /D acosf=(float)acos /D atanf=(float)atan /D atan2f=(float)atan2 /D fabsf=(float)fabs /D ceilf=(float)ceil /YX /FD /GZ  /c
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

# Name "sg - Win32 Release"
# Name "sg - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;rc;def;r;odl;idl;hpj;bat"
# Begin Source File

SOURCE=.\src\def\Def.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefCircle.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefHidden.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefLine.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefMarker.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefMesh.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefPoly.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefPrec.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefShade.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefSphere.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefText.c
# End Source File
# Begin Source File

SOURCE=.\src\def\DefTransf.c
# End Source File
# Begin Source File

SOURCE=.\src\fm\FMCircle.c
# End Source File
# Begin Source File

SOURCE=.\src\fm\FMColor.c
# End Source File
# Begin Source File

SOURCE=.\src\fm\FMDev.c
# End Source File
# Begin Source File

SOURCE=.\src\fm\FMFrame.c
# End Source File
# Begin Source File

SOURCE=.\src\fm\FMInit.c
# End Source File
# Begin Source File

SOURCE=.\src\fm\FMLine.c
# End Source File
# Begin Source File

SOURCE=.\src\fm\FMPoly.c
# End Source File
# Begin Source File

SOURCE=.\src\fm\FMText.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\MPOVMesh.c
# End Source File
# Begin Source File

SOURCE=.\src\no\NO.c
# End Source File
# Begin Source File

SOURCE=.\src\no\NODev.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLClear.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLColor.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLDev.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLFeature.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLInit.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLLight.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLLine.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLMarker.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLMesh.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLObj.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLPoly.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLStereo.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLText.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLTransf.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLUtil.c
# End Source File
# Begin Source File

SOURCE=.\src\ogl\OGLView.c
# End Source File
# Begin Source File

SOURCE=.\src\pick\Pick.c
# End Source File
# Begin Source File

SOURCE=.\src\pick\PickDev.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVColor.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVDev.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVFrame.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVInit.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVLight.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVLine.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVMarker.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVPoly.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVShape.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVText.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVUtil.c
# End Source File
# Begin Source File

SOURCE=.\src\pov\POVView.c
# End Source File
# Begin Source File

SOURCE=.\src\ps\PSCircle.c
# End Source File
# Begin Source File

SOURCE=.\src\ps\PSColor.c
# End Source File
# Begin Source File

SOURCE=.\src\ps\PSDev.c
# End Source File
# Begin Source File

SOURCE=.\src\ps\PSFrame.c
# End Source File
# Begin Source File

SOURCE=.\src\ps\PSInit.c
# End Source File
# Begin Source File

SOURCE=.\src\ps\PSLine.c
# End Source File
# Begin Source File

SOURCE=.\src\ps\PSPoly.c
# End Source File
# Begin Source File

SOURCE=.\src\ps\PSStereo.c
# End Source File
# Begin Source File

SOURCE=.\src\ps\PSText.c
# End Source File
# Begin Source File

SOURCE=.\src\range\Range.c
# End Source File
# Begin Source File

SOURCE=.\src\range\RangeDev.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBColor.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBDev.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBFrame.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBInit.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBLight.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBLine.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBMarker.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBPoly.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBShape.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBUtil.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBView.c
# End Source File
# Begin Source File

SOURCE=.\src\rib\RIBWorld.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgBuff.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgClear.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgDev.c
# ADD CPP /D "SG_DEV_OGL" /D "SG_DEV_NO" /D "SG_DEV_POV" /D "SG_DEV_RIB" /D "SG_DEV_VRML1" /D "SG_DEV_VRML2" /D "SG_DEV_PS" /D "SG_DEV_CPS" /D "SG_DEV_FM3" /D "SG_DEV_FM4"
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgDraw.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgError.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgInit.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgName.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgObj.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgPick.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgPlot.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgRange.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgSet.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgText.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgTransf.c
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\SgView.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Color.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Dev.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Frame.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Init.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Light.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Line.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Marker.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Poly.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Shape.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Text.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\VRML1Util.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Color.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Dev.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Frame.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Init.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Light.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Line.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Marker.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Poly.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Shape.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Text.c
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\VRML2Util.c
# End Source File
# End Group
# Begin Group "Header Files"

# PROP Default_Filter "h;hpp;hxx;hm;inl"
# Begin Source File

SOURCE=.\src\def\def_hidden.h
# End Source File
# Begin Source File

SOURCE=.\src\def\def_shade.h
# End Source File
# Begin Source File

SOURCE=.\src\def\def_sphere.h
# End Source File
# Begin Source File

SOURCE=.\src\fm\fm_circle.h
# End Source File
# Begin Source File

SOURCE=.\src\fm\fm_color.h
# End Source File
# Begin Source File

SOURCE=.\src\fm\fm_frame.h
# End Source File
# Begin Source File

SOURCE=.\src\fm\fm_init.h
# End Source File
# Begin Source File

SOURCE=.\src\fm\fm_line.h
# End Source File
# Begin Source File

SOURCE=.\src\fm\fm_poly.h
# End Source File
# Begin Source File

SOURCE=.\src\fm\fm_text.h
# End Source File
# Begin Source File

SOURCE=.\src\def\hershey.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\mpov_mesh.h
# End Source File
# Begin Source File

SOURCE=.\src\no\no.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_clear.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_color.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_feature.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_init.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_light.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_line.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_marker.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_mesh.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_obj.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_poly.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_stereo.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_text.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_transf.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_util.h
# End Source File
# Begin Source File

SOURCE=.\src\ogl\ogl_view.h
# End Source File
# Begin Source File

SOURCE=.\src\pick\pick.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_clip.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_color.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_frame.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_init.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_light.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_line.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_marker.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_poly.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_shape.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_text.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_util.h
# End Source File
# Begin Source File

SOURCE=.\src\pov\pov_view.h
# End Source File
# Begin Source File

SOURCE=.\src\ps\ps_circle.h
# End Source File
# Begin Source File

SOURCE=.\src\ps\ps_color.h
# End Source File
# Begin Source File

SOURCE=.\src\ps\ps_frame.h
# End Source File
# Begin Source File

SOURCE=.\src\ps\ps_init.h
# End Source File
# Begin Source File

SOURCE=.\src\ps\ps_line.h
# End Source File
# Begin Source File

SOURCE=.\src\ps\ps_poly.h
# End Source File
# Begin Source File

SOURCE=.\src\ps\ps_stereo.h
# End Source File
# Begin Source File

SOURCE=.\src\ps\ps_text.h
# End Source File
# Begin Source File

SOURCE=.\src\range\range.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_color.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_frame.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_init.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_light.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_line.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_marker.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_poly.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_shape.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_util.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_view.h
# End Source File
# Begin Source File

SOURCE=.\src\rib\rib_world.h
# End Source File
# Begin Source File

SOURCE=.\include\sg.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_attr.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_def.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_dev.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_error.h
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\sg_error.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_get.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_map.h
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\sg_name.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_pick.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_plot.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_range.h
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\sg_set.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_shade.h
# End Source File
# Begin Source File

SOURCE=.\include\sg_types.h
# End Source File
# Begin Source File

SOURCE=.\src\sgdev\sg_view.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_color.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_frame.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_init.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_light.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_line.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_marker.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_poly.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_shape.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_text.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml1\vrml1_util.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_color.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_frame.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_init.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_light.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_line.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_marker.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_poly.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_shape.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_text.h
# End Source File
# Begin Source File

SOURCE=.\src\vrml2\vrml2_util.h
# End Source File
# End Group
# End Target
# End Project
