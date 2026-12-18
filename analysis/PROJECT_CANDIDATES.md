# 《富甲天下3》獨立玩法候選盤點

盤點日期：2026-12-16  
範圍：`F:\game (doesn't need loading)\M3k3.rar` 內指定的 25 個主要目錄。  
方法：使用既有 7-Zip 只列出 RAR 目錄與檔案屬性；沒有解壓、修改或覆蓋封存檔及遊戲素材。檔案數及大小來自封存目錄清單，目錄大小為未壓縮檔案總量。

## 摘要

- 封存檔約 141.8 MB；指定的 25 個目錄合計 **812 個檔案，未壓縮約 341.5 MB**。另有一個位於 `M3k3` 根目錄的 `M3k3.ico`，因此整個遊戲封存共 813 個檔案。
- 圖像資源以 `.pic` 為主，共 239 個（約 248.0 MB），多數附同名 `.ndx` 索引；`Casino` 的研究顯示 PIC 記錄位置可讀，但像素編碼未解。故本盤點不把其他 PIC 當成已可直接使用的圖片。
- 可辨識的素材配套包含：賽馬（`Race_graph`、`Race_data`、`Race_sound`）、單人戰鬥（`Single_graph`、`Single_data`、`Single_sound`）、棋盤/棋子風格互動（`Cgh`）及攻城動作（`Attackcity`）。這些是依目錄與檔名做的初步推測，玩法規則未由執行遊戲確認。
- 依目前證據，**沒有可確定為 S 級且能忠實重製的未完成項目**：候選小玩法的主要角色/棋子圖像或規則資料仍有 PIC、DAT 等未解析格式。先快速讀取小範圍規則文字或抽樣驗證圖片，成本比直接開發低。

## 目錄檔案數與格式

| 目錄 | 檔案數 | 大小 | 副檔名分布（檔數） |
|---|---:|---:|---|
| Attackcity | 19 | 1.8 MB | NDX 5、PIC 5、WBV 5、TGA 3、TXT 1 |
| Bgm | 24 | 26.8 MB | MP3 24 |
| Casino | 20 | 2.4 MB | WBV 6、TGA 5、NDX 4、PIC 4、TXT 1 |
| Cgh | 32 | 2.8 MB | NDX 12、PIC 12、WBV 5、PAK 1、TGA 1、TXT 1 |
| Data | 34 | 2.2 MB | DAT 33、TXT 1 |
| Event | 11 | 8.7 MB | MK3 5、NDX 3、PIC 3 |
| Interface | 90 | 43.6 MB | NDX 45、PIC 45 |
| Map | 67 | 52.5 MB | NDX 26、PIC 26、BIG 7、MAP 7、TXT 1 |
| Map Edit V5.0 | 22 | 0.9 MB | DAT 17、TXT 5 |
| Master | 46 | 25.3 MB | NDX 23、PIC 23 |
| Msg | 6 | <0.1 MB | MK3 6 |
| One | 34 | 2.7 MB | NDX 13、PIC 13、MK3 8 |
| Others | 10 | 22.8 MB | NDX 5、PIC 5 |
| Race_data | 3 | <0.1 MB | DAT 3 |
| Race_graph | 37 | 1.8 MB | NDX 16、PIC 16、TGA 5 |
| Race_sound | 18 | 1.0 MB | WBV 18 |
| Save | 10 | 1.1 MB | SAV 10 |
| Single_data | 3 | <0.1 MB | DAT 3 |
| Single_graph | 91 | 40.4 MB | NDX 44、PIC 44、TGA 3 |
| Single_sound | 21 | 1.1 MB | WBV 21 |
| Snd | 72 | 7.1 MB | WBV 72 |
| Stage | 27 | <0.1 MB | MK3 27 |
| story | 8 | 91.2 MB | PIC 7、NDX 1 |
| Talk | 10 | <0.1 MB | MK3 10 |
| War | 97 | 5.3 MB | NDX 36、PIC 36、WBV 17、TGA 5、TXT 3 |
| **25 個目錄合計** | **812** | **341.5 MB** | |

### 封存內全部檔案的副檔名總計

以下統計含 `M3k3.ico` 根目錄圖示；其他檔案皆在上列 25 個目錄內。

| 副檔名 | 檔案數 | 大小 |
|---|---:|---:|
| PIC | 239 | 247.972 MB |
| NDX | 233 | 0.028 MB |
| WBV | 144 | 10.920 MB |
| DAT | 56 | 3.173 MB |
| MK3 | 56 | 0.085 MB |
| MP3 | 24 | 26.773 MB |
| TGA | 22 | 7.589 MB |
| TXT | 13 | 0.097 MB |
| SAV | 10 | 1.120 MB |
| BIG | 7 | 43.255 MB |
| MAP | 7 | 0.513 MB |
| ICO | 1 | 0.002 MB |
| PAK | 1 | 0.001 MB |

