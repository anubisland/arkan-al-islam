# أركان الإسلام (Pillars of Islam) | AnubisLand

تطبيق ويب تقدمي (**PWA**) متكامل عن **أركان الإسلام الخمسة** على منهاج **أهل السنة والجماعة**، يعمل على الحاسوب والتابلت والهاتف المحمول، باللغتين العربية والإنجليزية.

## المميزات الرئيسية
- **الدراسة التفصيلية للأركان الخمسة**: الشهادتان، إقام الصلاة، إيتاء الزكاة، صوم رمضان، وحج بيت الله الحرام (الشروط، الأركان، الواجبات، والآداب).
- **الأدلة من الكتاب والسنة الصحيحة**: مكتبة أدلة قابلة للبحث والتصفية حسب الركن والمصدر مع الفوائد المستنبطة.
- **الاختبار التفاعلي**: 15 سؤالاً منهجياً مع تصحيح فوري وتوضيح علمي وحفظ لأفضل نتيجة.
- **التطبيق والتنبيهات**: قائمة متابعة عملية للعبادات، وتنبيهات حول الأخطاء الشائعة وتصحيحها على هدي السنة.
- **تجربة قراءة مخصصة**: تغيير نوع الخط (5 خطوط)، وحجم الخط (4 أحجام)، والوضع الداكن والفاتح، والتبديل الفوري بين العربية والإنجليزية.
- **جميع الحقوق محفوظة لشركة AnubisLand**.

## Hosting

Live at https://arkan.elwazir.org (self-hosted). Deploy with `scripts/deploy_elwazir.sh` (needs `cloudflared` and SSH access to the host).

## Run locally

No build step: it is plain HTML/CSS/ES modules. Serve the folder with any static server, e.g.

```bash
python3 -m http.server 8080   # then open http://localhost:8080/
```

## Deploy

`scripts/deploy_elwazir.sh` stages `index.html`, `styles.css`, `manifest.json`, `sw.js`, `js/` and `icons/` and rsyncs them to the host. Bump `CACHE_NAME` in `sw.js` when shipping changes so installed clients refresh.
