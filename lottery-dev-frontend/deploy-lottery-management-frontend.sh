#/bin/bash

MODULE=lottery-management-frontend

case "$1" in
  start)
    docker compose down ${MODULE}
    docker compose pull ${MODULE}
    docker compose up -d ${MODULE}
    ;;
  stop)
    docker compose down ${MODULE}
    ;;
  restart)
    docker compose restart ${MODULE}
    ;;
  recreate)
    docker compose up -d --force-recreate ${MODULE}
    ;;
  *)
    echo "Usage: $0 {start|stop|restart|recreate}"
    ;;
esac