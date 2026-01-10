## Como executar o projeto

### Pré-requisitos
- Ruby
- Bundler 
- Watchman

### Instalação das dependências
```bash
bundle install
```

### Rodar projeto em modo dev
```bash
bin/dev
```
###

🚀 Desafio Técnico – Ruby on Rails Full Stack (Pleno)
⏱️ Tempo estimado: até 1 hora

Criar uma tela única em Rails que consuma uma API externa real e atualize dados sem reload.

Requisitos:
	•	Rails + Stimulus
	•	Rails Components (ViewComponent)
	•	Flowbite
	•	Consumo de API externa

API a ser usada:

https://jsonplaceholder.typicode.com/users/1

Model:
Task
	•	title (string)
	•	completed (boolean)
	•	external_user_name
	•	external_company
	•	external_city

Funcionalidade:
	•	Botão “Sincronizar usuário”
	•	Ao clicar:
	•	Backend consome a API
	•	Atualiza os campos da task
	•	Frontend atualiza a tela via Stimulus (sem reload)

Entrega:
	•	Repo no GitHub
	•	README curto explicando como rodar

🎯 Avaliamos: Rails, consumo de API, Stimulus, Components e organização do código.
