# 《富甲天下3》賽馬系統：第一階段素材盤點

日期：2026-12-16（台北時間）  
範圍：只盤點封存檔內 `M3k3/Race_data`、`M3k3/Race_graph`、`M3k3/Race_sound`。共 58 個檔案，未修改原始 RAR。研究用副本與衍生預覽均放在 `analysis/race_preview/`。

## 摘要

- 素材包含 5 張可直接解碼的 TGA、16 組同名 NDX/PIC 檔案對、18 個 WBV 音效及 3 個 DAT 資料檔。
- TGA 全數轉成 PNG。賽馬畫面底圖、賽道橫幅、游標、四格馬匹圖示列、購買按鈕都可在總覽辨認。
- WBV 的 20-byte 標頭欄位可依專案已確認的 PCM 封裝格式讀取；三個音效已轉 WAV 作短預覽。這些預覽只確認可播放性與技術規格，沒有逐一判定聲音在遊戲中的實際觸發時機。
- PIC 是自訂資源容器；本階段只確認其同名 NDX 配套及檔案大小，不解碼圖像內容。DAT 未見可確認的文字/標準表格格式。
- **初步判斷：值得進入第二階段的低成本考證。** 素材已足以呈現賽馬賭場的大致畫面，且有完整命名音效組；但核心玩法、下注與結算規則仍需從手冊/可讀文字確認。

## 總覽

![賽馬 TGA 素材總覽](race_preview/contact-sheet.png)

單張 PNG： [Back.png](race_preview/png/Back.png)、[Race.png](race_preview/png/Race.png)、[Cursor.png](race_preview/png/Cursor.png)、[Lhs.png](race_preview/png/Lhs.png)、[Lotter.png](race_preview/png/Lotter.png)。

## 檔案完整清單

大小以封存檔內未壓縮檔案大小為準。

| 路徑 | 副檔名 | 大小（bytes） |
|---|---:|---:|
| `Race_data/Race.dat` | dat | 64 |
| `Race_data/Race_word.dat` | dat | 399 |
| `Race_data/T.dat` | dat | 24,704 |
| `Race_graph/000.ndx` | ndx | 16 |
| `Race_graph/000.pic` | pic | 97,054 |
| `Race_graph/Back.tga` | tga | 728,588 |
| `Race_graph/Bhs.ndx` | ndx | 128 |
| `Race_graph/Bhs.pic` | pic | 128,382 |
| `Race_graph/Board.ndx` | ndx | 4 |
| `Race_graph/Board.pic` | pic | 49,098 |
| `Race_graph/Button.ndx` | ndx | 8 |
| `Race_graph/Button.pic` | pic | 32,428 |
| `Race_graph/Cm.ndx` | ndx | 12 |
| `Race_graph/Cm.pic` | pic | 5,412 |
| `Race_graph/Cursor.tga` | tga | 2,161 |
| `Race_graph/Dhorse.ndx` | ndx | 68 |
| `Race_graph/Dhorse.pic` | pic | 183,804 |
| `Race_graph/Dirt3.ndx` | ndx | 36 |
| `Race_graph/Dirt3.pic` | pic | 27,285 |
| `Race_graph/Dirt4.ndx` | ndx | 36 |
| `Race_graph/Dirt4.pic` | pic | 27,285 |
| `Race_graph/Edge.ndx` | ndx | 4 |
| `Race_graph/Edge.pic` | pic | 31,137 |
| `Race_graph/Hs_icon.ndx` | ndx | 16 |
| `Race_graph/Hs_icon.pic` | pic | 1,941 |
| `Race_graph/Lhs.tga` | tga | 10,426 |
| `Race_graph/Light.ndx` | ndx | 36 |
| `Race_graph/Light.pic` | pic | 29,211 |
| `Race_graph/Light2.ndx` | ndx | 36 |
| `Race_graph/Light2.pic` | pic | 10,143 |
| `Race_graph/Lotter.tga` | tga | 17,353 |
| `Race_graph/Race.tga` | tga | 333,864 |
| `Race_graph/Rr.ndx` | ndx | 32 |
| `Race_graph/Rr.pic` | pic | 16,221 |
| `Race_graph/Shadow.ndx` | ndx | 128 |
| `Race_graph/Shadow.pic` | pic | 26,721 |
| `Race_graph/Talk_l.ndx` | ndx | 4 |
| `Race_graph/Talk_l.pic` | pic | 77,229 |
| `Race_graph/Talk_r.ndx` | ndx | 4 |
| `Race_graph/Talk_r.pic` | pic | 76,209 |
| `Race_sound/Black.wbv` | wbv | 32,662 |
| `Race_sound/Boss_laugh.wbv` | wbv | 131,092 |
| `Race_sound/Cancel.wbv` | wbv | 11,862 |
| `Race_sound/Click_leave_horse.wbv` | wbv | 8,180 |
| `Race_sound/Click_normal.wbv` | wbv | 15,062 |
| `Race_sound/Click_start.wbv` | wbv | 17,942 |
| `Race_sound/Countmoney.wbv` | wbv | 1,347 |
| `Race_sound/Crowd0.wbv` | wbv | 233,622 |
| `Race_sound/Crowd1.wbv` | wbv | 144,324 |
| `Race_sound/Crowd2.wbv` | wbv | 191,766 |
| `Race_sound/Foot0.wbv` | wbv | 27,158 |
| `Race_sound/Foot1.wbv` | wbv | 10,038 |
| `Race_sound/Hint_msg.wbv` | wbv | 2,541 |
| `Race_sound/Horse_enter.wbv` | wbv | 50,880 |
| `Race_sound/Red.wbv` | wbv | 88,086 |
| `Race_sound/Rungun.wbv` | wbv | 15,873 |
| `Race_sound/White.wbv` | wbv | 9,162 |
| `Race_sound/Yellow.wbv` | wbv | 34,511 |

