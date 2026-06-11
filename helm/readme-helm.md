# Database

```
helm upgrade mariadb helmforge/mariadb -f mariadb-values.yaml -n my-invoice
```

# APP Tomasz

```sh
helm upgrade -n my-invoice tomasz-my-invoice ./helm/my-invoice-chart -f ./helm/tomasz-values.yaml --set image.tag=v
```
