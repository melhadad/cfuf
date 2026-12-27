# Microsoft Developer Studio Project File - Name="Unify" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Console Application" 0x0103

CFG=Unify - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "Unify.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "Unify.mak" CFG="Unify - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "Unify - Win32 Release" (based on "Win32 (x86) Console Application")
!MESSAGE "Unify - Win32 Debug" (based on "Win32 (x86) Console Application")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "Unify - Win32 Release"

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
# ADD CPP /nologo /W3 /GR /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "_MBCS" /YX /FD @..\includes.txt /c
# ADD BASE RSC /l 0x40d /d "NDEBUG"
# ADD RSC /l 0x40d /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib  kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:I386
# ADD LINK32 ..\libcommon\release\libcommon.lib ..\..\libcore\release\libcore.lib /nologo /subsystem:console /machine:I386

!ELSEIF  "$(CFG)" == "Unify - Win32 Debug"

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
# ADD BASE CPP /nologo /W3 /Gm /GX /ZI /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /D "_MBCS" /YX /FD /GZ  /c
# ADD CPP /nologo /W3 /Gm /GR /GX /ZI /Od /D "WIN32" /D "_DEBUG" /D "_CONSOLE" /D "_MBCS" /FR /YX /FD /GZ @..\includes.txt /c
# ADD BASE RSC /l 0x40d /d "_DEBUG"
# ADD RSC /l 0x40d /d "_DEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib  kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:I386 /pdbtype:sept
# ADD LINK32 ..\libcommon\debug\libcommon.lib ..\..\libcore\debug\libcore.lib /nologo /subsystem:console /debug /machine:I386 /pdbtype:sept

!ENDIF 

# Begin Target

# Name "Unify - Win32 Release"
# Name "Unify - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;rc;def;r;odl;idl;hpj;bat"
# Begin Source File

SOURCE=..\..\..\addons\unify\rununify.cxx
# End Source File
# End Group
# Begin Group "Inputs"

# PROP Default_Filter "scm"
# Begin Group "grammars"

# PROP Default_Filter "scm"
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr0.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr1.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr10.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr11.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr2.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr3.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr4.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr5.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr6.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr7.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr8.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\testsuit\gr9.scm
# End Source File
# Begin Source File

SOURCE="..\..\..\..\scm\surge\refreshed-surge.scm"
# End Source File
# End Group
# Begin Group "fds"

# PROP Default_Filter "scm"
# Begin Source File

SOURCE=..\..\..\..\scm\surge\allinputs.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\surge\inputs\circum.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\surge\inputs\ex.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\scm\surge\inputs\ir.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir0.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir1.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir10.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir11.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir2.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir3.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir4.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir5.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir6.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir7.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir8.scm
# End Source File
# Begin Source File

SOURCE=..\..\..\..\common\testsuit\ir9.scm
# End Source File
# End Group
# End Group
# End Target
# End Project