## 格式與資料關聯

| 格式 | 盤點判讀 | 解析狀態/用途線索 |
|---|---|---|
| TGA | 圖像 | 22 個；其中多個資料夾有可辨識的背景或介面主圖名稱。Casino 預覽已確認可讀；本次未重新轉檔其他 TGA。 |
| PIC + NDX | PIC 為自訂圖像資源、NDX 為同名索引資源 | 多個子系統成對出現，例如 `Race_graph\Dhorse.pic/.ndx`、`Single_graph\A_forward.pic/.ndx`、`Cgh\Chess.pic/.ndx`。其他資料夾的像素內容本次未解析。Casino 既有研究確認其 NDX 位移指向 PIC 記錄，但不能解出像素。 |
| WBV | 遊戲音效資源 | 144 個，集中在 `Snd`、`Race_sound`、`Single_sound`、`War` 等目錄。Casino 樣本可轉 WAV，但本次沒有逐一轉檔或聽辨其他 WBV。 |
| MP3 | 音樂 | 24 個，全部在 `Bgm`，檔名多為編號，無法只由檔名對應到場景。 |
| DAT | 結構化遊戲資料 | 56 個，集中在 `Data`、`Map Edit V5.0`、`Race_data`、`Single_data`；內容本次不解碼，玩法參數/規則尚未確認。 |
| MK3 | 遊戲文字/腳本類資源（按副檔名和資料夾推測） | 56 個，位於 `Event`、`One`、`Stage`、`Msg`、`Talk`；沒有驗證其完整語法或事件流程。 |
| BIG、MAP | 地圖/大型地圖資源（依目錄及命名推測） | 7 組各自位於 `Map`；未解碼。可能需要主遊戲地圖及事件系統。 |
| SAV | 存檔 | 10 個；不是獨立玩法素材。 |
| PAK | 封裝資源 | 1 個（`Cgh\Button.pak`）；內容未檢視。 |
| TXT | 文字/對話/註記 | 13 個；含 `Cgh\Talk.txt`、`Attackcity\Data\War5talk.txt`、`Data\Score.txt` 及 War 對話。部分文字為舊式中文字元編碼，直接經主控台輸出會亂碼；本次不做額外轉碼研究。 |

### 具代表性的檔名

- **賽馬**：`Race_graph\Back.tga`、`Race.tga`、`Dhorse.pic/.ndx`、`Board.pic/.ndx`；`Race_data\Race.dat`、`Race_word.dat`；`Race_sound\Crowd0.wbv`、`Rungun.wbv`、`Click_start.wbv`、`Horse_enter.wbv`。
- **棋盤/棋子風格互動（推測）**：`Cgh\Main.tga`、`Chess.pic/.ndx`、`Chess2.pic/.ndx`、`Chessturn.pic/.ndx`、`Money.pic/.ndx`、`Prize.pic/.ndx`、`Talk.txt`、`Turn.wbv`、`Coin.wbv`。
- **單人戰鬥（推測）**：`Single_graph\A_forward.pic/.ndx`、`A_side_kill.pic/.ndx`、`D_forward.pic/.ndx`、`Back.tga`、`Single_graph\Att.pic/.ndx`；`Single_data\Single.dat`、`Att.dat`；`Single_sound\Hit0.wbv`、`Jump.wbv`、`Die.wbv`。
- **攻城動作（推測）**：`Attackcity\Element0.tga`、`Element1.tga`、`Climb.pic/.ndx`、`Shoot.pic/.ndx`、`Throw.pic/.ndx`；`Citadel_shoot.wbv`、`Citadel_hit1.wbv`、`Citadel_fall.wbv`、`Data\War5talk.txt`。
- **劇情/介面**：`story\story.pic`、`title.pic`、`over.pic`；`Interface\Bank.pic/.ndx`、`Goodsstore.pic/.ndx`、`Hotel.pic/.ndx`、`Singleselect.pic/.ndx`、`Fieldselect.pic/.ndx`。

## 獨立製作候選與成本排序

評級同時考量素材是否可直接使用，以及玩法/資料是否能不依賴主遊戲。Token 成本是相對估算：低＝少量頁面/狀態與既有素材；中＝需抽樣素材並設計一套局內流程；高＝需要大量資源解碼、戰鬥/地圖/事件等邏輯。

