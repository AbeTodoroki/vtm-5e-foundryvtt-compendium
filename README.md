# Vampire the Masquerade 5e Compendium

Módulo de compendiums para [Foundry VTT](https://foundryvtt.com/) com o sistema [World of Darkness 5e (wod5e)](https://foundryvtt.com/packages/system/wod5e).

## Instalação

### Manifest URL (atualizações automáticas)

```
https://github.com/AbeTodoroki/vtm-5e-foundryvtt-compendium/releases/latest/download/module.json
```

No Foundry: **Add-on Modules** → **Install Module** → cole a URL acima.

### Versão específica (v2.0.0)

```
https://github.com/AbeTodoroki/vtm-5e-foundryvtt-compendium/releases/download/v2.0.0/module.json
```

## Compendiums incluídos

| Compendium | Conteúdo |
|---|---|
| Advantages & Flaws | Méritos, flaws e backgrounds (V5) |
| Loresheets | Loresheets organizadas por livro |
| Disciplines | Poderes de disciplina por nível |
| Clans | Clãs V5 |
| Predator Type | Tipos de predador |
| Resonances | Ressonâncias de vitae |

## Requisitos

- Foundry VTT **v14+**
- Sistema **wod5e** v5.3+

## Desenvolvimento

O conteúdo é editado via JSON desempacotado em `worlds/vtm/_workspace/unpacked/` e repackado com:

```powershell
cd worlds/vtm/_workspace
node repack-module.mjs
```

Para gerar o zip de release localmente:

```powershell
cd modules/vampire-the-masquerade-5e-compendium
powershell -File scripts/build-release.ps1
```

## Licença

O código deste repositório está sob [MIT](LICENSE). *Vampire: The Masquerade* e World of Darkness são marcas da Paradox Interactive AB. Este módulo não é afiliado à Paradox Interactive.
