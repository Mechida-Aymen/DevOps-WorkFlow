cd ./infra/terraform

# Export outputs as JSON
terraform output -json > tf_output.json

# Create dynamic hosts.ini
rm -f ../configuration_ansible/hosts.ini
for group in cp db backend frontend dev prod; do
  echo "[$group]" >> ../configuration_ansible/hosts.ini
  jq -r --arg g "$group" '.[$g].value[]' tf_output.json >> ../configuration_ansible/hosts.ini
  echo "" >> ../configuration_ansible/hosts.ini
done
