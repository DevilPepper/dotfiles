#!/usr/bin/env bash

known_hosts="$1"

if ! \
  diff -U0 --color=always \
    $known_hosts \
    <(ssh-keyscan -T 5 bitbucket.org github.com gitlab.com | grep -Ev '^#' | sort) \
  ; then
  >&2 echo "https://bitbucket.org/site/ssh"
  >&2 echo "https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints"
  >&2 echo "https://docs.gitlab.com/ee/user/gitlab_com/#ssh-known_hosts-entries"
  exit 1
fi
