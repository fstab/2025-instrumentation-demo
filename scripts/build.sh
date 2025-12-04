#!/bin/bash

set -e

cd demo/frontend
podman build -t 2025-instrumentation-demo/frontend .
cd -
#rm -f images/frontend.tar
#podman save 2025-instrumentation-demo/frontend -o images/frontend.tar

cd demo/grot-db
podman build -t 2025-instrumentation-demo/grot-db .
cd -
#rm -f images/grot-db.tar
#podman save 2025-instrumentation-demo/grot-db -o images/grot-db.tar

cd demo/mysql
podman build -t 2025-instrumentation-demo/database .
cd -
#rm -f images/database.tar
#podman save 2025-instrumentation-demo/database -o images/database.tar
