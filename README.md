# 🧮 Calculadora RPN com Bison/Flex e `dc`

Este projeto implementa uma **calculadora baseada em notação pós‑fixada (RPN)** usando:

- **Flex** para análise léxica  
- **Bison** para análise sintática  
- **C** para a lógica semântica  
- **`dc`** (desk calculator) como backend de execução  

O objetivo é transformar expressões infixadas como:
a = 3 + 5 * 2 a

em instruções RPN compatíveis com o `dc`.

---

## 🚀 Funcionalidades

- Atribuição de variáveis (`x = 10`)
- Avaliação de expressões aritméticas:
  - `+`, `-`, `*`, `/`, `^`
- Suporte a parênteses
- Carregamento de variáveis previamente definidas
- Geração automática de registos (`0–9`, `A–Z`, `a–z`)
- Tabela hash para mapear variáveis → registos
- Integração direta com o `dc`

---

## 🧱 Arquitetura

O projeto é composto por:

| Ficheiro | Função |
|---------|--------|
| `calc.l` | Lexer (Flex) — identifica tokens como números, IDs e operadores |
| `calc.y` | Parser (Bison) — define a gramática e gera código RPN |
| `hash.c/.h` | Implementação da tabela hash para variáveis |
| `Makefile` | Automação da compilação |
| `calc` | Executável final |

---

## 🔧 Como compilar

Certifica‑te de que tens **Flex**, **Bison** e um compilador C instalados.

Depois basta:

```bash
make
```

Para executar basta fazer:
```bash
./calc
```