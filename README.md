<img src="app/assets/images/top-logo.png" alt="CityTori" width="600">

CityToriは、街で見つけたものを写真に撮り、しりとりをしながら散歩を楽しむサービスです。

「り」から始まるものは何だろう？　そう思って辺りを見回すと、いつも通る道でも、普段は見過ごしていたものが目に入ります。いつもの散歩やちょっとした移動のときにも、そんな街歩きの楽しさを味わってもらいたいと思い、CityToriを作りました。

## サービスURL

https://citytori.com

## スクリーンショット
### トップページ
<img width="500" alt="トップページ" src="docs/screenshots/2026-11-05/logout-top-page.jpg" />

### 散歩中の表示
<img width="500" alt="散歩中の表示" src="docs/screenshots/2026-11-05/walk-in-progress.png" />

### 登録フォーム
<img width="500" alt="登録フォーム" src="docs/screenshots/2026-11-05/step-form.png" />

### 散歩完了
<img width="500" alt="散歩完了" src="docs/screenshots/2026-11-05/walk-completed.png" />

### 散歩の記録一覧表示（タイムライン形式）
<img width="500" alt="散歩の記録一覧表示（タイムライン形式）" src="docs/screenshots/2026-11-05/walk-timeline.png" />

### 散歩の記録一覧表示（地図）
<img width="500" alt="散歩の記録一覧表示（地図）" src="docs/screenshots/2026-11-05/walk-map.png" />

### 散歩の記録詳細表示
<img width="500" alt="散歩の記録詳細表示" src="docs/screenshots/2026-11-05/step-detail.png" />

## 使い方

1. Googleアカウントでログインし、しりとり散歩を始めます。
2. 最初の文字がランダムに決まります。その文字から始まるものを街で探します。
3. 見つけたものを撮影し、名前や看板に書かれたことばをひらがなで入力します。メモや位置情報も一緒に残せます。
4. 記録したことばの最後の文字から、次のものを探します。「はな」を記録したら、次は「な」です。
5. 散歩は好きなタイミングで終えられます。「ん」で終わることばを記録すると、その場で終了します。
6. 散歩のあとは、写真とことばをタイムラインで振り返れます。位置情報を残した記録は地図でも見られます。

写真を撮りながら遊ぶため、スマートフォンでの利用をおすすめします。散歩の記録はPCでも見られます。

詳しくは[遊び方](https://citytori.com/how-to-play)をご覧ください。

## 主な機能

| 機能 | 内容 |
| --- | --- |
| しりとり散歩 | ランダムな文字から開始し、記録したことばに応じて次の文字を表示 |
| 写真・ことばの記録 | 街で見つけたものを撮影し、ひらがなで名前を記録 |
| メモ | 気づいたことを記録し、あとから追加・編集 |
| 散歩の振り返り | 過去の散歩の写真・ことば・メモを閲覧 |
| 地図 | 位置情報を記録した場所を地図で表示 |

## 使用技術

| 分類 | 技術 |
| --- | --- |
| バックエンド | Ruby 4.0.10、Ruby on Rails 8.1.4 |
| フロントエンド | Hotwire（Turbo / Stimulus）、Tailwind CSS 4.3.1 |
| データベース | PostgreSQL 18 |
| 認証 | Google OAuth 2.0（OmniAuth） |
| 画像管理・保存 | Active Storage、libvips、Cloudflare R2 |
| 地図 | Leaflet |
| インフラ・デプロイ | さくらのVPS、Kamal |
| CI/CD | GitHub Actions |
| テスト | RSpec、Capybara、Selenium |
| Lint・フォーマット | RuboCop、ESLint、Prettier、Herb Linter |

## 環境構築

### 前提条件

Ruby（[.ruby-version](.ruby-version)参照）、Bundler、PostgreSQL 18、libvips、Node.js・npmが必要です。

PostgreSQLは、既定ではOSのユーザー名で接続します。PostgreSQLを起動し、同名のロールで開発用・テスト用のデータベースを作成できるようにしてください。

### 1. リポジトリの取得

```sh
git clone https://github.com/yokomaru/citytori.git
cd citytori
bundle install
npm ci
```

RSpecのみ実行する場合は、Google OAuthの設定と開発サーバーの起動を省略して「[テスト](#テスト)」に進めます。

### 2. 開発用credentialsの準備

Googleログインの認証情報はRails credentialsで管理しています。
開発環境では写真をローカルに保存します。Cloudflare R2とSentryの認証情報の設定は不要です。

`bin/setup`を実行する前に、以下の開発環境用ファイルを準備してください。

- `config/credentials/development.yml.enc`：暗号化された認証情報
- `config/credentials/development.key`：復号するための鍵

リポジトリには `development.yml.enc` が含まれていますが、復号用の鍵は含まれていません。

Google CloudでOAuthクライアントを「ウェブ アプリケーション」として作成し、自分のクライアントIDとクライアントシークレットを取得してください。

初回clone後は、既存の暗号化ファイルを退避し、自分用の開発credentialsを作成します。`development.key`がない場合は、鍵も自動生成されます。

```sh
mv config/credentials/development.yml.enc config/credentials/development.yml.enc.bak
EDITOR="vi" bin/rails credentials:edit --environment development
```

開いたエディタに以下の認証情報を設定して保存してください。

```yaml
google:
  client_id: "Google OAuthのクライアントID"
  client_secret: "Google OAuthのクライアントシークレット"
```

また、Google Cloudの「承認済みのリダイレクトURI」に以下を登録してください。

```text
http://localhost:3000/auth/google_oauth2/callback
```

※ この準備は初回のみ必要です。別の環境用の`RAILS_MASTER_KEY`を設定している場合は、作成前に`unset RAILS_MASTER_KEY`で解除してください。

※ 退避した`.bak`ファイル、`development.key`、認証情報の平文、自分用に生成した`development.yml.enc`はGitにコミットしないでください。

### 3. セットアップ・起動

```sh
bin/setup
```

DBの準備後、RailsサーバーとTailwind CSSの監視ビルドが起動します。

起動後、http://localhost:3000 にアクセスします。

次回以降は以下で起動できます。

```sh
bin/dev
```

## テスト

初回はDBとCSSを準備します。

```sh
RAILS_ENV=test bin/rails db:prepare
RAILS_ENV=test bin/rails tailwindcss:build
```

テストを実行します。

```sh
bundle exec rspec
```

※ `DATABASE_URL`を指定する場合はテスト専用DBを使用し、開発用の`RAILS_MASTER_KEY`は解除してください。

## Lint

```sh
bin/lint
```

## Formatter

```sh
bin/format
```
