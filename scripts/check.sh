#!/usr/bin/env bash
set -u

errors=0

check_command() {
  command_name="$1"
  if command -v "$command_name" >/dev/null 2>&1; then
    printf '[OK] %s encontrado\n' "$command_name"
  else
    printf '[ERRO] %s não encontrado\n' "$command_name"
    errors=$((errors + 1))
  fi
}

check_command git
check_command docker
check_command aws

if command -v docker >/dev/null 2>&1; then
  if docker info >/dev/null 2>&1; then
    printf '[OK] Docker Engine está ativo\n'
  else
    printf '[ERRO] Docker instalado, mas o Engine não está ativo ou acessível\n'
    errors=$((errors + 1))
  fi

  if docker compose version >/dev/null 2>&1; then
    printf '[OK] Docker Compose v2 encontrado\n'
  else
    printf '[ERRO] Docker Compose v2 não encontrado\n'
    errors=$((errors + 1))
  fi
fi

if [ "$errors" -eq 0 ]; then
  printf '\nAmbiente pronto para a aula.\n'
  exit 0
fi

printf '\nForam encontrados %s problema(s). Consulte docs/01-instalacao.md.\n' "$errors"
exit 1

