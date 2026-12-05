# isucon2026-standalone

## Overview

ISUCON2026の3リージョンのアプリケーション、PostgreSQL、Router、HAProxyを単一EC2インスタンスへ構築するためのPacker Templateです。Dockerは使用しません。

## Build

公開AMIは未提供のため、以下でAMIを作成してください。全言語環境をソースからビルドするため時間がかかります。

```sh
${EDITOR} variables.pkr.hcl
packer init .
packer build .
```

## Boot

作成したAMIからEC2を起動してください。アプリとベンチマーカーを同じインスタンスで動かすため、4vCPU・8GB以上のメモリーを推奨します。
ブラウザからアクセスする場合は、セキュリティグループでTCP `18090` を必要な接続元へ開放してください。

## Login

ubuntuユーザでsshログイン後、isuconユーザへ切り替えてください。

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

動作確認用に負荷を下げる場合:

```sh
./bench -target http://127.0.0.1:18090 -duration 25s -users 1
```

結果JSONは標準出力、進行ログは標準エラーに出力されます。`./bench -target http://127.0.0.1:18090 > result.json` で結果を保存できます。

## 本来の設定と異なるところ

* 競技時のapp3台、DB1台、Router1台を単一インスタンスへ集約しています
* 初期データは開発用の `small` です。競技時の `large` はDBだけで約18GBあります
* 地域間の通信遅延や帯域制限は競技環境どおりには再現されません
* Routerの待受ポートはHTTP `18090` で、HTTPSは無効です。ポートを外部へ公開する場合は、ベンチマーカーが使用する初期化APIも含まれるため接続元を制限してください。

## Manual

* [ISUCON2026 当日マニュアル](https://github.com/isucon/isucon2026/blob/main/docs/manual.md)
* [ISUCON2026 リポジトリ](https://github.com/isucon/isucon2026)

## Related

* [ISUCON](https://isucon.net/)
* [matsuu/cloud-init-isucon/isucon2026-standalone](https://github.com/matsuu/cloud-init-isucon/tree/main/isucon2026-standalone)
