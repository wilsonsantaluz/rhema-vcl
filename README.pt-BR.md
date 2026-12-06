# Rhema VCL Components

**Componentes modernos. Delphi nativo.** Versão candidata de fontes **0.1.0**, para Delphi 13 Florence, VCL e Win32. Não depende de banco, APIs ou regras de negócio. Virtual TreeView V8.5 é uma dependência externa, fixada pelo lockfile e mantida sob sua própria licença.

[English](README.md) · [Instalação](docs/installation.md) · [Exemplos](docs/examples.md)

## Galeria

| Tema claro | Tema escuro |
| --- | --- |
| ![Galeria VCL clara](docs/screenshots/gallery-light.png) | ![Galeria VCL escura](docs/screenshots/gallery-dark.png) |

Capturas reais da aplicação Windows. [Paleta na IDE](docs/screenshots/designer-palette.png) · [Aplicação VCL de teste](docs/screenshots/designer-smoke-runtime.png).

## Validação

O relatório registra **16 testes DUnitX aprovados, sem falhas ou ignorados**.

Os packages runtime/design-time compilam no Delphi 13 Win32. Instalação, paleta, aplicação VCL nova, reinstalação e desinstalação foram verificadas no perfil separado `RhemaVCLValidation`. O perfil principal possui packages legados e compartilhados; o instalador recusa conflitos sem substituir esses registros. Veja o [resultado real da validação](docs/validation.md).

```powershell
git clone https://github.com/wilsonsantaluz/rhema-vcl.git
cd rhema-vcl
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/install.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1 -Target Demo -Run
python scripts/validate.py fast
python scripts/validate.py full
```

## Instalação

O instalador detecta Studio 37.0, verifica o commit do Virtual TreeView e compila localmente em `build\Win32`. `-InstallIde -IdeProfile RhemaVCLValidation` solicita registro no perfil separado explicitamente e exige IDE fechada e ausência de conflitos. Inicialize primeiro o perfil com `bds.exe -rRhemaVCLValidation -pDelphi`, conclua a configuração e feche a IDE. Após registrar os packages, use `scripts/start-ide.ps1 -IdeProfile RhemaVCLValidation`. O Library Path global permanece intacto. A [documentação de instalação](docs/installation.md) explica caminhos de busca, conflitos e passos manuais de aceite.

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/uninstall.ps1 -IdeProfile RhemaVCLValidation -WhatIf
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/uninstall.ps1 -IdeProfile RhemaVCLValidation
```

A desinstalação remove apenas o registro Rhema pertencente ao checkout; preserva Virtual TreeView, fontes e binários. Registro, remoção e reinstalação reais foram exercitados no perfil separado.

## Componentes e temas

Componentes: Card, Button, SearchBox, TabBar, Pagination, StatusIndicator, FormField, ImagePicker e DataGrid. Dialog fornece métodos estáticos com formulário DFM. O grid recebe JSON e demonstra pesquisa, ordenação, filtros, seleção, paginação, CSV e estados vazio/carregando/erro em modo cliente e servidor simulado.

```pascal
uses RhemaVCL.Theme;
TRhemTheme.Configure(tmDark, rpOceanBlue);
TRhemTheme.Configure(tmLight, rpSageGreen);
TRhemTheme.Configure(tmVclStyle, rpRhemaTeal);
```

Paletas: Rhema Teal, Sage Green, Ocean Blue, Graphite, Burgundy e Neutral. Tokens personalizados são aceitos por `ApplyCustom`; persistência opcional pertence à aplicação consumidora. Consulte [temas](docs/theming.md), [componentes](docs/components.md), [exemplos](docs/examples.md) e [arquitetura](docs/architecture.md).

A galeria interativa separada usa PAS/DFM e controller com dados fictícios. A ferramenta original de captura foi preservada. [Capturas reais](docs/screenshots) não integram o perfil fast.

## Limitações e distribuição

Boss não foi encontrado no host: aquisição de fontes e esquema de `boss.json` não estão verificados. Boss não foi comprovado como instalador de componentes da IDE. Community Edition também não foi instalada/testada; nenhuma compatibilidade é declarada.

Fontes em `source/`, packages/projetos em `packages/`, demos em `samples/`, testes DUnitX em `tests/`, scripts em `scripts/` e recursos de paleta em `resources/`. Não há publicação de binários, tag ou release. A revisão de titularidade/licenciamento de fontes e ícones continua necessária antes da distribuição pública; nenhuma licença de uso foi concedida até o momento. A visibilidade pública do Git não concede, por si só, autorização para redistribuição.
