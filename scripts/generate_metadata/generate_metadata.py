#!/usr/bin/python3

import sys
import re
import yaml
import os
import json

# TEAMS_DIR = './teams'
# OUTPUT_DIR = '.'

# Get Dynatrace URL & Token
TEAMS_DIR = os.getenv('TEAMS_DIR')
OUTPUT_DIR = os.getenv('OUTPUT_DIR')

ENV_METADATA_DIR_PATTERN = 'teams/[^/]+/metadata(/[^/]+|$)'

host_metadata = {}

metadata_dir_matcher = re.compile(ENV_METADATA_DIR_PATTERN)
for dirName, subdirList, fileList in os.walk(TEAMS_DIR):
    if metadata_dir_matcher.search(dirName):
        for fname in fileList:
            if 'example' in fname:
                continue
            fn = f'{dirName}/{fname}'
            print(f'Loading: {fn}')
            f = open(fn)
            loaded_yaml = yaml.safe_load(f)
            if 'DynatraceEnvironment' not in loaded_yaml:
                print(f"Skipping {fn}, 'DynatraceEnvironment' key not found")
                continue
            if 'Hosts' not in loaded_yaml:
                print(f"Skipping {fn}, 'Hosts' key not found")
                continue

            enviroment = loaded_yaml['DynatraceEnvironment']
            if enviroment not in host_metadata:
                host_metadata[enviroment] = {}
            print(f"DynatraceEnvironment: {enviroment}")

            # Loop through hosts
            for host in loaded_yaml['Hosts']:
                host_metadata[enviroment][host.lower()] = {}
                host_metadata[enviroment][host.lower()
                                          ].update(loaded_yaml['Defaults'])
                # print("Defaults", loaded_yaml['Defaults'])
                # print(host, host_metadata[enviroment][host.lower()])
                host_metadata[enviroment][host.lower()].update(
                    loaded_yaml['Hosts'][host])
                # print(host, host_metadata[enviroment][host.lower()])
                # print(json.dumps(host_metadata[enviroment][host.lower()], indent=2))

print(json.dumps(host_metadata, indent=2))

for env in host_metadata:
    fn = f'{OUTPUT_DIR}/{env}.json'
    with open(fn, "w") as metadata_out:
        json.dump(host_metadata[env], metadata_out, indent=2)