## 圖片與可辨識內容

TGA 由現有 ImageMagick 解碼；PNG 預覽存於 `analysis/race_preview/png/`，總覽為 `analysis/race_preview/contact-sheet.png`。

| 原檔 | PNG 尺寸 | 可直接辨認的內容 | 判斷界線 |
|---|---:|---|---|
| `Back.tga` | 800×600 | 完整賽馬下注介面畫面：上方跑道、中央票券/投注欄位及兩側資訊框與功能牌 | 只描述畫面；欄位名稱與賠率字樣尚未用 OCR/手冊逐項核對規則。 |
| `Race.tga` | 1200×164 | 橫向跑道/場景條帶，可見多條水平跑道線 | 圖檔用途從外觀推斷，尚未確認其遊戲合成方式。 |
| `Cursor.tga` | 66×40 | 兩個手形游標狀態，其中一個有紅色標記 | 檔名及可見外觀支持其游標用途。 |
| `Lhs.tga` | 160×38 | 四格彩色馬匹/騎乘圖示 | 具體角色、顏色對玩法的意義未知。 |
| `Lotter.tga` | 146×67 | 藍底金框的「購買」按鈕圖像，畫面中可見重複按鈕區塊 | 圖像用途與文字吻合，但點擊規則未確認。 |

`Back.tga`、`Race.tga` 的解碼結果含第四通道，但 alpha 值全為 0；為便於預覽，PNG 轉換時忽略該通道，顯示 RGB 畫面。沒有據此推定原程式如何使用此通道。

## 音效

18 個音效皆為 `.wbv`。本次讀取到一致的 20-byte PCM 標頭結構：格式標籤、聲道數、取樣率、byte rate、block align、位元深度，PCM 資料從位移 20 開始。標頭涵蓋 11,025/22,050 Hz、單聲道、8/16-bit PCM；轉換三個代表檔時，所有標頭一致性檢查通過。

已產生可供少量聽辨的 WAV：

- [Click_normal.wav](race_preview/audio_preview/Click_normal.wav)：22,050 Hz、單聲道、8-bit、約 0.68 秒。
- [Horse_enter.wav](race_preview/audio_preview/Horse_enter.wav)：22,050 Hz、單聲道、8-bit、約 2.31 秒。
- [Crowd0.wav](race_preview/audio_preview/Crowd0.wav)：22,050 Hz、單聲道、16-bit、約 5.30 秒。

