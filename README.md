# docker-volume-tools

Docker ボリューム間、またはホストのディレクトリから Docker ボリュームへデータをコピーするためのスクリプト集です。

## 仕組み

各スクリプトは `alpine` イメージから一時コンテナを起動します。
コピー元を読み取り専用で `/SRC` に、コピー先を `/DST` にマウントし、コンテナ内でデータをコピーします。

## 実行環境

- Bash と、`alpine` イメージを利用できる起動済みの Docker デーモンが必要です。
- スクリプトの実行には管理者権限が必要です。
- ホストからコピーする場合は `realpath` も必要です。

## 使い方

> **警告** 両スクリプトとも、コピー前にコピー先ボリュームの直下で名前が `.` で始まらないファイルとディレクトリを**中身ごと削除します**。
> 直下の隠しファイルや隠しディレクトリは残ることがあります。
> コピー元とコピー先には異なる場所を指定し、事前にコピー先をバックアップしてください。

実行後は、`Done.` と表示されても Docker の出力にエラーがないか確認してください。

### v2v-copy でボリューム間のデータをコピーする

`<source_volume>` にコピー元、`<destination_volume>` にコピー先のボリューム名を指定します。

```sh
bash v2v-copy.sh <source_volume> <destination_volume>
```

### h2v-copy でホストからボリュームへデータをコピーする

`<host_dir>` にホスト上のディレクトリのパス、`<destination_volume>` にコピー先のボリューム名を指定します。

```sh
bash h2v-copy.sh <host_dir> <destination_volume>
```

## 開発時の検証

Git、Python 3.9 以上、Bash、標準の Unix ツールを用意し、リポジトリのルートで `sh .paseo/check.sh` を実行してください。
CI では `sh scripts/test.sh` を実行します。どちらも実際のボリュームに触れずに、構文、不正な入力への対応、Docker に渡す引数を検証します。

依存関係の更新については [Renovate の設定](.template/docs/RENOVATE.md) を参照してください。
