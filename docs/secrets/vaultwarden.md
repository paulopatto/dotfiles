# Roadmap de segredos com Vaultwarden e rbw

Alternativa futura ao fluxo com 1Password. O Vaultwarden é um servidor autohospedado em Rust, compatível com clientes Bitwarden. O `rbw` é um cliente CLI independente. A receita abaixo é para uma adoção futura.

1. Prepare um host com Docker Compose, um domínio e um proxy reverso com HTTPS. Use a [receita oficial do Vaultwarden](https://github.com/dani-garcia/vaultwarden/wiki/Using-Docker-Compose), fixe uma versão da imagem `vaultwarden/server`, configure `DOMAIN` com a URL HTTPS e monte um volume persistente em `/data`. Encaminhe o tráfego somente pelo proxy HTTPS.
2. Suba o serviço com `docker compose up -d`, verifique `docker compose logs vaultwarden` e abra o cofre web pela URL configurada. Crie sua conta durante a configuração inicial, habilite MFA, configure `SIGNUPS_ALLOWED=false` e reaplique o Compose.
3. Configure backups protegidos dos dados persistentes e teste a restauração em uma instância separada. No cofre web, crie um item de login `Example API` e use o campo de senha para guardar a credencial.
4. Instale [rbw](https://github.com/doy/rbw) e um programa `pinentry` pelo gerenciador da estação. Configure a conta e valide a sessão:

   ```sh
   rbw config set email operador@example.com
   rbw config set base_url https://vault.example.com
   rbw config set pinentry pinentry
   rbw login
   rbw unlock
   rbw sync
   rbw list
   ```

5. Para disponibilizar a credencial a uma tarefa do mise, use uma subshell e confira o status da leitura antes de executar o comando:

   ```sh
   (
     EXAMPLE_API_TOKEN=$(rbw get "Example API") || exit
     export EXAMPLE_API_TOKEN
     mise run exemplo
   )
   rbw lock
   ```

6. Antes de adotar essa alternativa, valide o login, o backup e a restauração, e avalie separadamente o suporte ao agente SSH para os clientes usados.
