#!/bin/bash

set -x

STACK_NAME=$1
TEMPLATE_FILE=$2

echo "validating cloudformation template"
aws cloudformation validate-template --template-body file://$TEMPLATE_FILE  

aws cloudformation deploy \
    --template-file "$TEMPLATE_FILE" \
    --stack-name "$STACK_NAME" \
    --capabilities CAPABILITY_NAMED_IAM \
    --parameter-overrides \
        vpcCidr="$3" \
        vpcName="$4"