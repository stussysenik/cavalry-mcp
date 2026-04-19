#!/bin/bash
cd /Users/s3nik/Desktop/cavalry-mcp/.git/lost-found/other

echo "=== Finding project.clj ==="
for f in *; do
  if head -c 20 "$f" 2>/dev/null | grep -q "defproject cavalry-mcp"; then
    echo "Found project.clj: $f"
    cp "$f" ../../../../project.clj
    break
  fi
done

echo "=== Finding deps.edn ==="
for f in *; do
  if head -c 10 "$f" 2>/dev/null | grep -q "source-paths"; then
    echo "Found deps.edn: $f"
    cp "$f" ../../../../deps.edn
    break
  fi
done

echo "=== Finding Gemfile ==="
for f in *; do
  if head -c 30 "$f" 2>/dev/null | grep -q "source.*rubygems"; then
    echo "Found Gemfile: $f"
    cp "$f" ../../../../Gemfile
    break
  fi
done

echo "=== Finding README.md ==="
for f in *; do
  if head -c 10 "$f" 2>/dev/null | grep -qi "cavalry"; then
    echo "Possible README: $f"
    head -1 "$f"
  fi
done | head -5

echo "=== Finding package.json ==="
for f in *; do
  if head -c 5 "$f" 2>/dev/null | grep -q '{"name"'; then
    echo "Found package.json: $f"
    cp "$f" ../../../../package.json
    break
  fi
done
