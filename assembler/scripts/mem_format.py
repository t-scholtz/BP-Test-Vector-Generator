#!/usr/bin/env python3
import sys

if len(sys.argv) != 2:
    print(f"Usage: {sys.argv[0]} filename", file=sys.stderr)
    sys.exit(1)

filename = sys.argv[1]

try:
    with open(filename, 'r') as f:
        lines = f.readlines()
    
    output = []
    for line in lines:
        line = line.rstrip('\r\n')
        if line.startswith('@'):
            output.append(line)
        else:
            # Split by whitespace and process each byte
            bytes_list = line.split()
            for byte in bytes_list:
                # Convert to uppercase and strip whitespace
                clean = byte.strip().upper()
                if clean:  # Only add non-empty strings
                    output.append(clean)
    
    # Write back to original file
    with open(filename, 'w') as f:
        f.write('\n'.join(output) + '\n')

except FileNotFoundError:
    print(f"Error: File '{filename}' not found", file=sys.stderr)
    sys.exit(1)
except Exception as e:
    print(f"Error: {e}", file=sys.stderr)
    sys.exit(1)