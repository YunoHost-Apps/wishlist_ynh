#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

myynh_declare_vars_from_manifest() {
    version=$(cat "$YNH_APP_BASEDIR/manifest.toml" | toml_to_json | jq '.version' -r | cut -d~ -f1)
    sha=$(cat "$YNH_APP_BASEDIR/manifest.toml" | toml_to_json | jq '.resources.sources.main.sha256' -r)
}
