load "simplejson.ring"

? "=== YAML Conversion ==="
? ""

# Convert JSON to YAML
? "--- json_to_yaml() ---"
json = '{"name": "Alice", "age": 30, "active": true, "items": ["apple", "banana"]}'
? "Input JSON:"
? json
? ""

yaml = json_to_yaml(json)
? "Output YAML:"
? yaml
? ""

# Convert YAML back to JSON
? "--- yaml_to_json() ---"
yamlInput = "name: Bob
age: 25
active: false
skills:
  - Ring
  - C++"

? "Input YAML:"
? yamlInput
? ""

jsonOutput = yaml_to_json(yamlInput)
? "Output JSON:"
? json_prettify(jsonOutput)
? ""

# Round-trip
? "--- Round-trip ---"
restored = yaml_to_json(json_to_yaml(json))
? "Restored JSON:"
? json_prettify(restored)
? ""

? "Done!"
