EXT_DIR="$HOME/.antigravity/extensions"

if [ -d "$EXT_DIR" ]; then
    echo "Starting plugin directory traversal: $EXT_DIR"
    
    find "$EXT_DIR" -maxdepth 2 -name "package.json" | while read -r p_json; do
        plugin_name=$(basename "$(dirname "$p_json")")
        
        if jq -e '.engines.vscode' "$p_json" > /dev/null 2>&1; then
            current_version=$(jq -r '.engines.vscode' "$p_json")
            
            if [[ "$current_version" == ">="* ]]; then
                continue
            fi
            
            echo "Processing: $plugin_name (Current constraint: $current_version)"
            
            clean_version=$(echo "$current_version" | tr -d '^~')
            
            if [[ ! "$clean_version" =~ ^[0-9] ]]; then
                clean_version="1.0.0"
            fi
            
            new_version=">=$clean_version"
            
            tmp=$(mktemp)
            jq --arg nv "$new_version" '.engines.vscode = $nv' "$p_json" > "$tmp" && mv "$tmp" "$p_json"
            echo "   Successfully modified to range -> \"$new_version\""
        fi
    done
    
    [ -f "$EXT_DIR/extensions.json" ] && rm "$EXT_DIR/extensions.json" && echo "Extension cache cleared"
    echo "All plugins updated successfully"
else
    echo "Plugin directory not found: $EXT_DIR"
fi
