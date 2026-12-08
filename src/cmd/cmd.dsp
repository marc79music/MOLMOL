# Microsoft Developer Studio Project File - Name="cmd" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Static Library" 0x0104

CFG=cmd - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "cmd.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "cmd.mak" CFG="cmd - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "cmd - Win32 Release" (based on "Win32 (x86) Static Library")
!MESSAGE "cmd - Win32 Debug" (based on "Win32 (x86) Static Library")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "cmd - Win32 Release"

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

!ELSEIF  "$(CFG)" == "cmd - Win32 Debug"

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
# ADD CPP /nologo /W3 /Gm /GX- /ZI /Od /I "..\..\winclude" /I "..\..\tools\include" /I "..\..\sg\include" /I "..\..\include" /D "_DEBUG" /D "_LIB" /D "WIN32" /D "_MBCS" /D sqrtf=(float)sqrt /D expf=(float)exp /D logf=(float)log /D powf=(float)pow /D sinf=(float)sin /D cosf=(float)cos /D tanf=(float)tan /D asinf=(float)asin /D acosf=(float)acos /D atanf=(float)atan /D atan2f=(float)atan2 /D fabsf=(float)fabs /D ceilf=(float)ceil /YX /FD /GZ  /c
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

# Name "cmd - Win32 Release"
# Name "cmd - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;rc;def;r;odl;idl;hpj;bat"
# Begin Source File

SOURCE=..\cmdstruc\ExAco.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExAngle.c
# End Source File
# Begin Source File

SOURCE=..\cmdanim\ExAnim.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExAtom.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExAttr.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExAutoScale.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExBackCol.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExBond.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExBondMode.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExBuild.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcAngle.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcAtom.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcAxis.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcBond.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcClust.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcDist.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcHbond.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcHelix.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcMatch.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcPot.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcRmsd.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcSecond.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcShift.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcSurf.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCalcVdw.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExCenter.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCheckAco.c
# End Source File
# Begin Source File

SOURCE=..\cmdcalc\ExCheckLimit.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExCircles.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExClipPlanes.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExColor.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExCylinder.c
# End Source File
# Begin Source File

SOURCE=..\cmdprop\ExDefProp.c
# End Source File
# Begin Source File

SOURCE=..\cmddial\ExDialColor.c
# End Source File
# Begin Source File

SOURCE=..\cmddial\ExDialMeas.c
# End Source File
# Begin Source File

SOURCE=..\cmddial\ExDialMol.c
# End Source File
# Begin Source File

SOURCE=..\cmddial\ExDialRmsd.c
# End Source File
# Begin Source File

SOURCE=..\cmddial\ExDialSelect.c
# End Source File
# Begin Source File

SOURCE=..\cmddial\ExDialStyle.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExDipole.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExDist.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExDrawDelay.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExDrawobj.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExDrawPrec.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExDrawSize.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExDump.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExEditText.c
# End Source File
# Begin Source File

SOURCE=..\cmdfig\ExFigAngles.c
# End Source File
# Begin Source File

SOURCE=..\cmdfig\ExFigCircles.c
# End Source File
# Begin Source File

SOURCE=..\cmdfig\ExFigContact.c
# End Source File
# Begin Source File

SOURCE=..\cmdfig\ExFigDist.c
# End Source File
# Begin Source File

SOURCE=..\cmdfig\ExFigLimit.c
# End Source File
# Begin Source File

SOURCE=..\cmdfig\ExFigOff.c
# End Source File
# Begin Source File

SOURCE=..\cmdfig\ExFigRamach.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExFirstMol.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExFit.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExFlipAtom.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExFog.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExFontSize.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExFullscreen.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExGroup.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExHelpAbout.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExHelpAprop.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExHelpButton.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExHelpHtml.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExHelpMouse.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExHelpProp.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExHelpTip.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExHelpViewer.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExInitAll.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExIso.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExLabel.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExLenBond.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExLenPrim.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExLight.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExLine.c
# End Source File
# Begin Source File

SOURCE=..\cmdprop\ExListProp.c
# End Source File
# Begin Source File

SOURCE=..\cmdprop\ExListSelected.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExMaterial.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExMeanMol.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExMove.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExMovePrim.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExNameMol.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExNear.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExPaintRib.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExPaintSurf.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExPathNames.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExPdb.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExPlates.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExPlot.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExProj.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExQuit.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExRadius.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadAco.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadAng.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadDg.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadLib.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadLimit.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadOmap.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadPot.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadSeq.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadShift.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadSybyl.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExReadXyz.c
# End Source File
# Begin Source File

SOURCE=..\cmddial\ExRecordMac.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExRegister.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExRemoveMol.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExRemovePrim.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExRemoveRes.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExRend.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExRibbon.c
# End Source File
# Begin Source File

SOURCE=..\cmdanim\ExRock.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExRotAngle.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExRotate.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExSetAngle.c
# End Source File
# Begin Source File

SOURCE=..\cmdstruc\ExSetNeigh.c
# End Source File
# Begin Source File

SOURCE=..\cmdprop\ExSetRef.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExShade.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExSheet.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExSizePlate.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExSizeRib.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExSolid.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExSplitRib.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExStereo.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExStyle.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExStyleCyl.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExStyleDobj.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExStyleMap.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExStyleRib.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExSurface.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExSystem.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExText.c
# End Source File
# Begin Source File

SOURCE=..\cmdattr\ExTexture.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExTrajec.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExTrimSurf.c
# End Source File
# Begin Source File

SOURCE=..\cmdprim\ExTypeRib.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExUndo.c
# End Source File
# Begin Source File

SOURCE=..\cmddial\ExUserInterf.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExViewAngle.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExWriteAng.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExWriteDg.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExWriteLib.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExWriteLimit.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExWriteTrans.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExWriteSec.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\ExWriteSeq.c
# End Source File
# Begin Source File

SOURCE=..\cmdmisc\ExXMac.c
# End Source File
# Begin Source File

SOURCE=..\cmdrep\ExZoom.c
# End Source File
# Begin Source File

SOURCE=..\cmdfig\FigUtil.c
# End Source File
# Begin Source File

SOURCE=..\cmdio\UnknownErr.c
# End Source File
# End Group
# Begin Group "Header Files"

# PROP Default_Filter "h;hpp;hxx;hm;inl"
# Begin Source File

SOURCE=..\cmdfig\fig_util.h
# End Source File
# Begin Source File

SOURCE=..\cmdio\unknown_err.h
# End Source File
# End Group
# End Target
# End Project