音效命名可提供線索（例如 `Crowd0–2`、`Foot0–1`、`Horse_enter`、`Rungun`、`Click_*`、`Red/White/Yellow/Black`），但檔名本身不能證實實際觸發條件或聲音內容。其餘 15 個 WBV 未轉出預覽。

## 資料與索引格式可讀性

### NDX / PIC

- `Race_graph` 有 16 組同名 NDX/PIC：`000`、`Bhs`、`Board`、`Button`、`Cm`、`Dhorse`、`Dirt3`、`Dirt4`、`Edge`、`Hs_icon`、`Light`、`Light2`、`Rr`、`Shadow`、`Talk_l`、`Talk_r`。
- NDX 大小均為 4 的倍數，與位移索引表的外形相符；PIC 為自訂格式。本階段未逐筆驗證索引值或解碼 PIC。
- 檔名提供可能的素材類別線索，例如 `Button`、`Board`、`Shadow`、`Light`、`Talk_l/r`；這些是名稱推測，不等於已辨識其影像內容。尤其 `Dhorse`、`Bhs` 等名稱不能單憑縮寫斷定含義。

### DAT

- `Race.dat`：64 bytes，可見 16 個 32-bit little-endian 整數形狀的值；未確認欄位意義，不將其解讀為馬匹屬性或投注資料。
- `Race_word.dat`：399 bytes；未辨識為一般可讀文字或已知標準文字檔。內容意義未知。
- `T.dat`：24,704 bytes；未辨識為一般文字或標準表格；內容意義未知。
- 三個檔案均沒有在本階段做深度二進位解碼。

## 三類素材可能的配套關係

- `Race_data` 提供 3 個 DAT 資料檔；`Race_graph` 以 NDX/PIC 配對提供成組圖像資源，另有 5 張可直接讀取的 TGA；`Race_sound` 提供命名音效組。資料夾劃分與命名共同顯示這是相對獨立的賽馬資源子系統。
- 同名 NDX/PIC 是可確認的檔名配對；具體記錄與動畫影格的映射未確認。
- `Back.tga` 與 `Race.tga` 都含跑道視覺；是否分層合成、哪些 PIC 檔提供馬匹動畫，僅憑檔名/素材盤點不能定論。

## 目前已知 / 未知

**已確認：**

- 原始指定目錄共 58 檔：Race_data 3、Race_graph 37、Race_sound 18。
- 圖像有可直接查看的 5 張 TGA，且賽馬下注主畫面、跑道條帶及介面圖示可辨認。
- 18 個 WBV 可從標頭判讀 PCM 參數；其中三個已成功封裝成可由標準播放器讀取的 WAV。
- 16 組 NDX/PIC 有同名配對。

**未知：**

- 馬匹種類、能力、比賽參賽數量、跑道距離、隨機/模擬方式。
- 投注選項、下注上下限、倍率、派彩與平手規則。
- 每個 PIC 的實際畫面內容與動畫序列。
- DAT 的欄位意義及其與玩法的對應。
- 音效實際播放內容與觸發時機（除檔名線索外）。

## 是否值得第二階段考證

**建議進入，但將第二階段限制為規則考證與少量素材映射。**理由是可直接使用的主要畫面、跑道與介面圖示已存在，音效也有一致可轉換格式；這降低視覺與音效復用成本。核心玩法仍無法從此次檔名/格式盤點確認，因此先尋找原版手冊中賽馬頁面或可讀的賽馬說明，比先解碼全部 PIC/DAT 更符合成本目標。

建議順序：

1. 從手冊/原始文字確認下注、賽事流程、倍率及結算。
2. 用已解碼 TGA 搭出素材版面草圖，但暫不實作完整遊戲。
3. 若規則成立，再評估是否有必要解碼 `Dhorse`、`Bhs` 等 PIC 資源，以確認馬匹動畫素材。

