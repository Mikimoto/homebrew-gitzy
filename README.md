# Gitzy

macOS 的 Git 用戶端：commit graph、逐段或逐行 stage、內建衝突編輯器。

## 安裝

```sh
brew tap mikimoto/gitzy
brew trust mikimoto/gitzy
brew install --cask gitzy
```

更新用 `brew upgrade --cask gitzy`。

## 命令列

裝好之後就有 `gitzy` 指令，用 Gitzy 開啟某個資料夾所在的 repository：

```sh
gitzy            # 目前這個資料夾
gitzy ~/code/app # 指定的資料夾
```

下載檔在 [Releases](https://github.com/Mikimoto/homebrew-gitzy/releases)。
