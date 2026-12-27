# Microsoft Developer Studio Project File - Name="libcore" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Static Library" 0x0104

CFG=libcore - Win32 Debug
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "libcore.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "libcore.mak" CFG="libcore - Win32 Debug"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "libcore - Win32 Release" (based on "Win32 (x86) Static Library")
!MESSAGE "libcore - Win32 Debug" (based on "Win32 (x86) Static Library")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath ""
CPP=cl.exe
RSC=rc.exe

!IF  "$(CFG)" == "libcore - Win32 Release"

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
# ADD CPP /nologo /W3 /GR /GX /O2 /D "WIN32" /D "NDEBUG" /D "_MBCS" /D "_LIB" /Yu"stdcfuf.h" /FD @includes.txt /c
# SUBTRACT CPP /Fr
# ADD BASE RSC /l 0x40d /d "NDEBUG"
# ADD RSC /l 0x40d /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LIB32=link.exe -lib
# ADD BASE LIB32 /nologo
# ADD LIB32 /nologo

!ELSEIF  "$(CFG)" == "libcore - Win32 Debug"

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
# ADD CPP /nologo /W3 /Gm /GR /GX /ZI /Od /D "WIN32" /D "_DEBUG" /D "_MBCS" /D "_LIB" /FR /Yu"stdcfuf.h" /FD /GZ @includes.txt /c
# ADD BASE RSC /l 0x40d /d "_DEBUG"
# ADD RSC /l 0x40d /d "_DEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LIB32=link.exe -lib
# ADD BASE LIB32 /nologo
# ADD LIB32 /nologo

!ENDIF 

# Begin Target

# Name "libcore - Win32 Release"
# Name "libcore - Win32 Debug"
# Begin Group "Source Files"

# PROP Default_Filter "cpp;c;cxx;rc;def;r;odl;idl;hpj;bat"
# Begin Group "api"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\api\cfuf.cxx

!IF  "$(CFG)" == "libcore - Win32 Release"

!ELSEIF  "$(CFG)" == "libcore - Win32 Debug"

# ADD CPP /Yu"stdcfuf.h"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_bkclass.cxx

!IF  "$(CFG)" == "libcore - Win32 Release"

!ELSEIF  "$(CFG)" == "libcore - Win32 Debug"

# ADD CPP /Yu

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_fd.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_grammar.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_misc.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_special.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_type.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_typehier.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\ctrlc.cxx

!IF  "$(CFG)" == "libcore - Win32 Release"

!ELSEIF  "$(CFG)" == "libcore - Win32 Debug"

# ADD CPP /Yu

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\core\api\timer.cxx
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# End Group
# Begin Group "base"

# PROP Default_Filter "cxx;c"
# Begin Group "b_main"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\base\b_main\b_debugmem.cxx
# ADD CPP /GR
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_deftypes.cxx
# ADD CPP /GR
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_env.cxx
# ADD CPP /GR
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_gmalloc_wrapper.c
# ADD CPP /GR
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_lexer.cxx
# ADD CPP /GR
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_memory.cxx
# ADD CPP /GR
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_objects.cxx
# ADD CPP /GR
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_predefined.cxx
# ADD CPP /GR
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# End Group
# Begin Group "b_tokhier"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\base\b_tokhier\b_bits.cxx
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_tokhier\b_tokhier.cxx
# End Source File
# End Group
# Begin Group "b_special"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\base\b_special\b_altparams.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_bkclass.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_control.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_cset.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_fset.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_pattern.cxx
# End Source File
# End Group
# End Group
# Begin Group "parse"

# PROP Default_Filter "cxx;c"
# Begin Group "p_base"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\parse\p_base\p_external.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_base\p_misc.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_base\p_objects.cxx
# End Source File
# End Group
# Begin Group "p_altparam"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\parse\p_altparam\p_altparams.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_altparam\p_wait.cxx
# End Source File
# End Group
# Begin Group "p_special"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\parse\p_special\p_control.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_special\p_cset.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_special\p_fset.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_special\p_pattern.cxx
# End Source File
# End Group
# Begin Group "p_main"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\parse\p_main\p_alt.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_main\p_parser.cxx
# End Source File
# End Group
# End Group
# Begin Group "compile"

# PROP Default_Filter "cxx;c"
# Begin Group "c_barefd"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_barefd.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_fdbase.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_fditerator.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_fdnode.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_fdunify.cxx
# End Source File
# End Group
# Begin Group "c_extfd"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_cset.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_extfd.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_fset.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_pattern.cxx
# End Source File
# End Group
# Begin Group "c_baregr"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_altnode.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_baregr.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_branchnode.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_curloc.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_griterator.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_grnode.cxx
# End Source File
# End Group
# Begin Group "c_extgr"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\compile\c_extgr\c_extgr.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extgr\c_patnode.cxx
# End Source File
# End Group
# Begin Group "c_misc"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_debug.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fdcmp.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fddump.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fdnode2path.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fdpprint.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fdwalk.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_grdump.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_tkdot.cxx
# SUBTRACT CPP /YX /Yc /Yu
# End Source File
# End Group
# End Group
# Begin Group "unify"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\unify\u_btrv.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_ctrv.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_fd.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_fdmanip.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_freezer.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_gr.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_unify.cxx
# End Source File
# End Group
# Begin Group "trace"

