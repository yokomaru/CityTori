<img src="app/assets/images/top-logo.png" alt="CityTori" width="600">

## サービス概要

CityToriは、街で見つけたものを写真に撮り、しりとりをしながら街歩きを楽しむサービスです。

スマートフォンで写真とことばを記録し、散歩のあとにタイムラインや地図で振り返れます。散歩の記録はPCでも閲覧できます。

[CityToriを開く](https://citytori.com)

## 使い方

### 散歩を始める

Googleアカウントでログインして散歩を始めます。最初の文字はランダムに決まります。

<img width="500" alt="次に探す文字を表示した散歩中の画面" src="docs/screenshots/2026-11-05/walk-in-progress.png">

### 写真とことばを記録する

表示された文字から始まるものを探し、写真を撮って名前をひらがなで記録します。ことばの最後の文字をもとに、次に探す文字が決まります。

メモはあとから編集できます。位置情報を残すかは記録ごとに選べ、保存後も位置情報だけを削除できます。

<img width="500" alt="写真・ことば・メモを入力する記録フォーム" src="docs/screenshots/2026-11-05/step-form.png">

### 散歩を振り返る

散歩は好きなタイミングで終了できます。「ん」で終わることばを記録した場合も終了します。地図には、位置情報を残した記録が表示されます。

<img width="500" alt="散歩の記録を時系列で見るタイムライン" src="docs/screenshots/2026-11-05/walk-timeline.png">

<img width="500" alt="散歩中に記録した場所を示す地図" src="docs/screenshots/2026-11-05/walk-map.png">

詳しくは[遊び方](https://citytori.com/how-to-play)をご覧ください。

## 使用技術

| 分類 | 技術 |
| --- | --- |
| バックエンド | Ruby 4.0.10、Ruby on Rails 8.1.4.1 |
| フロントエンド | Hotwire（Turbo / Stimulus）、Tailwind CSS |
| データベース | PostgreSQL 18 |
| 認証 | Google OAuth 2.0（OmniAuth） |
| 画像処理・保存 | Compressor.js、libvips、Active Storage、Cloudflare R2 |
| 位置情報・地図 | Geolocation API、Leaflet、OpenStreetMap |
| バックグラウンドジョブ | Solid Queue |
| インフラ・デプロイ | さくらのVPS、Docker、Kamal、GitHub Actions |
| テスト | RSpec、Capybara、Selenium WebDriver |
| Linter | RuboCop、ESLint、Herb Linter |

## 環境構築

### 前提条件

Ruby（[.ruby-version](.ruby-version)参照）、Bundler、PostgreSQL 18、libvips、Node.js（[.nvmrc](.nvmrc)参照）・npmが必要です。

PostgreSQLを起動し、OSのユーザー名と同名のロールにDB作成権限を付けてください。

### 1. リポジトリの取得

```sh
git clone https://github.com/yokomaru/CityTori.git
cd CityTori
bundle install
npm ci
```

RSpecのみ実行する場合は[テスト](#テスト)へ進んでください。

### 2. Googleログインの設定

Google Cloudで「ウェブ アプリケーション」のOAuthクライアントを作成し、承認済みのリダイレクトURIに `http://localhost:3000/auth/google_oauth2/callback` を登録します。

初回のみ、既存のファイルを退避して開発用の認証情報を作成します。別環境の `RAILS_MASTER_KEY` は先に解除してください。

```sh
mv config/credentials/development.yml.enc config/credentials/development.yml.enc.bak
VISUAL=vi bin/rails credentials:edit --environment development
```

ターミナルにviが開いたら、`i` で入力モードに切り替え、以下の形式で認証情報を入力します。`Esc` を押し、`:wq` と入力してEnterで保存・終了します。

```yaml
google:
  client_id: "Google OAuthのクライアントID"
  client_secret: "Google OAuthのクライアントシークレット"
```

退避したファイル、開発用の認証情報と鍵はコミットしないでください。

### 3. 起動

```sh
bin/setup
```

起動後、http://localhost:3000 を開きます。次回からは `bin/dev` で起動できます。

## テスト

システムテストではChromeを使用します。初回はDBとCSSを準備します。

```sh
RAILS_ENV=test bin/rails db:prepare
RAILS_ENV=test bin/rails tailwindcss:build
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
