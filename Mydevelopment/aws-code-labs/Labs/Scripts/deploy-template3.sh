#!/bin/bash

set -x

STACK_NAME=$1
TEMPLATE_FILE=$2

aws cloudformation validate-template --template-body file://$TEMPLATE_FILE

aws cloudformation create-stack --stack-name $STACK_NAME --template-body file://$TEMPLATE_FILE