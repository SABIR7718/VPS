#!/bin/bash

# Start ttyd with bash and allow reconnects
ttyd -p 8080 --permit-write --reconnect /bin/bash