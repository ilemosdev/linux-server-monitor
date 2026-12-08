# Linux Server Monitor

Um projeto de monitoramento básico de um ambiente Linux utilizando Bash.

## Objetivo

Desenvolver um script capaz de coletar informações do sistema, verificar o uso de memória RAM e armazenamento e gerar relatórios automaticamente.

## Funcionalidades

- Exibição da data e hora.
- Identificação do servidor e usuário atual.
- Verificação do tempo de atividade do sistema.
- Monitoramento do uso de memória RAM.
- Monitoramento do armazenamento em disco.
- Alertas quando o uso de RAM ou disco atingir 80%.
- Geração automática de relatórios utilizando Cron.

## Tecnologias utilizadas

- Linux (Ubuntu via WSL)
- Bash
- Cron
- Comandos Linux: `free`, `df`, `uptime`, `hostname`, `whoami`
- `awk` e `tr`

## Estrutura do projeto

```text
linux-server-monitor/
├── docs/
├── logs/
│   ├── teste.log
│   └── relatorio.log
├── scripts/
│   └── monitor.sh
└── README.md
```

## Como executar

Dê permissão de execução ao script:

```bash
chmod +x scripts/monitor.sh
```

Execute o monitoramento:

```bash
./scripts/monitor.sh
```

## Automação

O Cron está configurado para executar o script a cada 5 minutos e adicionar os resultados ao arquivo `logs/relatorio.log`.

## Observação

Este projeto foi desenvolvido como laboratório prático de estudos em Linux, Bash e automação.
