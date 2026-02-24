#!/bin/bash

###
# Need to set:
# export BEARER_TOKEN=xxx
# export GROUP_NAME=!App-xxxx
# export GROUP_DESCR="Description Here"
#
echo GROUP_NAME=${GROUP_NAME}
echo GROUP_DESCR=${GROUP_DESCR}
curl --request POST \
  --url 'https://api.dynatrace.com/iam/v1/accounts/57c29169-d398-404d-8ce8-a848952b3707/groups' \
  --header "Authorization: Bearer ${BEARER_TOKEN}" \
  --header 'Content-Type: application/json' \
  --data "[
  {
    \"name\": \"${GROUP_NAME}\",
    \"description\": \"${GROUP_DESCR}\",
    \"federatedAttributeValues\": [
      \"${GROUP_NAME}\"
    ]
  }
]" 
#| perl -lne 'print $1 if /"uuid":"([^"]+)"/;'

