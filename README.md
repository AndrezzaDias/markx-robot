# Projeto de Automação de Testes - MarkX

Este projeto contém testes automatizados para um aplicativo de gerenciamento de tarefas, utilizando Robot Framework e Appium.

## Tecnologias Utilizadas

- **Robot Framework**: Framework de automação de testes.
- **AppiumLibrary**: Biblioteca para automação de testes mobile (Android/iOS).
- **Python**: Linguagem de programação base.

---

## Pré-requisitos

Antes de começar, você vai precisar ter instalado em sua máquina:
- [Python 3.x](https://www.python.org/downloads/)
- [Node.js e npm](https://nodejs.org/en/)
- [Appium Server](http://appium.io/): `npm install -g appium`
- Appium-Doctor: `npm install -g appium-doctor` para verificar a instalação.
- Um emulador Android configurado ou um dispositivo físico.

---

## Instalação do Projeto

1. **Clone o repositório:**
   ```bash
   git clone https://github.com/AndrezzaDias/markx-robot
   cd markx-robot
   ```

2. **Crie e ative um ambiente virtual (recomendado):**
   ```bash
   # No Windows
   python -m venv venv
   .\venv\Scripts\activate
   ```

3. **Instale as dependências do Python:**
   ```bash
   pip install robotframework robotframework-appiumlibrary
   ```

---

## Como Executar os Testes

1. **Inicie o servidor Appium** em um terminal separado:
   ```bash
   appium
   ```

2. **Execute os testes** usando o comando abaixo na raiz do projeto:
   ```bash
   # Para rodar todos os testes
   robot -d ./results tests/

   # Para rodar apenas os testes com uma tag específica (ex: 'remove')
   robot -d ./results -i remove tests/
   ```

Os resultados, incluindo `log.html` e `report.html`, serão gerados na pasta `results/`.
