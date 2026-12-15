# Check that both args are given
if [ "$#" -lt 2 ]; then
    echo "Error: writefile and writestr needed"
    exit 1
fi

writefile="$1"
writestr="$2"

# Create the parent dir if it doesnt exist
if ! mkdir -p "$(dirname -- "$writefile")"; then
    echo "Error: couldnt create dir"
    exit 1
fi

# Create or overwrite the file
if ! printf '%s\n' "$writestr" > "$writefile"; then
    echo "Error: couldnt create or write to $writefile"
    exit 1
fi
