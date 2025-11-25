# Laravel CRUD com Docker (Categorias)

Projeto Laravel configurado para rodar com Docker (MySQL + Nginx + PHP-FPM). Contém um CRUD simples para `Categoria` (id, nome, descricao, timestamps).

## Requisitos
- Docker e Docker Compose instalados
- (Opcional para assets) Node.js e npm instalados no host

## Como subir o ambiente (rápido)
1. Subir containers:

```bash
docker-compose up -d
```

2. Executar o script de setup (automatiza composer/migrations):

```bash
bash scripts/setup.sh
```

Isso fará:
- `composer install` dentro do container `app`
- `php artisan key:generate`
- `php artisan migrate`
- cria `storage:link` se necessário

3. (Opcional) Instalar dependências de frontend e compilar assets

Se quiser rodar o Vite e compilar assets, execute no host (ou em container com Node):

```bash
npm install
npm run dev    # ou `npm run build` para produção
```

## Acesso
- Abra: http://localhost:8000/categorias

## Variáveis de ambiente
Um arquivo `.env` básico foi adicionado apontando para o serviço MySQL do `docker-compose`:

- `DB_HOST=db`
- `DB_DATABASE=laravel_db`
- `DB_USERNAME=db_user`
- `DB_PASSWORD=db_password`

Se quiser alterar, edite o arquivo `.env` e rode `docker-compose restart` no serviço `app`.

## Scripts úteis
- `bash scripts/setup.sh` — sobe containers (já devem estar up), instala dependências e roda migrations.

## Observações
- O `Dockerfile` atual fornece PHP-FPM mas não inclui Node.js; para compilar assets dentro do container é preciso estender a imagem ou compilar no host.
- Se houver problemas de permissão, execute:

```bash
docker-compose exec -u root app chown -R www-data:www-data /var/www
```

---

Se quiser, eu posso:
- ajustar o `Dockerfile` para incluir Node.js e rodar `npm install` automaticamente, ou
- criar um `Makefile` com comandos convenientes.
<p align="center"><a href="https://laravel.com" target="_blank"><img src="https://raw.githubusercontent.com/laravel/art/master/logo-lockup/5%20SVG/2%20CMYK/1%20Full%20Color/laravel-logolockup-cmyk-red.svg" width="400" alt="Laravel Logo"></a></p>

<p align="center">
<a href="https://github.com/laravel/framework/actions"><img src="https://github.com/laravel/framework/workflows/tests/badge.svg" alt="Build Status"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/dt/laravel/framework" alt="Total Downloads"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/v/laravel/framework" alt="Latest Stable Version"></a>
<a href="https://packagist.org/packages/laravel/framework"><img src="https://img.shields.io/packagist/l/laravel/framework" alt="License"></a>
</p>

## About Laravel

Laravel is a web application framework with expressive, elegant syntax. We believe development must be an enjoyable and creative experience to be truly fulfilling. Laravel takes the pain out of development by easing common tasks used in many web projects, such as:

- [Simple, fast routing engine](https://laravel.com/docs/routing).
- [Powerful dependency injection container](https://laravel.com/docs/container).
- Multiple back-ends for [session](https://laravel.com/docs/session) and [cache](https://laravel.com/docs/cache) storage.
- Expressive, intuitive [database ORM](https://laravel.com/docs/eloquent).
- Database agnostic [schema migrations](https://laravel.com/docs/migrations).
- [Robust background job processing](https://laravel.com/docs/queues).
- [Real-time event broadcasting](https://laravel.com/docs/broadcasting).

Laravel is accessible, powerful, and provides tools required for large, robust applications.

## Learning Laravel

Laravel has the most extensive and thorough [documentation](https://laravel.com/docs) and video tutorial library of all modern web application frameworks, making it a breeze to get started with the framework.

You may also try the [Laravel Bootcamp](https://bootcamp.laravel.com), where you will be guided through building a modern Laravel application from scratch.

If you don't feel like reading, [Laracasts](https://laracasts.com) can help. Laracasts contains thousands of video tutorials on a range of topics including Laravel, modern PHP, unit testing, and JavaScript. Boost your skills by digging into our comprehensive video library.

## Laravel Sponsors

We would like to extend our thanks to the following sponsors for funding Laravel development. If you are interested in becoming a sponsor, please visit the [Laravel Partners program](https://partners.laravel.com).

### Premium Partners

- **[Vehikl](https://vehikl.com/)**
- **[Tighten Co.](https://tighten.co)**
- **[WebReinvent](https://webreinvent.com/)**
- **[Kirschbaum Development Group](https://kirschbaumdevelopment.com)**
- **[64 Robots](https://64robots.com)**
- **[Curotec](https://www.curotec.com/services/technologies/laravel/)**
- **[Cyber-Duck](https://cyber-duck.co.uk)**
- **[DevSquad](https://devsquad.com/hire-laravel-developers)**
- **[Jump24](https://jump24.co.uk)**
- **[Redberry](https://redberry.international/laravel/)**
- **[Active Logic](https://activelogic.com)**
- **[byte5](https://byte5.de)**
- **[OP.GG](https://op.gg)**

## Contributing

Thank you for considering contributing to the Laravel framework! The contribution guide can be found in the [Laravel documentation](https://laravel.com/docs/contributions).

## Code of Conduct

In order to ensure that the Laravel community is welcoming to all, please review and abide by the [Code of Conduct](https://laravel.com/docs/contributions#code-of-conduct).

## Security Vulnerabilities

If you discover a security vulnerability within Laravel, please send an e-mail to Taylor Otwell via [taylor@laravel.com](mailto:taylor@laravel.com). All security vulnerabilities will be promptly addressed.

## License

The Laravel framework is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
