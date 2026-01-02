# BMI-Calculator-ios26
Refreshed BMI 計算器，針對 iOS 16+ 更新，提供即時計算、建議與簡潔介面。

## Screens
![Calculate](bmi.png)
![Result](bmi2.png)

## Features
- 即時計算 BMI，並依區間給出建議與顏色提示
- 內建輸入驗證，避免 0 或無效值導致錯誤
- Storyboard + UIKit，單純無外部套件
- 深淺色友好的漸層背景與圓角按鈕樣式

## Requirements
- Xcode 15+（或支援 iOS 16+ 的版本）
- iOS 16.0 以上部署目標（可於 `project.pbxproj` 調整）

## Run
1. `git clone` 或下載此專案
2. 以 Xcode 開啟 `BMI-Calculator-ios26.xcodeproj`
3. 選擇 scheme `BMI-Calculator-ios26`，在 iOS 16+ 模擬器或真機執行

## Usage
- 拖曳「身高 / 體重」slider 查看即時標籤
- 點擊「計算」切換到結果頁，查看 BMI 數值與建議
- 於結果頁點「重新計算」返回輸入頁

## Tests
- 在 Xcode 執行 `Product > Test` 或快捷鍵 `⌘U`
- 單元測試涵蓋有效與無效輸入的 BMI 計算

## Privacy
- 無任何網路連線、第三方 SDK 或資料儲存
- 所有輸入僅在裝置端即時計算，不收集或傳送個資

## Project Structure
- `Controllers/`：主頁與結果頁控制器
- `Models/`：BMI 模型與計算邏輯
- `Views/`：Storyboard 版型
- `Assets.xcassets/`：背景與 App Icon 圖像
