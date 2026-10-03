---
name: drive-marca-upload-xattr-mente
description: "Google Drive desktop: xattr drivefs.item-id some em arquivo trocado (rsync) e nao volta, mesmo subido; a fila real e id 'local-%' no metadata_sqlite_db"
metadata:
  node_type: memory
  type: reference
  modified: 2026-10-02T23:35:04.038Z
---

Medido em 02/10/2026 neste Mac (Google Drive for desktop, modo streaming):

- Arquivo NOVO na pasta do Drive ganha o xattr `com.google.drivefs.item-id#S` em ~20 s.
- Arquivo TROCADO (rsync grava temporario e renomeia por cima) ou editado no lugar **perde** o
  xattr e ele **nao volta** (90 s+ de espera; 14 arquivos sem marca por 30+ min) — mesmo ja
  estando no Google com tamanho e data certos.
- Portanto contar arquivo sem xattr da falso "nao subiu".

**Fonte da verdade:** o banco da conta,
`~/Library/Application Support/Google/DriveFS/<id-da-conta>/metadata_sqlite_db`, tabela `items`.
Item ainda nao enviado tem `id` = `local-N`:

```bash
sqlite3 "file:$DB?mode=ro" "select count(*) from items where id like 'local-%'"
```

Testado: 0 → criei 40 MB → 1 → zerou em ~15 s. Achar a conta certa: o banco que tem a pasta-alvo
(`select count(*) from items where local_title='<pasta>' and is_folder=1`). Neste Mac,
`115034369985060113744` = gsilva.contato0607 (pessoal), `111017862522813219583` = deputadoeltonia.

Usado no passo 5 do `sincronizar-saida.sh` — ver [[kit-portatil-fim-do-gabinete]].
