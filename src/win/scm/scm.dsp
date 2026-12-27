# Microsoft Developer Studio Project File - Name="scm" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Console Application" 0x0103

CFG=scm - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "scm.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "scm.mak" CFG="scm - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "scm - Win32 Release" (based on "Win32 (x86) Console Application")
!MESSAGE "scm - Win32 Debug" (based on "Win32 (x86) Console Application")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "scm - Win32 Release"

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
# ADD BASE CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "_MBCS" /YX /FD /c
# ADD CPP /nologo /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_CONSOLE" /D "_MBCS" /YX /FD /c
# ADD BASE RSC /l 0x40d /d "NDEBUG"
# ADD RSC /l 0x40d /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:I386
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /machine:I386

!ELSEIF  "$(CFG)" == "scm - Win32 Debug"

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
# ADD CPP /nologo /W3 /Gm /GX /ZI /Od /D "_WIN32" /D "_DEBUG" /D "_CONSOLE" /D "_MBCS" /YX /FD /D /D /GZ /c
# ADD BASE RSC /l 0x40d /d "_DEBUG"
# ADD RSC /l 0x40d /d "_DEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:I386 /pdbtype:sept
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:console /debug /machine:I386 /pdbtype:sept

!ENDIF 

# Begin Target

# Name "scm - Win32 Release"
# Name "scm - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "c"
# Begin Source File

SOURCE=..\..\scm5b3\continue.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\crs.c
# PROP Exclude_From_Build 1
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\ecrt0.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\edline.c
# PROP Exclude_From_Build 1
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\eval.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\findexec.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\gsubr.c
# PROP Exclude_From_Build 1
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\ioext.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\posix.c
# PROP Exclude_From_Build 1
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\ramap.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\record.c
# PROP Exclude_From_Build 1
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\repl.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\rope.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\sc2.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\scl.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\scm.c

!IF  "$(CFG)" == "scm - Win32 Release"

# ADD CPP /D "_WIN32" /D DISABLED_INITS="init_gsubr();init_crs();init_socket();init_posix();init_unix();init_record();init_cfuf()" /D INITS="init_ramap();init_sc2();init_ioext()" /D DISABLED_COMPILED_INITS="init_edline()" /D COMPILED_INITS=""
# SUBTRACT CPP /D "WIN32"

!ELSEIF  "$(CFG)" == "scm - Win32 Debug"

# ADD CPP /D DISABLED_INITS="init_gsubr();init_crs();init_socket();init_posix();init_unix();init_record();init_cfuf()" /D INITS="init_ramap();init_sc2();init_ioext()" /D DISABLED_COMPILED_INITS="init_edline()" /D COMPILED_INITS=""

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\script.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\socket.c
# PROP Exclude_From_Build 1
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\subr.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\sys.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\time.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\unif.c
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\unix.c
# PROP Exclude_From_Build 1
# End Source File
# End Group
# Begin Group "Include Files"

# PROP Default_Filter "h"
# Begin Source File

SOURCE=..\..\scm5b3\continue.h
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\patchlvl.h
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\scm.h
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\scmfig.h
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\scmflags.h
# End Source File
# Begin Source File

SOURCE=..\..\scm5b3\setjump.h
# End Source File
# End Group
# Begin Source File

SOURCE=.\custombuild.cmd

!IF  "$(CFG)" == "scm - Win32 Release"

# Begin Custom Build
IntDir=.\Release
WkspDir=.
InputPath=.\custombuild.cmd

"dummy" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	$(InputPath) $(IntDir) $(WkspDir)

# End Custom Build

!ELSEIF  "$(CFG)" == "scm - Win32 Debug"

# PROP Ignore_Default_Tool 1
# Begin Custom Build
IntDir=.\Debug
WkspDir=.
InputPath=.\custombuild.cmd

"dummy" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	$(InputPath) $(IntDir) $(WkspDir)

# End Custom Build

!ENDIF 

# End Source File
# End Target
# End Project
