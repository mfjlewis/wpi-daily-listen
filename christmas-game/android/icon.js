const {chromium}=require('playwright');
(async()=>{
  const b=await chromium.launch(),p=await b.newPage({viewport:{width:192,height:192}});
  await p.setContent(`<body style="margin:0"><svg width="192" height="192" viewBox="0 0 192 192">
  <rect width="192" height="192" rx="40" fill="#14245a"/>
  <g fill="#fff"><circle cx="30" cy="40" r="4"/><circle cx="160" cy="70" r="5"/><circle cx="145" cy="30" r="3"/><circle cx="40" cy="105" r="3"/></g>
  <g transform="rotate(-10 96 62)"><rect x="66" y="34" width="60" height="56" rx="6" fill="#e63946"/><path d="M90 34h12v56H90zM66 56h60v12H66z" fill="#fff"/><ellipse cx="83" cy="29" rx="13" ry="8" fill="#fff"/><ellipse cx="109" cy="29" rx="13" ry="8" fill="#fff"/></g>
  <rect x="62" y="124" width="68" height="68" fill="#a94432"/><path d="M62 146h68M62 168h68M96 124v22M80 146v22M112 146v22" stroke="#0004" stroke-width="3"/>
  <rect x="52" y="110" width="88" height="20" rx="10" fill="#fff"/></svg></body>`);
  await p.screenshot({path:__dirname+'/res/mipmap-xxxhdpi/ic_launcher.png',omitBackground:true});
  await b.close();
})();
