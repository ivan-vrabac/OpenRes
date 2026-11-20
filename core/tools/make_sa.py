"""A throw-away Firebase service account file (a real RSA key, a fake project) for the push test."""
import json

from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric import rsa

k = rsa.generate_private_key(public_exponent=65537, key_size=2048)
pem = k.private_bytes(serialization.Encoding.PEM, serialization.PrivateFormat.PKCS8, serialization.NoEncryption()).decode()
json.dump({"type": "service_account", "client_email": "test@testproj.iam.gserviceaccount.com", "private_key": pem,
           "token_uri": "http://192.168.100.254:9100/token"}, open("P:/OpenRes/spike-stdb/results/creds/sa.json", "w"))
print("service account written")
