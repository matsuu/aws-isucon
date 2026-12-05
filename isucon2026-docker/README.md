# isucon2026-docker

## Overview

ISUCON2026の3リージョンのアプリケーション、DB、Routerを公式Docker Compose設定で単一EC2インスタンスへ構築するためのPacker Templateです。

## Build

公開AMIは未提供のため、以下でAMIを作成してください。

```sh
${EDITOR} variables.pkr.hcl
packer init .
packer build .
```

## Boot

作成したAMIからEC2を起動してください。アプリとベンチマーカーを同じインスタンスで動かすため、4vCPU・8GB以上のメモリーを推奨します。
ブラウザからアクセスする場合は、セキュリティグループでTCP `18090` を必要な接続元へ開放してください。初期化APIも公開されるため接続元を制限してください。

## Login

```sh
sudo -i -u isucon
```

## App

```
http://app.${EC2のパブリックIP}.nip.io:18090/
```

## Bench

```sh
sudo -i -u isucon
./bench -target http://127.0.0.1:18090
```

動作確認用:

```sh
./bench -target http://127.0.0.1:18090 -duration 25s -users 1
```

## Management

```sh
cd /home/isucon/isucon2026-docker
docker compose ps
docker compose logs --tail=100
docker compose down
docker compose up -d --wait
```

## 本来の設定と異なるところ

* 競技時の複数台構成を単一インスタンスへ集約しています
* 初期データは開発用の `small` です。競技時の `large` はDBだけで約18GBあります
* Routerの待受ポートはHTTP `18090` で、HTTPSは無効です

## Related

* [ISUCON2026 当日マニュアル](https://github.com/isucon/isucon2026/blob/main/docs/manual.md)
* [ISUCON2026 リポジトリ](https://github.com/isucon/isucon2026)
* [matsuu/cloud-init-isucon/isucon2026-docker](https://github.com/matsuu/cloud-init-isucon/tree/main/isucon2026-docker)
