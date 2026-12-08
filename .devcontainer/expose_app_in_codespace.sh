[ "$CODESPACES" = "true" ] || { echo '(skipping GitHub Codespaces-specific setup for application port)'; exit 0; }
APP_PORT=3000
echo
echo 'GitHub codespace detected: exposing application port publicly at'
echo "https://${CODESPACE_NAME}-${APP_PORT}.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN}"
echo
gh codespace ports visibility ${APP_PORT}:public -c "$CODESPACE_NAME"
