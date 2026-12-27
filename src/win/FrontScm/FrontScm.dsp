# Microsoft Developer Studio Project File - Name="FrontScm" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Console Application" 0x0103

CFG=FrontScm - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "FrontScm.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "FrontScm.mak" CFG="FrontScm - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "FrontScm - Win32 Release" (based on "Win32 (x86) Console Application")
!MESSAGE "FrontScm - Win32 Debug" (based on "Win32 (x86) Console Application")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "FrontScm - Win32 Release"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 0
# PROP BASE Output_Dir "Release"
# PROP BASE Intermediate_Dir "Release"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 0
# PROP Output_Dir "Release"
# PROP Intermediate_Dir "Release"
# PROP Ignore_Export_Lib 0
# PROP Target_Dir ""
# ADD BASE CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "_MBCS" /YX /FD /c
# ADD CPP /nologo /W3 /GR /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "_MBCS" /Yu"stdrun.h" /FD @includes.txt /c
# ADD BASE RSC /l 0x40d /d "NDEBUG"
# ADD RSC /l 0x40d /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:I386
# ADD LINK32 ..\libcore\release\libcore.lib ..\libscm\release\libscm.lib /nologo /subsystem:console /machine:I386
# SUBTRACT LINK32 /profile

!ELSEIF  "$(CFG)" == "FrontScm - Win32 Debug"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 1
# PROP BASE Output_Dir "Debug"
# PROP BASE Intermediate_Dir "Debug"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 1
# PROP Output_Dir "Debug"
# PROP Intermediate_Dir "Debug"
# PROP Ignore_Export_Lib 0
# PROP Target_Dir ""
# ADD BASE CPP /nologo /W3 /Gm /GX /ZI /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /D "_MBCS" /YX /FD /GZ /c
# ADD CPP /nologo /W3 /Gm /GR /GX /ZI /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /D "_MBCS" /FR /Yu"stdrun.h" /FD /GZ @includes.txt /c
# ADD BASE RSC /l 0x40d /d "_DEBUG"
# ADD RSC /l 0x40d /d "_DEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:I386 /pdbtype:sept
# ADD LINK32 ..\libcore\debug\libcore.lib ..\libscm\debug\libscm.lib /nologo /subsystem:console /debug /machine:I386 /pdbtype:sept

!ENDIF 

# Begin Target

# Name "FrontScm - Win32 Release"
# Name "FrontScm - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;rc;def;r;odl;idl;hpj;bat"
# Begin Source File

SOURCE="..\..\front-end\scm\auxiliary.cxx"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\bkclass.cxx"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\cpp2c.c"
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\fd.cxx"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\grammar.cxx"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\misc.cxx"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\names.cxx"
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\runfuf.cxx"
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# Begin Source File

SOURCE=.\stdrun.cpp
# ADD CPP /Yc
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\timer.cxx"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\type.cxx"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\typehier.cxx"
# End Source File
# End Group
# Begin Group "Header Files"

# PROP Default_Filter "h;hpp;hxx;hm;inl"
# Begin Source File

SOURCE="..\..\front-end\scm\auxiliary.hxx"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\cpp2c.h"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\modules.inl"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\runfuf.hxx"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\scheme.h"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\scm.h"
# End Source File
# Begin Source File

SOURCE="..\..\front-end\scm\stdrun.h"
# End Source File
# End Group
# Begin Group "Inputs"

# PROP Default_Filter "scm"
# Begin Source File

SOURCE=..\..\..\scm\examples\runcopy.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\scm\examples\runex.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\scm\examples\runfd.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\scm\examples\runfuf.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\scm\examples\runhugg.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\scm\examples\runsurge.scm
# End Source File
# End Group
# Begin Source File

SOURCE=.\includes.txt
# End Source File
# End Target
# End Project
