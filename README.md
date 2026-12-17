# Under Control

Engenharia mecatrônica, do caderno ao código.

Blog técnico feito com [Quarto](https://quarto.org) sobre as disciplinas e livros da graduação em Engenharia Mecatrônica (Controle e Automação) e sobre desenvolvimento de software. Cada post liga teoria a uma aplicação: modelo matemático, análise, simulação em Python, validação com dados e limitações.

Site: <https://paulohenriquerosa.github.io/under-control/>

## Estrutura

```
_quarto.yml                  configuração do site
index.qmd                    página inicial: lista de posts no estilo da home do Distill
_templates/listagem-distill.ejs  template da lista (data, selo, título, autor, resumo, miniatura)
projetos.qmd, about.qmd      páginas Projetos e Sobre
theme.scss, theme-dark.scss  ajustes dos temas cosmo (claro) e darkly (escuro)
posts/<slug>/index.qmd       um post por pasta, com imagens e dados ao lado
posts/<slug>/en.qmd          versão em inglês do post (opcional)
en/                          página inicial e About em inglês
_idioma-en.yml               opções das páginas em inglês (lang, IEEE, rótulos)
_templates/idioma.html       seletor EN/PT e menu em inglês
posts/_metadata.yml          opções comuns a todos os posts
_templates/post-template/    modelo para novos posts (index.qmd e references.bib)
_quarto-rascunhos.yml        perfil para revisar rascunhos
abnt.csl, ieee.csl           estilos de citação (ABNT em português, IEEE em inglês)
logo.svg                     ícone do site (navbar)
favicon.png, apple-touch-icon.png  ícones da aba e do iOS, gerados por _templates/gera_icones.py
_freeze/                     saída congelada dos códigos (versionada)
.github/workflows/           publicação automática
```

## Rodar localmente

Pré-requisitos: [Quarto](https://quarto.org/docs/get-started/) 1.5 ou superior e Python 3.10 ou superior.

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Com o ambiente ativo, o Quarto usa o Python do `.venv`. Para ver o site com recarga automática:

```bash
quarto preview
```

Para gerar o site completo em `_site/`:

```bash
quarto render
```

Rascunhos (`draft: true`) não entram no site. Para revisá-los, use o perfil `rascunhos`, que mostra os drafts e gera a saída em `_site-rascunhos/`:

```bash
quarto preview --profile rascunhos
```

## Criar um post

1. Copie o modelo para uma pasta com o slug do post:

   ```bash
   cp -r _templates/post-template posts/meu-novo-post
   ```

2. Edite o front matter de `posts/meu-novo-post/index.qmd`: título, descrição, data e categorias.
3. Escreva seguindo as seções do modelo: Pergunta, Modelo, Análise, Simulação, Validação, Limitações e Referências.
4. Rode `quarto preview --profile rascunhos` e confira fórmulas, figuras e código.
5. Quando estiver pronto, remova `draft: true`, rode `quarto render` e faça commit do post **e da pasta `_freeze/`**.

### Categorias

Cada post usa três categorias, nesta ordem: disciplina, livro e tema. Em minúsculas, sem acentos e com hífens.

```yaml
categories: [sinais-e-sistemas, lathi, laplace]
```

A primeira categoria (disciplina) aparece como selo na página inicial. Se ela tiver acento, cadastre o nome por extenso no dicionário `rotulos` de `_templates/listagem-distill.ejs`. Prefira reaproveitar categorias que já existem.

### Recursos de escrita científica

| Recurso | Sintaxe |
|---|---|
| Equação numerada | `$$ ... $$ {#eq-nome}` e no texto `@eq-nome` |
| Figura numerada | `#| label: fig-nome` e `#| fig-cap: "..."` no código, `@fig-nome` no texto |
| Definição | `::: {#def-nome}` com `## Título` dentro, citada com `@def-nome` |
| Seção citável | `## Título {#sec-nome}` e `@sec-nome` |
| Nota na margem | `::: {.column-margin}` ou nota de rodapé `^[texto]` |
| Citação | `[@chave, cap. 4]`, com as obras em `references.bib` na pasta do post; o formato segue a ABNT (`abnt.csl`) |
| Gráfico interativo | células `{ojs}` dentro de `::: {.figura-interativa .column-page-right}` |
| Figura mais larga que o texto | `#| column: page-right` na célula ou `::: {.column-page-right}` |

O visual segue o estilo do [Distill](https://distill.pub): fonte do sistema, título grande, byline com filete, sumário à esquerda, notas na margem direita e referências com prévia ao passar o mouse. As seções dos posts são numeradas e cada post termina com um bloco "Citação" gerado a partir do front matter. O post do café usa todos esses recursos e serve de exemplo.

### Código e freeze

O projeto usa `execute: freeze: auto`. O Quarto só reexecuta o código de um post quando o arquivo dele muda, e guarda o resultado em `_freeze/`. Como o GitHub Actions usa essa pasta em vez de rodar os posts de novo, **sempre faça commit de `_freeze/` depois de renderizar localmente**.

Os posts antigos usam `freeze: true` no front matter porque dependem de bibliotecas (manim, plotly, opencv) ou de dados locais que não estão no `requirements.txt`. A saída deles nunca é reexecutada.

Se um post novo precisar de outra biblioteca, adicione ao `requirements.txt`.

## Versão em inglês

Os posts são escritos em português. A tradução é opcional e fica na mesma pasta do post, em `en.qmd`, para compartilhar imagens, dados e `references.bib`. A listagem em `en/index.qmd` mostra só os posts que têm `en.qmd`.

1. Copie `index.qmd` para `en.qmd` e traduza o texto, as legendas e os rótulos dos gráficos.
2. No front matter do `en.qmd`, troque as categorias pelos equivalentes em inglês (`control-systems` em vez de `sistemas-de-controle`) e acrescente:

   ```yaml
   metadata-files:
     - ../../_idioma-en.yml
   ```

   Esse arquivo define `lang: en`, o estilo IEEE e os prefixos das referências cruzadas ("Figure", "Eq.").
3. Logo depois do front matter, ligue as duas versões:

   - em `index.qmd`: `[Read in English](en.qmd){.uc-traducao hreflang="en"}`
   - em `en.qmd`: `[Ler em português](index.qmd){.uc-traducao hreflang="pt-BR"}`

   O item EN/PT do menu usa esse link para ir direto à tradução.
4. Mantenha os mesmos rótulos (`#fig-...`, `#sec-...`) nas duas versões. Números usam ponto decimal no inglês: não use a função `br()` lá.
5. Para a capa, salve a figura em inglês como `cover-en.png` (com `image: "cover-en.png"` no front matter). Não use `cover.png`, senão ele sobrescreve a capa do post em português.

O feed da versão em inglês fica em `en/index.xml`.

## Publicar

O site é publicado no GitHub Pages em <https://paulohenriquerosa.github.io/under-control/>.

A publicação é automática: a cada push no branch `main`, o workflow `.github/workflows/publish.yml` renderiza o site e envia o resultado para o branch `gh-pages`. Em seguida o GitHub Pages publica o conteúdo desse branch. O processo leva cerca de 2 minutos.

Antes do push, renderize localmente e faça commit de `_freeze/`, porque o workflow usa a saída congelada em vez de executar o código dos posts.

Para acompanhar a publicação:

```bash
gh run list --limit 3
```

Para publicar de novo sem um commit novo, rode o workflow manualmente na aba **Actions** do repositório (botão **Run workflow** em "Publicar site") ou pelo terminal:

```bash
gh workflow run publish.yml
```

### Configuração do repositório

Já está feita e só precisa ser revista se o repositório for recriado:

- O repositório é público, porque o plano gratuito do GitHub só oferece Pages para repositórios públicos.
- Em **Settings > Pages**, a origem é **Deploy from a branch**, branch `gh-pages`, pasta `/ (root)`.
- O workflow declara `permissions: contents: write`, o que basta para o push no `gh-pages`.
