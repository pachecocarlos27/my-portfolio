#!/bin/bash

echo "🚀 Setting up all portfolio projects..."

repos=("bcda-client" "DataTrackPro" "vscode_plug")
mkdir -p projects
cd projects

for repo in "${repos[@]}"; do
    if [ ! -d "$repo" ]; then
        echo "📥 Cloning $repo..."
        git clone "https://github.com/pachecocarlos27/$repo.git"
    else
        echo "✅ $repo already exists"
    fi
done

echo "✅ All projects ready in the 'projects' directory!"
