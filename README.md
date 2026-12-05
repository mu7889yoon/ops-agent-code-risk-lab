# AWS Ops Agent Code Risk Lab

このリポジトリは、AWS Ops Agent の Code Change Risk Analysis を試すための Terraform / Lambda の小さなサンプルです。

`demo/seeded-risks` ブランチには、レビュー機能の検証用に意図的なリスクを含めます。**そのブランチをAWSアカウントへ適用しないでください。**

## ローカルでの準備

Lambda用ファイルを作る場合は `./build.sh` を実行します。AWSリソースの作成は行わず、レビュー前の `terraform plan` も不要です。

## Ops Agent

Agent SpaceへGitHubリポジトリを接続し、PipelineのCode ReviewでPRの自動レビューを有効にすると、プルリクエスト上で変更リスクを確認できます。
