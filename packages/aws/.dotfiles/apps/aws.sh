#!/bin/env bash

function aws-eks-drain-node() {
    node_dns_name="$1"
    kubectl cordon "$node_dns_name"
    kubectl drain "$node_dns_name" --ignore-daemonsets --delete-emptydir-data
}

function aws-rds-stop() {
    aws rds stop-db-instance --db-instance-identifier $1
}

function aws-rds-start() {
    aws rds start-db-instance --db-instance-identifier $1
}

function aws-glue-drop-tables() {
    read "Are you sure you want to drop all tables in database $1? (y/n): " confirm
    if [ "$confirm" = "y" ]; then
        echo "Dropping tables from database: $1"
        aws glue batch-delete-table --database $1 --tables-to-delete $(aws glue get-tables --database $1)
    else
        echo "Operation cancelled."
    fi
}

function aws-glue-create-database() {
    aws glue create-database --database-input "{\"Name\":\"$1\"}"
}

function aws-lakeformation-grant-table-permissions-all() {
    aws lakeformation grant-permissions \
        --principal DataLakePrincipalIdentifier=$1 \
        --permissions "ALL" \
        --resource '{ "Table": {"DatabaseName":'$2', "TableWildcard": {}}}'
}

function aws-whoami() {
    aws sts get-caller-identity
}
