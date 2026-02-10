<!DOCTYPE html>
<html lang="zh-TW">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>住宅租賃物業管理契約書 - 永泰物業</title>
    <script src="https://cdn.jsdelivr.net/npm/signature_pad@4.0.0/dist/signature_pad.umd.min.js"></script>
    <style>
        /* 強制設定 A4 比例與字體縮放 */
        body { 
            font-family: "PingFang TC", "Microsoft JhengHei", sans-serif; 
            padding: 0; 
            margin: 0; 
            color: #333; 
            background-color: #f0f0f0; 
        }
        .contract-container { 
            width: 210mm; /* A4 寬度 */
            min-height: 290mm; 
            padding: 15mm 20mm; 
            margin: 10px auto; 
            background: #fff; 
            box-sizing: border-box;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h1 { text-align: center; font-size: 20px; margin-bottom: 10px; border-bottom: 2px solid #2c3e50; padding-bottom: 5px; }
        h3 { font-size: 15px; margin-top: 12px; margin-bottom: 5px; color: #2c3e50; border-left: 4px solid #27ae60; padding-left: 8px; }
        p, div { font-size: 13.5px; line-height: 1.5; margin: 5px 0; }
        .input-line { border: none; border-bottom: 1px solid #000; outline: none; padding: 0 5px; font-size: 14px; background: transparent; }
        .checkbox-group { display: flex; flex-wrap: wrap; gap: 10px; margin: 5px 0; }
        .reward-group { background: #f9f9f9; padding: 8px; border-radius: 5px; }
        .sig-area { border: 1px dashed #bdc3c7; background: #fff; width: 100%; height: 140px; margin-top: 5px; }
        
        /* 雙欄布局優化 */
        .footer-grid { display: grid; grid-template-columns: 1.2fr 1fr; gap: 20px; margin-top: 15px; padding-top: 10px; border-top: 1px solid #eee; }
        
        .btn-box { position: fixed; bottom: 20px; right: 20px; z-index: 100; }
        button { padding: 10px 20px; background: #27ae60; color: white; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; }
        
        /* 列印優化：確保內容不分頁 */
        @media print {
            body { background: none; }
            .contract-container { margin: 0; box-shadow: none; width: 100%; height: auto; }
            .btn-box, .clear-btn { display: none; }
            .sig-area { border: 1px solid #000; }
            @page { size: A4; margin: 0; }
        }
    </style>
</head>
<body>

<div class="contract-container">
    <h1>住宅租賃物業管理契約書</h1>
    
    <p>委託人 <input type="text" class="input-line" style="width:120px"> (甲方) 將下列不動產，委託 <strong>永泰物業管理顧問有限公司</strong> (乙方) 居間代管出租。</p>

    <h3>第一條：委託項目</h3>
    <p>甲方委託乙方處理：1. 代租事宜 2. 代管事務。</p>

    <h3>第二條：委託期間</h3>
    <p>自簽訂日起 <strong>5 年</strong> 為有效期 (若中途解約請提前一個月告知)，至民國 <input type="text" class="input-line" style="width:40px"> 年 <input type="text" class="input-line" style="width:30px"> 月 <input type="text" class="input-line" style="width:30px"> 日止。</p>

    <h3>第三條：不動產標示</h3>
    <p>地址及車位：<input type="text" class="input-line" style="width:80%;"></p>
    <p>租金(含管理費)：<input type="text" class="input-line" style="width:100px"> 元/月</p>
    <div class="checkbox-group">
        包含：<label><input type="checkbox"> 電費</label> <label><input type="checkbox"> 水費</label> <label><input type="checkbox"> 瓦斯</label> <label><input type="checkbox"> 網路</label> <label><input type="checkbox"> 管理費</label>
    </div>

    <h3>第四條：甲方授權事項</h3>
    <p>1. <strong>甲方同意授權永泰物業管理顧問有限公司刊登廣告、代簽租賃合約及辦理房屋點交</strong>。</p>
    <p>2. 甲方應提供權狀、收租帳戶、身分證件以證明產權。</p>
    <p>3. 甲方不得禁止承租方申請租金補貼、報稅或遷入戶籍。</p>
    <p>4. 甲方授權乙方代收租屋斡旋金及簽約租押金，並於簽約後一併結清。</p>

     <h3>第五條：服務報酬</h3>
    <div class="checkbox-group">
        <input type="checkbox"> 代租：一個月租金 <br>
        <input type="checkbox"> 代管：月租金10% (未足1000元以1000元計) <br>
        <input type="checkbox"> 代租+代管 (10年內新大樓)：1.5個月租金 <br>
        <input type="checkbox"> 代租+代管 (10年以上房屋)：2個月租金 <br>
        <input type="checkbox"> 同房客續約+代管：0.8個月租金  
    </div>

    <h3>第六條：特約條款</h3>
    <p>1. 出租房屋若自然使用損壞出租人須負擔修繕責任 。<br>2. 業務人員不得代收租金 。</p>

    <div class="footer-info">
        <div>
            <strong>甲方(委託人)簽章處：</strong><br>
            <canvas id="sig-pad" class="sig-area"></canvas>
            <button onclick="clearSig()" style="background:#95a5a6; padding:5px 10px; font-size:12px; margin-top:5px;">清除重簽</button>
        </div>
        <div>
            <p>身分證字號：<input type="text" class="input-line" style="width:150px"> </p>
            <p>聯絡手機：<input type="text" class="input-line" style="width:150px"> </p>
            <p>簽署日期：<input type="text" class="input-line" style="width:120px"> </p>
        </div>
    </div>
</div>

<div class="btn-box">
    <button onclick="savePDF()">確認無誤，產出 PDF</button>
</div>

<script>
    const canvas = document.getElementById('sig-pad');
    const signaturePad = new SignaturePad(canvas);

    function resizeCanvas() {
        const ratio = Math.max(window.devicePixelRatio || 1, 1);
        canvas.width = canvas.offsetWidth * ratio;
        canvas.height = canvas.offsetHeight * ratio;
        canvas.getContext("2d").scale(ratio, ratio);
    }
    window.onresize = resizeCanvas;
    window.onload = resizeCanvas;

    function clearSig() { signaturePad.clear(); }
    function savePDF() {
        if (signaturePad.isEmpty()) {
            alert("屋主請先完成簽名");
        } else {
            window.print();
        }
    }
</script>

</body>
</html>

