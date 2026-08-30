# Sakura — Railway TCP VLESS proxy

VLESS + TCP (zero WS, zero TLS) served on the internal port that a Railway
TCP proxy maps to.

* External: `sakura.proxy.rlwy.net:17505` (Railway TCP proxy)
* Internal: xray listens on `0.0.0.0:5432`

Client config (v2rayN / Hiddify / v2rayNG):

```
vless://8f2c1e6a-4b7d-4a9e-b3f1-c5d8e7a91234@sakura.proxy.rlwy.net:17505?security=none&type=tcp&headerType=none#sakura
```

Override UUID / port via env `UUID` / `PORT`.
