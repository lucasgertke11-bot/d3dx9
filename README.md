# DirectX 9 Runtime Portable Installer for Wine/Proton

Instala as DLLs D3DX9 e D3DCompiler em qualquer prefixo Wine/Proton.

## Download

**[install-d3dx9.exe](https://github.com/lucasgertke11-bot/d3dx9/releases/download/v1.0.0/install-d3dx9.exe)** (21 MB)

## Uso

```bash
WINEPREFIX=/caminho/do/prefixo wine install-d3dx9.exe
```

## DLLs incluídas

| Grupo | Versões | DLLs |
|---|---|---|
| D3DX9 | 24 a 43 | d3dx9_24.dll até d3dx9_43.dll (20 versões) |
| D3DCompiler | 33 a 47 | d3dcompiler_33.dll até d3dcompiler_47.dll (13 versões) |

66 DLLs no total (33 x64 + 33 x86), extraídas do DirectX SDK June 2010.

## Build

```bash
cd installer
wine makensis.exe install.nsi
```

## Licença MIT
