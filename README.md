# Haskell - Biblioteca JSON (hs2json)

## Nome do Aluno: Danniel Cristie

## Demonstração em Vídeo
Assista à explicação e demonstração do projeto aqui: [Haskell - Biblioteca JSON (hs2json) - Explicação e Demo](https://youtu.be/lEO2D2MLMO)

## Descrição

Este projeto é uma biblioteca para criar, manipular e renderizar dados no formato JSON utilizando Haskell. Ele inclui módulos para a representação de dados JSON, renderização simples e renderização formatada ("pretty-printing").

Acompanha um executável que demonstra as diferentes formas de exibir um mesmo objeto JSON utilizando os módulos da biblioteca.

**Tecnologias:**
- **Linguagem:** Haskell
- **Ferramenta de Build:** Stack

## Como Usar

### Pré-requisitos

-   [Haskell Stack](https://docs.haskellstack.org/en/stable/install_and_upgrade/)

### Instruções

1.  **Clone o repositório:**
    ```bash
    # Substitua pela URL correta do seu repositório
    git clone https://github.com/dannielcristie/hs2json.git
    cd hs2json
    ```

2.  **Compile o projeto:**
    Este comando baixa as dependências e compila tanto a biblioteca quanto o executável.
    ```bash
    stack build
    ```

### Usando o Executável de Demonstração

Para ver a saída de exemplo que demonstra as funcionalidades da biblioteca, execute:

```bash
stack run
```

**Saída Esperada:**

```
=== Renderização Simples ===
{"nome": "João Silva", "idade": 30.0, "ativo": true, "endereço": {"rua": "Av. Principal", "número": 123.0, "cidade": "Fortaleza"}, "hobbies": ["programação", "leitura", "música"]}

=== Renderização Compacta ===
{"nome": "João Silva", "idade": 30.0, "ativo": true, "endereço": {"rua": "Av. Principal", "número": 123.0, "cidade": "Fortaleza"}, "hobbies": ["programação", "leitura", "música"]}

=== Renderização Pretty (largura 40) ===
{"nome": "João Silva",
"idade": 30.0,
"ativo": true,
"endereço": {"rua": "Av. Principal",
"número": 123.0,
"cidade": "Fortaleza"},
"hobbies": ["programação",
"leitura",
"música"]}

=== Renderização Pretty (largura 80) ===
{"nome": "João Silva", "idade": 30.0, "ativo": true, "endereço": {"rua": "Av. Principal", "número": 123.0, "cidade": "Fortaleza"}, "hobbies": ["programação", "leitura", "música"]}
```

### Usando a Biblioteca Interativamente (GHCi)

Você pode carregar os módulos da biblioteca em um ambiente interativo para testar as funções.

1.  **Inicie o GHCi com o contexto do projeto:**
    ```bash
    stack ghci
    ```

2.  **Importe os módulos e teste:**
    ```haskell
    -- No GHCi:
    > import SimpleJSON
    > import qualified PrettyJSON
    > import Prettify (pretty)

    > let meuJson = JObject [("curso", JString "Ciência da Computação"), ("ano", JNumber 2025)]
    > meuJson
    JObject [("curso",JString "Ci\234ncia da Computa\231\227o"),("ano",JNumber 2025.0)]

    > putStrLn $ pretty 20 $ PrettyJSON.renderJValue meuJson
    {"curso": "Ciência da Computação",
    "ano": 2025.0}
    ```

## Módulos da Biblioteca

A funcionalidade é dividida nos seguintes módulos, localizados na pasta `src/`:

-   `SimpleJSON`: Define a estrutura de dados `JValue` para representar valores JSON e funções básicas para acessar os dados.
-   `PutJSON`: Contém uma função para renderizar um `JValue` em uma `String` de forma direta e simples.
-   `Prettify`: Implementa um sistema combinador genérico para formatação de documentos, permitindo a renderização com diferentes larguras de linha.
-   `PrettyJSON`: Utiliza o `Prettify` para implementar a renderização formatada ("pretty-printing") de valores `JValue`, tratando de escapes de caracteres e layout.