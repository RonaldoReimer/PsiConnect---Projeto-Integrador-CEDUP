# 💜 PsiConnect

> Plataforma web completa de agendamento, gestão clínica e atendimento psicológico online (teleconsulta nativa WebRTC), desenvolvida em **PHP 8+ MVC**, **MySQL/PDO**, **Bootstrap 5**, **JavaScript** e **Node.js (WebSocket)**.

![PHP](https://img.shields.io/badge/PHP-8%2B-777BB4?style=flat-square&logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-PDO-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Node.js](https://img.shields.io/badge/Node.js-WebSocket-339933?style=flat-square&logo=nodedotjs&logoColor=white)
![WebRTC](https://img.shields.io/badge/WebRTC-Teleconsulta_P2P-5a32a3?style=flat-square&logo=webrtc&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-5.3-7952B3?style=flat-square&logo=bootstrap&logoColor=white)

---

## ✨ Funcionalidades Principais

### 👩‍⚕️ Área da Psicóloga
- **Dashboard Inteligente:** resumo de consultas do dia (online e presenciais), solicitações pendentes, sessões em andamento e atalho para a próxima teleconsulta.
- **Gestão de Agenda:** cadastro de horários livres, aprovação/rejeição de solicitações, encerramento antecipado de consulta com notificação ao paciente e suporte a link externo (Google Meet) como contingência.
- **Teleconsulta Nativa (WebRTC) + Anotações Clínicas:** sala de vídeo e áudio P2P integrada com bloco de anotações clínicas privado, autosave com debounce, criptografia `AES-256-GCM` e controle otimista de concorrência (`HTTP 409`).
- **Prontuário e Observações Clínicas:** histórico sigiloso criptografado por paciente, sincronizado com as anotações feitas durante a teleconsulta.
- **Central de Documentos Psicológicos:** criação de modelos reutilizáveis com preenchimento inteligente de variáveis (`[PACIENTE_NOME]`, `[PSICOLOGA_CRP]`, etc.), rascunhos em editor WYSIWYG (Summernote), emissão oficial imutável com código de autenticidade `SHA-256` e exportação em PDF A4 (DomPDF).
- **Gestão Financeira:** dashboard de faturamento mensal/diário, histórico por paciente, exportação de relatórios em **CSV** e emissão automática de **recibos em PDF**.
- **Chat Privado em Tempo Real:** mensageria instantânea via WebSocket + persistência criptografada em banco.
- **Personalização Institucional:** edição da landing page pública, perfil profissional, valor da sessão e avatar via Cloudinary.

### 🧑‍💻 Área do Paciente
- **Agendamento Online e Presencial:** visualização de horários disponíveis, solicitação de consulta e cancelamento com liberação automática da agenda.
- **Pagamentos Online (Mercado Pago):** integração com Checkout Pro, retorno sincronizado e confirmação automática via Webhook assinado (`HMAC-SHA256`), com geração de comprovante em PDF.
- **Sala de Teleconsulta Segura:** acesso autenticado via token `HMAC-SHA256` com captura de câmera/microfone e controles de mídia.
- **Chat Privado & Notificações:** comunicação direta com a psicóloga após aprovação da consulta e central de notificações em tempo real.
- **Perfil Pessoal:** atualização cadastral, senha e upload seguro de foto de perfil (Cloudinary).

---

## 🛠️ Tecnologias e Integrações

- **Backend:** PHP 8+ (Arquitetura MVC nativa com Front Controller `index.php` e Apache `mod_rewrite`), Composer, PDO/MySQL.
- **Frontend:** HTML5, CSS3 (Tema Deep Purple `theme.css`), Bootstrap 5.3, Bootstrap Icons, JavaScript (ES6+), Summernote Lite, IMask.js.
- **Tempo Real & Vídeo:** Node.js + `ws` (`signaling/server.js`) para sinalização WebRTC (SDP Offer/Answer + Trickle ICE via STUN Google) e entrega instantânea do chat.
- **APIs Externas & Bibliotecas:**
  - **Mercado Pago REST API v1** (GuzzleHttp) — Checkout Pro + Webhook assinado.
  - **Cloudinary Upload API v1_1** — Armazenamento de fotos de perfil com assinatura SHA-1.
  - **DomPDF** — Geração de documentos psicológicos oficiais, recibos e comprovantes em PDF A4.
  - **PHPMailer** — Envio de e-mails de recuperação de senha via SMTP (`STARTTLS`).

---

## 🔒 Segurança

- **Criptografia em Repouso (`AES-256-GCM`):** observações clínicas e mensagens do chat são criptografadas antes da gravação no MySQL (`EncryptionService`).
- **Controle de Acesso (RBAC + IDOR Protection):** validação de perfil (`AuthMiddleware`) e de propriedade de cada recurso (consultas, prontuários, recibos e documentos).
- **Proteção CSRF:** tokens por sessão verificados com `hash_equals` nos endpoints de prontuário e anotações clínicas.
- **Assinaturas Criptográficas (`HMAC-SHA256`):** autenticação das salas WebSocket (tokens com TTL de 1 hora) e validação dos webhooks recebidos do Mercado Pago.
- **Proteção de Credenciais:** acesso direto ao `.env` bloqueado via `.htaccess`.

---

## 📁 Estrutura do Projeto

```text
PsiConnect/
├── app/
│   ├── controllers/      # Controladores MVC (Auth, Paciente, Psicologa, Teleconsulta, Documentos, Financeiro, Pagamento)
│   ├── middlewares/      # AuthMiddleware (RBAC por perfil)
│   ├── models/           # Models PDO (Agendamento, Pagamento, ObservacaoClinica, Documento, Mensagem, etc.)
│   ├── services/         # MercadoPagoService, CloudinaryService, EncryptionService, MailService, ObservacaoClinicaService
│   └── views/            # Templates PHP/Bootstrap (auth, home, paciente, psicologa, teleconsulta, financeiro, layouts)
├── config/               # Conexão MySQL, carregador de .env, Cloudinary e Mail
├── database/             # schema.sql, seeds.sql e migrations
├── docs/                 # Documentação técnica, diagramas Mermaid e Manual_APIs_PsiConnect.pdf
├── public/
│   ├── assets/css/       # theme.css (identidade visual global)
│   └── js/               # webrtc.js, teleconsulta-notas.js, prontuario-observacoes.js
├── signaling/            # Servidor Node.js WebSocket (server.js) para WebRTC e Chat
├── index.php             # Front Controller e roteamento MVC
└── .htaccess             # Rewrite rules e proteção do .env
```

---

## 🚀 Como Executar Localmente (XAMPP)

### Pré-requisitos
- **XAMPP** (Apache com `mod_rewrite` + PHP 8+ + MySQL)
- **Composer**
- **Node.js** (v18+ recomendado)

### 1. Clonar o repositório
Coloque o projeto dentro do diretório `htdocs` do XAMPP:
```bash
cd C:\xampp\htdocs
git clone <url-do-repositorio> PsiConnect
cd PsiConnect
```

### 2. Instalar dependências PHP e Node.js
```bash
# Dependências PHP (DomPDF, Guzzle, PHPMailer)
composer install

# Dependências do servidor de sinalização WebSocket
cd signaling
npm install
cd ..
```

### 3. Configurar o banco de dados
1. Inicie **Apache** e **MySQL** pelo painel do XAMPP.
2. Crie o banco de dados `psiconnect` no phpMyAdmin (ou CLI MySQL).
3. Importe `database/schema.sql` e, opcionalmente, `database/seeds.sql`.
4. Caso necessário, ajuste as credenciais em `config/database.php`.

### 4. Configurar variáveis de ambiente (`.env`)
Crie o arquivo `.env` na raiz do projeto com base nas variáveis abaixo:

```env
APP_ENV=local
APP_URL=http://localhost/PsiConnect

# Chave AES-256-GCM em Base64 (32 bytes)
APP_ENCRYPTION_KEY="sua_chave_base64_de_32_bytes"

# Servidor WebSocket (Signaling)
SIGNALING_PORT=3001
SIGNALING_SECRET=seu_segredo_hmac_compartilhado

# Mercado Pago
MERCADOPAGO_ACCESS_TOKEN=APP_USR-...
MERCADOPAGO_PUBLIC_KEY=APP_USR-...
MERCADOPAGO_WEBHOOK_SECRET=seu_webhook_secret
MERCADOPAGO_IS_TEST=true

# Cloudinary
CLOUDINARY_CLOUD_NAME=seu_cloud_name
CLOUDINARY_API_KEY=sua_api_key
CLOUDINARY_API_SECRET=seu_api_secret
```

> **Dica:** Para gerar uma `APP_ENCRYPTION_KEY` válida (32 bytes em Base64) via terminal:
> ```bash
> php -r "echo base64_encode(random_bytes(32)) . PHP_EOL;"
> ```

### 5. Iniciar o servidor WebSocket (Teleconsulta & Chat)
Em um terminal dedicado:
```bash
cd signaling
npm start
```
O servidor iniciará em `ws://localhost:3001` (health check em `http://localhost:3001`).

### 6. Acessar a aplicação
Abra no navegador:
- **Landing Page:** `http://localhost/PsiConnect/`
- **Login:** `http://localhost/PsiConnect/auth/login`

---

## 📚 Documentação Adicional

- **Manual Técnico das APIs (PDF):** [`docs/Manual_APIs_PsiConnect.pdf`](docs/Manual_APIs_PsiConnect.pdf)
- **Diagramas de Arquitetura e Fluxos:** [`docs/diagramas_mermaid/`](docs/diagramas_mermaid/)
- **Servidor de Sinalização:** [`signaling/README.md`](signaling/README.md)

---

## 📄 Licença

Projeto desenvolvido para fins acadêmicos e demonstração técnica da plataforma **PsiConnect**.
