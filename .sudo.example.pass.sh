#!/usr/bin/env bash
VAULT="Some Vault"
ITEM="Some Item"
ATTRIBUTE="password"
op read --no-color "op://${VAULT}/${ITEM}/${ATTRIBUTE}"
