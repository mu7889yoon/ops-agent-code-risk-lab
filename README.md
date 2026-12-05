# AWS Ops Agent Code Risk Lab

AWS Ops Agent の Code Change Risk Analysis を検証するための Terraform / Lambda サンプルです。

このブランチはコードレビュー専用です。意図的に危険な設定を含むため、AWSアカウントへ適用しないでください。

## ローカルでの準備

Lambda用ファイルは `./build.sh` で生成できます。Code Change Risk Analysis の静的レビューには、AWSリソースの作成や `terraform apply` は不要です。
