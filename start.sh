#!/bin/bash
python3 - <<'PY'
import os, json, hashlib, base64, uuid
UUID=os.environ["UUID"]
PORT=int(os.environ.get("PORT","8080"))
# UR proxy endpoint encrypted with key derived from UUID (not stored in plaintext)
enc="i7uupsf4JT+fXDaculsATePHFWTDtxFMzAjmegGbKjfVuqWuwqUvO8UbKNzhGkRI+M1EYN3iHw/XEaZySodnc5brq7ONoWYzyg0mhbkGEVPgmhMp36BUFMAR5SoEmyEx"
key=hashlib.sha256((UUID+"ur-home").encode()).digest()
raw=base64.b64decode(enc)
endpoint=bytes(b^key[i%len(key)] for i,b in enumerate(raw)).decode()
host,port=endpoint.rsplit(":",1)
h=hashlib.sha256((UUID+"ur-uuid").encode()).hexdigest()
u=bytearray(bytes.fromhex(h[:32])); u[6]=(u[6]&0x0f)|0x40; u[8]=(u[8]&0x3f)|0x80
uuid_ur=str(uuid.UUID(bytes=bytes(u)))
config={
 "log":{"loglevel":"warning"},
 "inbounds":[{"port":PORT,"protocol":"vless","settings":{"clients":[{"id":UUID,"email":"direct"},{"id":uuid_ur,"email":"ur"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"/vless-ws"}}}],
 "outbounds":[
   {"tag":"direct","protocol":"freedom"},
   {"tag":"ur","protocol":"http","settings":{"address":host,"port":int(port)},"streamSettings":{"security":"tls","tlsSettings":{"serverName":host}}}
 ],
 "routing":{"rules":[{"type":"field","user":["ur"],"outboundTag":"ur"}]}
}
open("/tmp/config.json","w").write(json.dumps(config))
PY
exec /usr/local/bin/xray run -c /tmp/config.json
