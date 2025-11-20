# Run the Database

```
cd mysql
podman build -t 2025-instrumentation-demo/database .
podman run -ti -p 3306:3306 --rm 2025-instrumentation-demo/database
```

# Demo

Add a Grot

```
curl http://localhost:8080/grots \
    -d name="Chilly Chiller"
```

Get all Grots

```
curl http://localhost:8080/grots
```