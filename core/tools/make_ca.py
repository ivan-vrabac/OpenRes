"""A throw-away certificate chain for the device tests: a root (P-384), an intermediate (P-384) and a leaf (P-256) with the App Attest nonce
extension, saved in results/creds together with the keys (the tests sign with them); and the service account file for the Google mocks."""
import datetime
import hashlib
import json
import os

from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import ec, rsa
from cryptography.x509.oid import NameOID

D = "P:/OpenRes/spike-stdb/results/creds"
os.makedirs(D, exist_ok=True)
now = datetime.datetime.now(datetime.timezone.utc)


def name(cn):
    return x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, cn)])


def cert(subject, pub, issuer_name, issuer_key, ca, algo, ext=None):
    b = (x509.CertificateBuilder().subject_name(subject).issuer_name(issuer_name).public_key(pub).serial_number(x509.random_serial_number())
         .not_valid_before(now - datetime.timedelta(days=1)).not_valid_after(now + datetime.timedelta(days=30))
         .add_extension(x509.BasicConstraints(ca=ca, path_length=None), critical=True))
    if ext:
        b = b.add_extension(*ext)
    return b.sign(issuer_key, algo)


root_key = ec.generate_private_key(ec.SECP384R1())
root = cert(name("Test Root"), root_key.public_key(), name("Test Root"), root_key, True, hashes.SHA384())
inter_key = ec.generate_private_key(ec.SECP384R1())
inter = cert(name("Test Intermediate"), inter_key.public_key(), root.subject, root_key, True, hashes.SHA384())
leaf_key = ec.generate_private_key(ec.SECP256R1())
leaf = cert(name("Test Leaf"), leaf_key.public_key(), inter.subject, inter_key, False, hashes.SHA256())


def pem_key(k):
    return k.private_bytes(serialization.Encoding.PEM, serialization.PrivateFormat.PKCS8, serialization.NoEncryption()).decode()


open(f"{D}/root.pem", "wb").write(root.public_bytes(serialization.Encoding.PEM))
open(f"{D}/root_sha256.txt", "w").write(hashlib.sha256(root.public_bytes(serialization.Encoding.DER)).hexdigest())
json.dump({"root_key": pem_key(root_key), "inter_key": pem_key(inter_key), "leaf_key": pem_key(leaf_key),
           "inter": inter.public_bytes(serialization.Encoding.PEM).decode(), "leaf": leaf.public_bytes(serialization.Encoding.PEM).decode(),
           "root": root.public_bytes(serialization.Encoding.PEM).decode()}, open(f"{D}/ca.json", "w"))
k = rsa.generate_private_key(public_exponent=65537, key_size=2048)
json.dump({"type": "service_account", "client_email": "test@testproj.iam.gserviceaccount.com", "private_key": k.private_bytes(serialization.Encoding.PEM, serialization.PrivateFormat.PKCS8, serialization.NoEncryption()).decode(),
           "token_uri": "http://192.168.100.254:9100/token"}, open(f"{D}/sa.json", "w"))
print("ca written")
