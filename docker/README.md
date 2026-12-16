# CFA Tutorial — reprodução com Docker

## Visão geral

A imagem de auditoria usa `rocker/r-ver:4.5.2`, Quarto 1.9.37, os pacotes de `renv.lock` e ferramentas para HTML, PDF e Word. O serviço copia o checkout local para uma pasta isolada no contêiner, incluindo arquivos novos. Caches, saídas anteriores e configurações privadas ficam fora da cópia. As simulações reaproveitam os oito RDS distribuídos.

## Conteúdo

| Arquivo | Função |
| --- | --- |
| `Dockerfile` | Constrói o ambiente de renderização |
| `docker-compose.yml` | Monta o checkout em modo somente leitura e disponibiliza o destino local `docs/` |
| `audit.bat` | Executa a auditoria no Windows |
| `audit.sh` | Executa a auditoria no Linux/macOS |
| `audit-render.sh` | Prepara a cópia no contêiner, renderiza, confere e exporta os resultados |

O [`.dockerignore` da raiz](../.dockerignore) filtra o contexto de construção. O usuário executa somente o lançador correspondente ao seu sistema.

## Instruções de uso

Instale e inicie o Docker com suporte a containers Linux. Na raiz do projeto, execute:

```powershell
.\docker\audit.bat
```

No Linux/macOS:

```bash
bash docker/audit.sh
```

Os lançadores localizam o Compose pela própria pasta. A imagem padrão é `phdpablo/cfa-tutorial:4.5.2`; a variável `CFA_IMAGE` permite selecionar outra referência compatível. Uma imagem local com essa tag é reutilizada. Se estiver ausente, o Docker baixa a imagem publicada no [Docker Hub](https://hub.docker.com/r/phdpablo/cfa-tutorial).

O serviço gera HTML, PDF e Word dentro do container e exporta `docs` somente após o sucesso da renderização e das verificações. Os principais produtos são `docs/index.html`, `docs/cfa-tutorial.pdf`, `docs/cfa-tutorial.docx`, `docs/audit-summary.txt` e `docs/audit-inputs.sha256`. A exportação pode substituir arquivos existentes em `docs`. Em caso de falha, consulte as mensagens do terminal; os produtos locais de uma execução anterior podem continuar na pasta.

O container é removido ao encerrar e a imagem permanece disponível para outras execuções. Não há etapa separada de parada nem abertura de RStudio ou Jupyter. O audit usa as alterações locais do checkout na próxima execução. Para atualizar uma cópia em cache da imagem padrão após uma atualização no Docker Hub, execute `docker pull phdpablo/cfa-tutorial:4.5.2`.

A receita de construção permite preparar o ambiente de renderização localmente. Essa etapa é opcional para usar a imagem publicada. Para construir uma nova imagem, execute separadamente, a partir da raiz:

```bash
docker build --platform linux/amd64 --progress=plain -f docker/Dockerfile -t phdpablo/cfa-tutorial:4.5.2 .
```

A construção requer internet e restaura o lockfile. Os lançadores de auditoria não constroem nem publicam imagens.
