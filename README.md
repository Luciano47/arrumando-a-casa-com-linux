# Arrumando a casa com Linux

Script em Bash que organiza arquivos por extensão: cria uma pasta para
cada tipo (`jpg/`, `pdf/`, `mp3/`...) e move cada arquivo para a sua.

## Como rodar

Modo demo (seguro — cria arquivos de exemplo numa pasta temporária,
organiza, mostra o antes/depois e apaga a pasta no fim):

```bash
bash arrumando_casa.sh
```

Organizar uma pasta de verdade:

```bash
bash arrumando_casa.sh ~/Downloads
```

Arquivos sem extensão vão para a pasta `sem-extensao/`. A demo termina
com um autoteste que confere se os 10 arquivos de exemplo foram para as
pastas certas (`TESTE OK`).
