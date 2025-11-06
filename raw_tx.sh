TXID="e400c8df78bc94b1af67691eea98964198304937be2bd3b3054f719df3204168"

# Obtenha a transação em formato JSON
TX_INFO=$(elements-cli getrawtransaction $TXID true)

# Use 'jq' para encontrar o vout e o scriptPubKey do seu endereço
# (Pode ser 0, 1, etc. - ajuste o '.vout[0]' se necessário)
VOUT_INFO=$(echo $TX_INFO | jq '.vout[] | select(.scriptPubKey.address == "tex1pjl24xxgz58zwswqhsrj3m3f2867t3k4ews2k3wl0hf3sx8zg94qq830xyq")')

VOUT=$(echo $VOUT_INFO | jq '.n')
SCRIPT_PUBKEY=$(echo $VOUT_INFO | jq -r '.scriptPubKey.hex')

echo "Vout encontrado: $VOUT"
echo "ScriptPubKey: $SCRIPT_PUBKEY"