# PROP Default_Filter "cxx;c"
# Begin Source File

SOURCE=..\..\core\trace\t_base.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_branch.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_cmd.cxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_constituent.cxx
# End Source File
# End Group
# Begin Source File

SOURCE=.\stdcfuf.cpp
# ADD CPP /Yc
# End Source File
# End Group
# Begin Group "Header Files"

# PROP Default_Filter "h;hpp;hxx;hm;inl"
# Begin Group "api includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\api\cfuf.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_bkclass.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_fd.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_grammar.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_misc.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_special.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_type.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\cfuf_typehier.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\ctrlc.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\memreport.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\api\timer.hxx
# End Source File
# End Group
# Begin Group "base includes"

# PROP Default_Filter "hxx;h"
# Begin Group "b_main includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\base\b_main\b_autoptr.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_cyque.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_debug_tracer.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_debugmem.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_defs.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_deftypes.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_env.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_fail.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_graphbase.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_handle.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_lexer.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_memory.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_nodebase.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_objects.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_predefined.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_symbols.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_main\b_typefwd.hxx
# End Source File
# End Group
# Begin Group "b_tokhier includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\base\b_tokhier\b_bits.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_tokhier\b_tokhier.hxx
# End Source File
# End Group
# Begin Group "b_special includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\base\b_special\b_altparams.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_bkclass.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_control.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_cset.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_extfwd.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_fset.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\base\b_special\b_pattern.hxx
# End Source File
# End Group
# End Group
# Begin Group "parse includes"

# PROP Default_Filter "hxx;h"
# Begin Group "p_base includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\parse\p_base\p_external.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_base\p_objects.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_base\p_typeparsers.hxx
# End Source File
# End Group
# Begin Group "p_altparam includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\parse\p_altparam\p_altparams.hxx
# End Source File
# End Group
# Begin Group "p_special includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\parse\p_special\p_control.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_special\p_cset.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_special\p_fset.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_special\p_pattern.hxx
# End Source File
# End Group
# Begin Group "p_main includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\parse\p_main\p_alt.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_main\p_parser.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\parse\p_main\p_special.hxx
# End Source File
# End Group
# End Group
# Begin Group "compile includes"

# PROP Default_Filter "hxx;h"
# Begin Group "c_barefd includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_barefd.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_fdbase.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_fditerator.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_fdnode.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_barefd\c_fdunify.hxx
# End Source File
# End Group
# Begin Group "c_extfd includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_cell.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_cset.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_extfd.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_fset.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_genericset.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_pattern.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extfd\c_special.hxx
# End Source File
# End Group
# Begin Group "c_baregr includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_altnode.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_barecmds.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_baregr.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_branchnode.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_curloc.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_griterator.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_baregr\c_grnode.hxx
# End Source File
# End Group
# Begin Group "c_extgr includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\compile\c_extgr\c_extcmds.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extgr\c_extgr.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_extgr\c_patnode.hxx
# End Source File
# End Group
# Begin Group "c_misc includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_debug.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fdcmp.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fddump.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fdnode2path.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fdpprint.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_fdwalk.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_grdump.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\compile\c_misc\c_tkdot.hxx
# End Source File
# End Group
# End Group
# Begin Group "unify includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\unify\u_base.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_btrv.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_ctrv.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_fd.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_fdmanip.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_freezer.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_gr.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\unify\u_unify.hxx
# End Source File
# End Group
# Begin Group "trace includes"

# PROP Default_Filter "hxx;h"
# Begin Source File

SOURCE=..\..\core\trace\t_base.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_branch.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_cmd.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_constituent.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_tracer_l1.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_tracer_l2.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_tracer_l3.hxx
# End Source File
# Begin Source File

SOURCE=..\..\core\trace\t_tracerdefs.hxx
# End Source File
# End Group
# Begin Source File

SOURCE=..\..\core\stdcfuf.h
# End Source File
# End Group
# Begin Group "StlCfuf"

# PROP Default_Filter "h"
# Begin Source File

SOURCE=..\..\core\StlCfuf\algo.h
# End Source File
# Begin Source File

SOURCE=..\..\core\StlCfuf\deque.h
# End Source File
# Begin Source File

SOURCE=..\..\core\StlCfuf\function.h
# End Source File
# Begin Source File

SOURCE=..\..\core\StlCfuf\hashmap.h
# End Source File
# Begin Source File

SOURCE=..\..\core\StlCfuf\hashset.h
# End Source File
# Begin Source File

SOURCE=..\..\core\StlCfuf\queue.h
# End Source File
# Begin Source File

SOURCE=..\..\core\StlCfuf\stack.h
# End Source File
# Begin Source File

SOURCE=..\..\core\StlCfuf\string.h
# End Source File
# Begin Source File

SOURCE=..\..\core\StlCfuf\vector.h
# End Source File
# End Group
# Begin Source File

SOURCE=.\includes.txt
# End Source File
# End Target
# End Project
