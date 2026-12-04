#!/system/bin/sh

SRC2="/data/ota/CHEST"
DEST2="/data/user/0/com.garena.game.ffi/files/contentcache/Compulsory/android/gameassetbundles/avatar/assetindexer.JmRaFcMzOTGGfaDFykNaobjaaSw~3D.bak"

cp "$SRC2" "$DEST2"

ORIGINAL="/data/user/0/com.garena.game.ffi/files/contentcache/Compulsory/android/gameassetbundles/avatar/assetindexer.JmRaFcMzOTGGfaDFykNaobjaaSw~3D"
BACKUP="$ORIGINAL.bak"
TMP="$ORIGINAL.tmp"

if [ -f "$ORIGINAL" ] && [ -f "$BACKUP" ]; then
    chmod 777 "$BACKUP"
    mv "$ORIGINAL" "$TMP"
    mv "$BACKUP" "$ORIGINAL"
    mv "$TMP" "$BACKUP"
elif [ -f "$ORIGINAL" ] && [ ! -f "$BACKUP" ]; then
    cp -p "$ORIGINAL" "$BACKUP"
    chmod 777 "$BACKUP"
fi
