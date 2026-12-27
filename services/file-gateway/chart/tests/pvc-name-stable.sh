#!/usr/bin/env bash
# Regression test for #489: the file-gateway claim name must not change between
# two renders of the same release. When it did, every `helm upgrade` (which is
# what `ark install` runs) pointed the pods at a new, empty claim and the
# previous volume, with the stored files, was dropped.
set -euo pipefail
cd "$(dirname "$0")/.."

claim_name() {
  helm template file-gateway . --namespace ark-system --show-only templates/pvc.yaml "$@" \
    | awk '/^  name: /{print $2; exit}'
}

first=$(claim_name)
# A different second, and a values change, stand in for the next upgrade.
sleep 1
second=$(claim_name --set fileApi.image.tag=next-revision)

if [ "$first" != "$second" ]; then
  echo "FAIL: claim name changed between renders: $first -> $second" >&2
  exit 1
fi
if [ "$first" != "file-gateway-storage" ]; then
  echo "FAIL: expected the stable default claim name file-gateway-storage, got $first" >&2
  exit 1
fi

if ! helm template file-gateway . --namespace ark-system --show-only templates/pvc.yaml \
  | grep -q 'helm.sh/resource-policy: keep'; then
  echo "FAIL: claim is missing the helm.sh/resource-policy: keep annotation" >&2
  exit 1
fi

explicit=$(claim_name --set storage.pvcName=my-claim)
if [ "$explicit" != "my-claim" ]; then
  echo "FAIL: storage.pvcName override ignored, got $explicit" >&2
  exit 1
fi

if helm template file-gateway . --namespace ark-system --set versitygw.backend=s3 \
  --show-only templates/pvc.yaml 2>/dev/null | grep -q 'kind: PersistentVolumeClaim'; then
  echo "FAIL: s3 backend must not render a claim" >&2
  exit 1
fi

echo "ok: claim name is stable at $first"