| 級別 | 候選項目 | 素材完整度 | 獨立性與依賴 | 難度 / Token 成本 | 依據與不確定性 |
|---|---|---|---|---|---|
| **S** | 暫無可確認項目 | — | — | — | 現有證據下，容易獨立製作的候選仍仰賴尚未解析的 PIC 或 DAT。為避免把檔名推測當作已知規則，暫不硬列 S 級。若接受以替代圖形做簡化賽馬，才可能降低成本，但不符合目前「優先用原素材」的取向。 |
| **A** | 賽馬投注/賽事小遊戲 | **中高**：背景 TGA、16 組 PIC/NDX、18 個專用 WBV，另有 3 個 DAT | 看來可包成獨立選馬、觀賽、結算迴圈；遊戲規則與賠率仍未知 | 中 / 中 | 資料、圖形、音效分開成套，是最明確的子系統。PIC 未解，DAT 未讀，尚不能確認投注流程或勝負規則。 |
| **A** | Cgh 棋盤/棋子互動（名稱推測） | **中**：主畫面 TGA、12 組 PIC/NDX、5 個 WBV、Talk.txt、另有 Button.pak | 素材集中單一目錄，可能是一個獨立互動場景；規則需先看對話/執行流程 | 中 / 中 | `Chess`、`Chessturn`、`Money`、`Prize` 等名稱指向棋盤、回合、金錢與獎勵元素，但確切玩法未確認；美術主要仍是未解 PIC。 |
| **B** | 單人戰鬥/對戰片段（推測） | **高但未可用**：44 組 PIC/NDX、3 個 TGA、3 個 DAT、21 個 WBV | 角色攻防、動畫狀態、傷害與戰鬥參數可能依賴主遊戲 | 高 / 高 | `A_forward`、`A_side_kill`、`D_forward`、`Hit`、`Jump` 等命名顯示動作資源豐富；完整復原需先解出動畫素材與 DAT 語義。 |
| **B** | 攻城動作場景 | **中低**：3 個 TGA、5 組 PIC/NDX、5 個 WBV、1 個對話 TXT | 看似需配合 War 地圖、敵我狀態或戰役結果，不確定是否可獨立封裝 | 高 / 高 | `Climb`、`Shoot`、`Throw` 及城牆音效提供動作線索，但尚無清楚的關卡、輸入或勝負資料。 |
| **B** | 隨機事件/劇情事件 | **中**：3 組 PIC/NDX、5 個 MK3；其他可能需 Map、Stage、Talk | 高度可能依賴地圖回合、玩家狀態及事件觸發條件 | 高 / 高 | `Nevent`、`Pevent`、`Revent` 等組合顯示事件類資源；不能僅靠這些檔案構成完整獨立遊戲。 |

## 最推薦的前三個

1. **賽馬投注/賽事小遊戲（A）**：有獨立的 Race data、graph、sound 三套資源，數量足以支援完整單局；玩法也較容易切成選擇、賽事、結算三段。第一步只需確認 DAT 與 horse 圖集能否還原，再決定投注規則如何忠實呈現。
2. **Cgh 棋盤互動（A）**：一個目錄就包含主畫面、棋子/回合/金錢/獎品/按鈕命名資源、音效及對話文字，預期跨系統依賴較少。先確認 Talk.txt 的 Big5/其他編碼與內容、再抽樣解一兩張棋子圖，即可低成本判斷是否值得製作。
3. **單人戰鬥展示（B）**：素材配套數量大、動作名清楚，若做單場固定對戰可切出來；但戰鬥狀態、角色動畫與 DAT 尚未理解，因此成本高於前兩者。若重視低成本，建議暫緩，直到賽馬或 Cgh 的可行性先驗證。

## 建議下一步

- 先由使用者從賽馬與 Cgh 擇一；本文件不開始製作新遊戲。
- 開發前做一個短驗證：只列出該子系統的 DAT 結構、用既有方式試轉少數 TGA/PIC 預覽，並讀取一份相關 TXT；若核心 PIC 仍不能轉圖，先決定是否接受替代圖形，以免在未知格式上消耗大量 Token。
- 不建議先碰 `Map`、`War`、`Stage`、`Event`、`story` 的完整體驗：這些體積大或互相依賴，成本高於獨立子遊戲。

## 限制

- 只列目錄並讀取少量 TXT 樣本，沒有抽出封存內容；沒有解析 PIC、DAT、MK3、MAP、BIG、SAV 或 PAK。
- 檔名、目錄分拆及配套關係只能支持初步判斷，不能證明實際遊戲規則或各檔案的執行時用途。
- `Casino` 的內容沿用既有 `analysis/REPORT.md`、`analysis/PIC_RESEARCH.md` 結論，本次未重做該目錄的資源考古。
