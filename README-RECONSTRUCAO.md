# Jhonnie Beer 3.2.7 — reconstrução local

## Fontes utilizadas

- `Uni-PDV-3.1.zip`: referência da estrutura e da distribuição original Uni-PDV 3.1.
- `jhonnie-beer-feature-jhonnie-beer-customization.zip`: fonte principal da reconstrução, pois contém a aplicação personalizada completa, versão 3.2.7, seus módulos, configurações, arquivos Electron/React, testes e workflow Windows.
- Logo enviada na conversa em 04/12/2026: substitui `Logo-Jhonnie-Beer.jpeg`; o `icon.ico` foi regenerado pelo script `tools/generate-icon.py`.

## Preservado do projeto personalizado

Interface React, Electron, SQLite, NFC-e, autenticação e gestão de operadores, modos Compacto/Completo, temas, backup e restauração, análise de estoque, compras/financeiro, rentabilidade, agenda, notificações, atividades, relatórios, integração Zé Delivery em modo de preparação, conexão Android/LAN, impressora e gaveta conforme a implementação existente no ZIP de customization.

O fluxo de ativação offline não foi reintroduzido. Os arquivos de build legados foram normalizados para usar o pipeline atual sem geração de chaves de licença.

## Melhorias reaplicadas nesta reconstrução

- Persistência do tamanho, posição e estado maximizado da janela Electron.
- Prévia de custo, preço, lucro bruto, margem e markup no cadastro de produtos.
- Snapshot do custo conhecido no momento da venda; a rentabilidade prioriza esse custo histórico e usa o custo atual como estimativa para vendas antigas.
- Logo oficial atualizada e ícone Windows regenerado.

## Validações realizadas neste ambiente

- `node --check main.js`: aprovado.
- `node --check preload.js`: aprovado.
- `node --check nfce.js`: aprovado.
- `node --check mobile-server.js`: aprovado.
- `node --check operator-auth.js`: aprovado.
- `node --no-warnings --test uni-3.2.test.cjs`: 3 testes aprovados.

A instalação das dependências (`npm ci`) excedeu o limite de execução disponível neste ambiente. Portanto, a compilação Vite e a geração do instalador Windows ainda precisam ser executadas em Windows com Node.js 22 e Python 3.12. Use `BUILD-WINDOWS-3.2.7.bat`.

## Recursos ainda não recuperados do histórico

O ZIP de customization enviado não contém o suporte a produtos vendidos por volume (litros/ml) nem a composição fixa de Drinks misturando componentes por volume e por unidade que foram desenvolvidos e testados posteriormente. Esses commits não estão presentes nos arquivos enviados. Eles precisam ser reimplementados e validados nesta fonte antes de considerar essa funcionalidade restaurada.

A integração real do Zé Delivery também continua dependendo das credenciais e documentação oficiais da conta. O módulo de preparação e suas preferências locais estão presentes, sem simular pedidos ou sincronização.
