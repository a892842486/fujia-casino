# Chess / Chess2 / Chess3 PIC 素材提取紀錄

## 結論

目前**未能從三組 PIC 解碼出可驗證的圖片像素**，因此沒有輸出任何來源 PNG。已建立 [未解碼狀態總覽](contact-sheet-undecoded.svg)；其中的格子只是 96 筆記錄的狀態標籤，並非棋子圖片，不能用來判斷棋子種類、顏色或動畫內容。

本次只處理 Chess、Chess2、Chess3 的 PIC/NDX。目錄內六個二進位檔是從封存檔取得的研究副本；原始封存檔及原始素材未修改。

## 輸入檔案

| 組別 | NDX 大小 | PIC 大小 | NDX 記錄數 |
|---|---:|---:|---:|
| Chess | 128 B | 505,926 B | 32 |
| Chess2 | 128 B | 505,926 B | 32 |
| Chess3 | 128 B | 139,968 B | 32 |

## 結構與 NDX/PIC 對應

- 每個 NDX 為 128 bytes，按 little-endian 32-bit 整數讀取可得到 32 個位移。
- 依這些位移定位各 PIC 記錄後，使用本次驗證的記錄框架：記錄起始處含 24-byte 標頭；位移 +16 處的 32-bit 欄位視為 payload 長度；payload 從 +24 開始。
- 三組的 32/32 筆位移均在檔案範圍內；依標頭長度欄位計算出的記錄結尾，逐筆等於下一個 NDX 位移，最後一筆等於 PIC 檔案結尾。合計 96/96 筆邊界吻合。
- 這確認了索引與記錄切分的一致性，但**不代表標頭欄位語義或圖像編碼已完全確認**。記錄欄位與 payload 仍有待辨識。

逐筆位移、標頭欄位、payload 長度與檢查結果列於 [record_analysis.csv](record_analysis.csv)；每組彙總列於 [structure_summary.csv](structure_summary.csv)。

## 解碼嘗試與結果

| 嘗試 | 結果 |
|---|---|
| 標準圖片簽章（PNG、JPEG、GIF、BMP） | 96 筆 payload 均未辨識出這些簽章；列為 unknown/custom。 |
| 常見未壓縮像素長度檢查 | 以標頭中七個 UInt16 欄位兩兩組合作尺寸候選，並測試 1、2、3、4 bytes/pixel；沒有任何記錄的候選值恰等於 payload 長度。這是有限的排查，不足以排除其他尺寸欄位配置、行距或封裝方式。 |
| TGA 解碼器探測 | 先前逐筆以 TGA 副檔名交由 ImageMagick 識別，96 筆均回報拒絕/未知輸入；沒有產生可驗證 PNG。TGA 無固定檔頭簽章，而探測結果也不能排除自訂壓縮、前置封裝或其他圖像編碼。 |

**色彩格式、調色盤、透明資訊、壓縮算法、實際尺寸與影格語義均未確認。**本階段依照範圍限制停止，不再擴展至大型格式逆向或猜測性解碼。

## 提取成功項目

- 來源 PNG：0 張。
- 可供人工查看的來源圖片總覽：未能生成，因為沒有成功解碼的像素。
- 狀態總覽：提供 [contact-sheet-undecoded.svg](contact-sheet-undecoded.svg)，以 96 個明確標示未解碼的記錄卡呈現記錄清單。它不是素材圖像總覽。
- 未確認哪些記錄是棋子、按鈕、背景或動畫素材；不對其內容作推測。

## 未解析項目與障礙

- Chess：32 筆記錄均未解碼。
- Chess2：32 筆記錄均未解碼。
- Chess3：32 筆記錄均未解碼。
- 目前障礙是 PIC 的 payload 格式未知；NDX 只能提供記錄位置，無法單獨還原像素。有限的簽章、尺寸乘像素位元組數與 TGA 解碼器探測皆未得到可驗證圖像。
- [inspect_chess_pic.ps1](inspect_chess_pic.ps1) 與 CSV 保留了有限檢查的程式及結果。若後續要繼續，需先找到已知可讀的同版本解碼器/格式規格，或取得可直接對照的已知圖像記錄；本次不建議盲目嘗試更多編碼。

## 產物清單

- 六個指定 PIC/NDX 研究副本。
- [inspect_chess_pic.ps1](inspect_chess_pic.ps1)
- [record_analysis.csv](record_analysis.csv)
- [structure_summary.csv](structure_summary.csv)
- [contact-sheet-undecoded.svg](contact-sheet-undecoded.svg)
- 本報告：EXTRACTION_REPORT.md

沒有留下 payload 暫存檔或探測圖片，也沒有覆寫原始素材。

