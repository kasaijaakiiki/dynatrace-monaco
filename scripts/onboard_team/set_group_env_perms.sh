#!/bin/bash

###
# Need to set:
# export BEARER_TOKEN=xxx
# export GROUP_UUID=xxxx
#
echo GROUP_UUID=${GROUP_UUID}
curl --silent --include --request POST \
  --url "https://api.dynatrace.com/iam/v1/accounts/57c29169-d398-404d-8ce8-a848952b3707/groups/${GROUP_UUID}/permissions" \
  --header "Authorization: Bearer ${BEARER_TOKEN}" \
  --header 'Content-Type: application/json' \
  --data '[
        {
            "permissionName": "tenant-viewer",
            "scope": "yhh02804",
            "scopeType": "tenant"
        },
        {
            "permissionName": "tenant-viewer",
            "scope": "trz08236",
            "scopeType": "tenant"
        },
        {
            "permissionName": "tenant-viewer",
            "scope": "sxz67431",
            "scopeType": "tenant"
        },
        {
            "permissionName": "tenant-viewer",
            "scope": "oud79081",
            "scopeType": "tenant"
        }
    ]' | egrep 'error|HTTP'

