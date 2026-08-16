Unicode true
Name "Cruncher"
OutFile "CruncherSetup.exe"
InstallDir "$PROGRAMFILES\Cruncher"
RequestExecutionLevel admin

VIProductVersion "3.0.0.0"
VIAddVersionKey "ProductName" "Cruncher"
VIAddVersionKey "ProductVersion" "3.0.0.0"
VIAddVersionKey "CompanyName" "SYXZ"
VIAddVersionKey "FileDescription" "Cruncher Installer"
VIAddVersionKey "FileVersion" "3.0.0.0"
VIAddVersionKey "LegalCopyright" "Copyright (c) 2026"

!define MUI_ICON "../ico.ico"
!define MUI_UNICON "../ico.ico"

!define MUI_LICENSEPAGE_CHECKBOX

!include "MUI2.nsh"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "../LICENSE"
!insertmacro MUI_PAGE_COMPONENTS
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_UNPAGE_WELCOME
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_UNPAGE_FINISH

!insertmacro MUI_LANGUAGE "English"

Section "Install" INSTALL_SECTION_INDEX
    ReadRegStr $0 HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Cruncher" "UninstallString"
    StrCmp $0 "" done
    ExecWait '"$0" /S _?=$INSTDIR'
done:

    SectionIn RO
    SetShellVarContext all
    SetOutPath "$INSTDIR"

    File "Cruncher.exe"

    EnVar::SetHKLM
    EnVar::AddValue "PATH" "$INSTDIR"
    Pop $0

    WriteUninstaller "$INSTDIR\Uninstall.exe"

    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Cruncher" "DisplayName" "Cruncher"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Cruncher" "UninstallString" "$INSTDIR\Uninstall.exe"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Cruncher" "DisplayIcon" "$INSTDIR\Cruncher.exe"

    SectionGetSize ${INSTALL_SECTION_INDEX} $0
    WriteRegDWORD HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Cruncher" "EstimatedSize" $0
SectionEnd

Section "Uninstall"
    SetShellVarContext all

    EnVar::SetHKLM
    EnVar::DeleteValue "PATH" "$INSTDIR"
    Pop $0

    Delete "$INSTDIR\Cruncher.exe"
    Delete "$INSTDIR\Uninstall.exe"

    RMDir "$INSTDIR"

    DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\Cruncher"
SectionEnd