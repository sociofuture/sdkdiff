# Minimal stand-in for the Windows SDK win32.mak (release, x86 or x64)
# The target follows the developer prompt (VSCMD_ARG_TGT_ARCH); default is x86.
!IF "$(VSCMD_ARG_TGT_ARCH)" == "x64"
ARCHDEF  = -D_AMD64_=1
MACHINE  = X64
ARCHDIR  = WIN64
!ELSE
ARCHDEF  = -D_X86_=1
MACHINE  = X86
ARCHDIR  = WINREL
!ENDIF

!IFNDEF OUTDIR
OUTDIR=$(ARCHDIR)
!ENDIF

cc       = cl
rc       = rc
link     = link
# hcrtf is no longer available: skip it; the Makefile copies the prebuilt sdkdiff.hlp
hc       = rem

cdebug   = -Ox -DNDEBUG
cflags   = -c -nologo -W3 -EHsc $(ARCHDEF) -DWIN32 -D_WIN32
cvarsmt  = -D_MT -MT
rcflags  = /r
rcvars   = -DWIN32 -D_WIN32

linkdebug = /RELEASE
guiflags  = /NOLOGO /SUBSYSTEM:WINDOWS /MACHINE:$(MACHINE)

CLEANUP  = if exist $(OUTDIR) rmdir /s /q $(OUTDIR)
