# supervisor-token.sh - give SSH login shells the app's Supervisor token, so
# the ha CLI works there too. s6-overlay already keeps the container
# environment in /run/s6/container_environment; this reads it, copies nothing.
if [ -z "${SUPERVISOR_TOKEN:-}" ] && [ -r /run/s6/container_environment/SUPERVISOR_TOKEN ]; then
  SUPERVISOR_TOKEN=$(cat /run/s6/container_environment/SUPERVISOR_TOKEN)
  export SUPERVISOR_TOKEN
fi
