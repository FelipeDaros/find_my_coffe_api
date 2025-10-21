# Find My Coffee API ☕

API REST desenvolvida em Ruby on Rails para localizar cafeterias pela região desejada. Este projeto foi desenvolvido através do curso da escola de programação "One Bit Code".

## 📋 Sobre o Projeto

A Find My Coffee API permite que usuários encontrem cafeterias próximas à sua localização, visualizem informações detalhadas sobre cada estabelecimento e contribuam com avaliações. A API utiliza coordenadas geográficas (latitude e longitude) para realizar buscas por proximidade.

## 🚀 Tecnologias Utilizadas

- **Ruby 3.x**
- **Ruby on Rails 8.0.3**
- **PostgreSQL** com extensão **PostGIS** para dados geoespaciais
- **Docker** para containerização do banco de dados
- **JBuilder** para serialização JSON
- **RGeo** para manipulação de dados geográficos

## 🏗️ Arquitetura

### Modelos

- **Store**: Representa uma cafeteria com localização geográfica
- **Rating**: Avaliações dos usuários para as cafeterias

### Funcionalidades

- ✅ Cadastro de cafeterias com coordenadas geográficas
- ✅ Busca de cafeterias por proximidade geográfica
- ✅ Sistema de avaliações com notas e comentários
- ✅ Cálculo automático de média de avaliações
- ✅ API RESTful com endpoints JSON

## 🛠️ Configuração do Ambiente

### Pré-requisitos

- Ruby 3.x
- Rails 8.0.3
- Docker e Docker Compose
- Git

### Instalação

1. **Clone o repositório**
```bash
git clone https://github.com/FelipeDaros/find_my_coffe_api.git
cd find_my_coffe_api
```

2. **Instale as dependências**
```bash
bundle install
```

3. **Configure as variáveis de ambiente**
```bash
# Crie o arquivo .env na raiz do projeto
cp .env.example .env
```

4. **Configuração do arquivo .env**
```env
DATABASE_USERNAME=postgres
DATABASE_PASSWORD=@@123
DATABASE_HOST=localhost
DATABASE_PORT=5432
GOOGLE_PLACES_API_KEY=sua_chave_aqui
```

5. **Inicie o banco de dados PostgreSQL com PostGIS**
```bash
docker-compose up -d
```

6. **Execute as migrações**
```bash
rails db:create
rails db:migrate
```

7. **Inicie o servidor**
```bash
rails server
```

## 📊 Estrutura do Banco de Dados

### Tabela: stores
- `id`: Identificador único
- `name`: Nome da cafeteria
- `address`: Endereço completo
- `google_place_id`: ID do Google Places
- `longlat`: Coordenadas geográficas (PostGIS POINT)

### Tabela: ratings
- `id`: Identificador único
- `value`: Nota da avaliação (1-5)
- `opinion`: Comentário do usuário
- `user_name`: Nome do avaliador
- `store_id`: Referência à cafeteria

## 🔗 Endpoints da API

### Stores

**GET** `/api/v1/stores`
- Lista todas as cafeterias
- Parâmetros opcionais: `longitude`, `latitude` (para busca por proximidade)

**GET** `/api/v1/stores/:id`
- Detalhes de uma cafeteria específica

### Ratings

**POST** `/api/v1/ratings`
- Cria uma nova avaliação
- Cria automaticamente a cafeteria se não existir

### Exemplos de Uso

**Buscar cafeterias próximas:**
```bash
GET /api/v1/stores?longitude=-46.6333&latitude=-23.5505
```

**Criar uma avaliação:**
```bash
POST /api/v1/ratings
Content-Type: application/json

{
  "rating": {
    "value": 5,
    "opinion": "Excelente café!",
    "user_name": "João Silva"
  },
  "store": {
    "name": "Café da Esquina",
    "address": "Rua das Flores, 123",
    "longitude": -46.6333,
    "latitude": -23.5505,
    "google_place_id": "ChIJexample123"
  }
}
```

## 🧪 Testes

Execute os testes com:
```bash
# Executar todos os testes
rails test

# Executar testes específicos
rails test test/models/store_test.rb
```

## 🐳 Docker

O projeto inclui configuração Docker para o banco PostgreSQL com PostGIS:

```yaml
version: '3.8'
services:
  postgres:
    image: postgis/postgis:latest
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: "@@123"
      POSTGRES_DB: find_my_coffe_api_development
    ports:
      - "5432:5432"
```

## 📈 Funcionalidades Implementadas

- [x] Setup inicial do projeto Rails
- [x] Configuração PostgreSQL com PostGIS
- [x] Modelos Store e Rating
- [x] Sistema de coordenadas geográficas
- [x] API endpoints RESTful
- [x] Busca por proximidade geográfica
- [x] Sistema de avaliações
- [x] Containerização com Docker
- [x] Validações e tratamento de erros

## 🔮 Próximas Funcionalidades

- [ ] Autenticação de usuários
- [ ] Upload de imagens das cafeterias
- [ ] Integração com Google Places API
- [ ] Sistema de favoritos
- [ ] Notificações push
- [ ] Testes automatizados completos

## 🤝 Contribuição

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📝 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 👨‍💻 Desenvolvedor

**[Seu Nome]**

🔗 **Redes Sociais:**
- 💼 LinkedIn: [seu-linkedin](https://www.linkedin.com/in/felipe-daros-89a247182/)
- 🐱 GitHub: [seu-github](https://github.com/FelipeDaros)
- instagram [seu-instagram]('https://www.instagram.com/felipe_daros/')
- 📧 Email: felipe-daros@hotmail.com
---

⭐ **Se este projeto te ajudou, deixe uma estrela!**

Desenvolvido com ❤️ durante o curso da **One Bit Code**