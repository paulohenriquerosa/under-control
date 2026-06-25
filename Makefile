.PHONY: build preview-pt preview-en clean new-pt new-en gif help

# Variables
DATE := $(shell date +%Y-%m-%d)
export PATH := $(PWD)/.venv/bin:$(PATH)
# Defaults
TITLE ?= Novo Artigo
# Generate slug from title if not explicitly provided
SLUG ?= $(shell echo "$(TITLE)" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')

help:
	@echo "Core Engineering Lab - Painel de Controle"
	@echo "========================================="
	@echo "Comandos disponíveis:"
	@echo "  make build               - Compila o site inteiro (PT e EN)"
	@echo "  make preview-pt          - Inicia o servidor de preview local (Português)"
	@echo "  make preview-en          - Inicia o servidor de preview local (Inglês)"
	@echo "  make clean               - Remove o diretório de compilação docs/"
	@echo "  make new-pt TITLE=\"Post\" - Cria a estrutura boilerplate de um novo post em Português"
	@echo "  make new-en TITLE=\"Post\" - Cria a estrutura boilerplate de um novo post em Inglês"
	@echo "  make gif IN=\"video.mp4\"  - Converte um vídeo do Manim (MP4) para um GIF otimizado"

build:
	@echo "[SYS] Building Portuguese (Root) site..."
	quarto render --no-clean
	@echo "[SYS] Building English site..."
	cd en && quarto render
	@echo "[SYS] Movendo site em Inglês para diretório final..."
	rm -rf docs/en
	mv en/docs docs/en
	@echo "[SYS] Build complete! Output is in docs/"

preview-pt:
	quarto preview --port 4200 --no-browser

preview-en:
	cd en && quarto preview --port 4201 --no-browser

clean:
	@echo "[SYS] Limpando diretório de saída docs/..."
	rm -rf docs/
	@echo "[SYS] Limpeza completa."

new-pt:
	@if [ -z "$(SLUG)" ]; then \
		echo "[ERRO] Não foi possível derivar o SLUG. Passe explicitamente usando SLUG=nome-do-post"; \
		exit 1; \
	fi
	@echo "[SYS] Criando diretório para o post (PT): $(SLUG)"
	@mkdir -p posts/$(SLUG)
	@echo "[SYS] Injetando boilerplate (Português)..."
	@echo "---" > posts/$(SLUG)/index.qmd
	@echo "title: \"$(TITLE)\"" >> posts/$(SLUG)/index.qmd
	@echo "description: \"Descrição determinística e rigorosa focada em engenharia.\"" >> posts/$(SLUG)/index.qmd
	@echo "author: \"Paulo Henrique Rosa\"" >> posts/$(SLUG)/index.qmd
	@echo "date: \"$(DATE)\"" >> posts/$(SLUG)/index.qmd
	@echo "image: \"cover.gif\"" >> posts/$(SLUG)/index.qmd
	@echo "---" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "# $(TITLE)" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "Este é o núcleo de engenharia. A introdução deve ser direta e definir o problema técnico." >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "## Formulação Matemática" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "A representação em espaço de estados é dada por:" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "$$" >> posts/$(SLUG)/index.qmd
	@echo "\\frac{d\\mathbf{x}}{dt} = A\\mathbf{x} + B\\mathbf{u}" >> posts/$(SLUG)/index.qmd
	@echo "$$" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "## Estrutura em Baixo Nível (Rust)" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "Abaixo, uma implementação rigorosa com *Cache-Locality* e zero alocação dinâmica (*heap*)." >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "\`\`\`rust" >> posts/$(SLUG)/index.qmd
	@echo "fn main() {" >> posts/$(SLUG)/index.qmd
	@echo "    // State vector explicitly allocated on the stack" >> posts/$(SLUG)/index.qmd
	@echo "    let mut state: [f64; 2] = [0.0, 0.0];" >> posts/$(SLUG)/index.qmd
	@echo "    " >> posts/$(SLUG)/index.qmd
	@echo "    for _ in 0..1000 {" >> posts/$(SLUG)/index.qmd
	@echo "        update_state(&mut state);" >> posts/$(SLUG)/index.qmd
	@echo "    }" >> posts/$(SLUG)/index.qmd
	@echo "}" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "#[inline(always)]" >> posts/$(SLUG)/index.qmd
	@echo "fn update_state(state: &mut [f64; 2]) {" >> posts/$(SLUG)/index.qmd
	@echo "    state[0] += 0.01;" >> posts/$(SLUG)/index.qmd
	@echo "    state[1] -= 0.01;" >> posts/$(SLUG)/index.qmd
	@echo "}" >> posts/$(SLUG)/index.qmd
	@echo "\`\`\`" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "## Visualização (Manim)" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "::: {.callout-note}" >> posts/$(SLUG)/index.qmd
	@echo "Coloque o arquivo de vídeo do Manim diretamente na pasta do post (\`posts/$(SLUG)/\`) e chame-o abaixo." >> posts/$(SLUG)/index.qmd
	@echo ":::" >> posts/$(SLUG)/index.qmd
	@echo "" >> posts/$(SLUG)/index.qmd
	@echo "![Análise da Resposta Dinâmica](animacao.mp4)" >> posts/$(SLUG)/index.qmd
	@echo "[SYS] Concluído! Template criado em posts/$(SLUG)"

new-en:
	@if [ -z "$(SLUG)" ]; then \
		echo "[ERRO] Não foi possível derivar o SLUG. Passe explicitamente usando SLUG=nome-do-post"; \
		exit 1; \
	fi
	@echo "[SYS] Criando diretório para o post (EN): $(SLUG)"
	@mkdir -p en/posts/$(SLUG)
	@echo "[SYS] Injetando boilerplate (Inglês)..."
	@echo "---" > en/posts/$(SLUG)/index.qmd
	@echo "title: \"$(TITLE)\"" >> en/posts/$(SLUG)/index.qmd
	@echo "description: \"Deterministic and rigorous technical description focused on engineering.\"" >> en/posts/$(SLUG)/index.qmd
	@echo "author: \"Paulo Henrique Rosa\"" >> en/posts/$(SLUG)/index.qmd
	@echo "date: \"$(DATE)\"" >> en/posts/$(SLUG)/index.qmd
	@echo "image: \"cover.gif\"" >> en/posts/$(SLUG)/index.qmd
	@echo "---" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "# $(TITLE)" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "This is the core engineering root. The introduction must be direct and define the technical problem." >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "## Mathematical Formulation" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "The state-space representation is given by:" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "$$" >> en/posts/$(SLUG)/index.qmd
	@echo "\\frac{d\\mathbf{x}}{dt} = A\\mathbf{x} + B\\mathbf{u}" >> en/posts/$(SLUG)/index.qmd
	@echo "$$" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "## Low-Level Structure (Rust)" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "Below is a rigorous implementation highlighting *Cache-Locality* and zero dynamic allocation (*heap*)." >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "\`\`\`rust" >> en/posts/$(SLUG)/index.qmd
	@echo "fn main() {" >> en/posts/$(SLUG)/index.qmd
	@echo "    // State vector explicitly allocated on the stack" >> en/posts/$(SLUG)/index.qmd
	@echo "    let mut state: [f64; 2] = [0.0, 0.0];" >> en/posts/$(SLUG)/index.qmd
	@echo "    " >> en/posts/$(SLUG)/index.qmd
	@echo "    for _ in 0..1000 {" >> en/posts/$(SLUG)/index.qmd
	@echo "        update_state(&mut state);" >> en/posts/$(SLUG)/index.qmd
	@echo "    }" >> en/posts/$(SLUG)/index.qmd
	@echo "}" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "#[inline(always)]" >> en/posts/$(SLUG)/index.qmd
	@echo "fn update_state(state: &mut [f64; 2]) {" >> en/posts/$(SLUG)/index.qmd
	@echo "    state[0] += 0.01;" >> en/posts/$(SLUG)/index.qmd
	@echo "    state[1] -= 0.01;" >> en/posts/$(SLUG)/index.qmd
	@echo "}" >> en/posts/$(SLUG)/index.qmd
	@echo "\`\`\`" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "## Visualization (Manim)" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "::: {.callout-note}" >> en/posts/$(SLUG)/index.qmd
	@echo "Place the Manim video file directly in the post folder (\`en/posts/$(SLUG)/\`) and call it below." >> en/posts/$(SLUG)/index.qmd
	@echo ":::" >> en/posts/$(SLUG)/index.qmd
	@echo "" >> en/posts/$(SLUG)/index.qmd
	@echo "![Dynamic Response Analysis](animacao.mp4)" >> en/posts/$(SLUG)/index.qmd
	@echo "[SYS] Concluído! Template criado em en/posts/$(SLUG)"

gif:
	@if [ -z "$(IN)" ]; then \
		echo "[ERRO] Passe o arquivo de entrada: make gif IN=caminho/do/video.mp4"; \
		exit 1; \
	fi
	@echo "[SYS] Gerando paleta e convertendo $(IN) para GIF de alta qualidade..."
	ffmpeg -i $(IN) -vf "fps=15,scale=720:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse" -y "$${IN%.mp4}.gif"
	@echo "[SYS] Conversão concluída: $${IN%.mp4}.gif"
