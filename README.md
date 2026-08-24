# dotfiles
Personal dotfiles

個人開發環境設定備份與同步。目前主要收錄 vim 設定，將視需求擴充其他設定檔。

## 目前內容

| 檔案 | 說明 |
|---|---|
| `.vimrc` | Vim 編輯器設定，涵蓋 Go / templ / Python (uv) / C / C++ 等語言的縮排規則、Makefile / Docker / Podman / Git commit 相關設定、WSL2 與 macOS 剪貼簿整合、自訂按鍵映射等 |

## 適用環境

- WSL2 (AlmaLinux) + Windows Terminal
- macOS (zsh)，剪貼簿整合已相容 `pbcopy`

## 使用方式

複製本 repo 並建立符號連結指向家目錄：

```bash
cd ~
git clone git@github.com:tilinli/dotfiles.git
ln -s ~/dotfiles/.vimrc ~/.vimrc
```

之後新增其他設定檔（如 \`.bashrc\`、\`.gitconfig\`）時，比照相同方式加入本 repo 並建立對應符號連結即可。

## 環境需求

- Vim 8.0+（需支援 `termguicolors`）
- WSL2 環境下需要 `clip.exe`（Windows 內建）與 `iconv`（多數 Linux 發行版內建）以支援剪貼簿整合
- macOS 環境下需要 `pbcopy`（系統內建）；若發現顏色顯示異常，可執行 `vim --version | grep termguicolors` 確認是否支援，或改用 `brew install vim` 安裝

## License

MIT，詳見 [LICENSE](./LICENSE)。
