; DirectX 9 (D3DX9 + D3DCompiler) Portable Installer for Wine/Proton
; Includes all d3dx9_24-43 and d3dcompiler_33-47 DLLs
; Compile: wine makensis.exe install.nsi

Unicode true
SetCompressor /SOLID lzma
Name "DirectX 9 Runtime Portable"
OutFile "install-d3dx9.exe"
RequestExecutionLevel admin
ShowInstDetails show

!include LogicLib.nsh

Var /GLOBAL hasErrors

Section "-PreInstall"
  DetailPrint "Cleaning old D3DX9/D3DCompiler DLLs..."
  Delete "$WINDIR\system32\d3dx9_24.dll"
  Delete "$WINDIR\system32\d3dx9_43.dll"
  Delete "$WINDIR\system32\d3dcompiler_33.dll"
  Delete "$WINDIR\system32\d3dcompiler_43.dll"
  Delete "$WINDIR\system32\d3dcompiler_47.dll"
  Delete "$WINDIR\syswow64\d3dx9_24.dll"
  Delete "$WINDIR\syswow64\d3dx9_43.dll"
  Delete "$WINDIR\syswow64\d3dcompiler_33.dll"
  Delete "$WINDIR\syswow64\d3dcompiler_43.dll"
  Delete "$WINDIR\syswow64\d3dcompiler_47.dll"
SectionEnd

Section "Extract DirectX 9 DLLs"
  SetOutPath "$TEMP\d3dx9-installer"

  DetailPrint "Extracting tools..."
  File "7za.exe"
  File "d3dx9-package.7z"

  DetailPrint "Extracting to $WINDIR..."
  ExecWait '"$TEMP\d3dx9-installer\7za.exe" x "$TEMP\d3dx9-installer\d3dx9-package.7z" -o"$WINDIR" -y' $0

  ${If} $0 != 0
    DetailPrint "ERROR: Extraction failed with code $0"
    MessageBox MB_ICONSTOP "Failed to extract. Error code: $0"
    Abort
  ${EndIf}

  DetailPrint "Extraction complete!"
SectionEnd

Section "Verify Installation"
  StrCpy $hasErrors "0"

  DetailPrint ""
  DetailPrint "Verifying installation..."

  ${If} ${FileExists} "$WINDIR\system32\d3dx9_43.dll"
    DetailPrint "  [OK] d3dx9_43.dll (64-bit)"
  ${Else}
    DetailPrint "  [FAIL] d3dx9_43.dll (64-bit) missing"
    StrCpy $hasErrors "1"
  ${EndIf}

  ${If} ${FileExists} "$WINDIR\syswow64\d3dx9_43.dll"
    DetailPrint "  [OK] d3dx9_43.dll (32-bit)"
  ${Else}
    DetailPrint "  [FAIL] d3dx9_43.dll (32-bit) missing"
    StrCpy $hasErrors "1"
  ${EndIf}

  ${If} ${FileExists} "$WINDIR\system32\d3dcompiler_47.dll"
    DetailPrint "  [OK] d3dcompiler_47.dll (64-bit)"
  ${Else}
    DetailPrint "  [FAIL] d3dcompiler_47.dll (64-bit) missing"
    StrCpy $hasErrors "1"
  ${EndIf}

  ${If} ${FileExists} "$WINDIR\syswow64\d3dcompiler_47.dll"
    DetailPrint "  [OK] d3dcompiler_47.dll (32-bit)"
  ${Else}
    DetailPrint "  [FAIL] d3dcompiler_47.dll (32-bit) missing"
    StrCpy $hasErrors "1"
  ${EndIf}

  ${If} ${FileExists} "$WINDIR\system32\d3dx9_24.dll"
    DetailPrint "  [OK] d3dx9_24.dll (64-bit)"
  ${Else}
    DetailPrint "  [FAIL] d3dx9_24.dll (64-bit) missing"
    StrCpy $hasErrors "1"
  ${EndIf}

  ${If} ${FileExists} "$WINDIR\syswow64\d3dx9_24.dll"
    DetailPrint "  [OK] d3dx9_24.dll (32-bit)"
  ${Else}
    DetailPrint "  [FAIL] d3dx9_24.dll (32-bit) missing"
    StrCpy $hasErrors "1"
  ${EndIf}

  DetailPrint ""
  ${If} $hasErrors == "0"
    DetailPrint "========================================"
    DetailPrint " All DLLs verified. Installation OK!"
    DetailPrint "========================================"
    MessageBox MB_OK "DirectX 9 Runtime installed and verified successfully!"
  ${Else}
    DetailPrint "========================================"
    DetailPrint " Some files are missing. Try re-running."
    DetailPrint "========================================"
    MessageBox MB_OK "Some D3DX9 DLLs could not be installed. Check details."
  ${EndIf}
SectionEnd
