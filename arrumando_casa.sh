#!/usr/bin/env bash
# Arrumando a casa com Linux
# Organiza arquivos por extensao, criando uma pasta para cada tipo.
#
# Uso:
#   ./arrumando_casa.sh              # modo demo (pasta temporaria, seguro)
#   ./arrumando_casa.sh PASTA        # organiza os arquivos da PASTA indicada
#
# No modo demo ele cria arquivos de exemplo numa pasta temporaria,
# organiza e mostra o resultado. Nao mexe em nada fora da pasta demo.

set -u

organizar() {
    local pasta="$1"
    local total=0
    local arquivo nome extensao destino

    for arquivo in "$pasta"/*; do
        [ -f "$arquivo" ] || continue
        nome="$(basename "$arquivo")"
        case "$nome" in
            *.*) extensao="${nome##*.}" ;;
            *)   extensao="sem-extensao" ;;
        esac
        # deixa a extensao em minusculas
        extensao="$(printf '%s' "$extensao" | tr '[:upper:]' '[:lower:]')"
        destino="$pasta/$extensao"
        mkdir -p "$destino"
        mv -- "$arquivo" "$destino/"
        echo "  $nome  ->  $extensao/"
        total=$((total + 1))
    done
    echo "Total organizado: $total arquivo(s)."
    return 0
}

mostrar_arvore() {
    local pasta="$1"
    (cd "$pasta" && find . -mindepth 1 | sort | sed 's|^\./|  |')
}

if [ "$#" -ge 1 ]; then
    if [ ! -d "$1" ]; then
        echo "Erro: a pasta '$1' nao existe." >&2
        exit 1
    fi
    echo "Organizando: $1"
    organizar "$1"
    echo "Resultado:"
    mostrar_arvore "$1"
    exit 0
fi

# ---------- Modo demo (seguro: so mexe na pasta temporaria) ----------
DEMO="$(mktemp -d)"
trap 'rm -rf "$DEMO"' EXIT

echo "=== Arrumando a casa com Linux (demo) ==="
echo "Pasta temporaria da demo: $DEMO"
echo

# arquivos de exemplo baguncados
for nome in foto1.jpg foto2.PNG relatorio.pdf trabalho.docx \
            musica.mp3 planilha.xlsx anotacoes.txt script.py \
            apresentacao.pptx LEIAME; do
    echo "conteudo de exemplo" > "$DEMO/$nome"
done

echo "Antes (bagunca):"
mostrar_arvore "$DEMO"
echo
echo "Organizando por extensao..."
organizar "$DEMO"
echo
echo "Depois (arrumado):"
mostrar_arvore "$DEMO"
echo

# autoteste: confere se cada arquivo foi para a pasta certa
falhas=0
for esperado in jpg/foto1.jpg png/foto2.PNG pdf/relatorio.pdf \
                docx/trabalho.docx mp3/musica.mp3 xlsx/planilha.xlsx \
                txt/anotacoes.txt py/script.py pptx/apresentacao.pptx \
                sem-extensao/LEIAME; do
    if [ ! -f "$DEMO/$esperado" ]; then
        echo "FALHA: $esperado nao encontrado"
        falhas=$((falhas + 1))
    fi
done

if [ "$falhas" -eq 0 ]; then
    echo "TESTE OK - todos os 10 arquivos organizados corretamente."
    exit 0
else
    echo "TESTE FALHOU - $falhas arquivo(s) fora do lugar."
    exit 1
fi
