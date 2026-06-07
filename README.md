# Titanic Veri Analizi Raporu

Pandas, Matplotlib ve Seaborn ile hazırlanmış bir veri analizi raporu.

**Canlı rapor:** https://edantebishop.github.io/titanic-analiz-raporu/  
**Yönetici özeti:** https://edantebishop.github.io/titanic-analiz-raporu/ozet/

**Veri kaynağı:** [Kaggle — Titanic](https://www.kaggle.com/competitions/titanic/data)  
**Yazar:** Edanur Çıkrıkçıoğlu

## İçerik

- Veri seti tanıtımı ve keşif analizi
- Veri temizliği (eksik değer doldurma)
- Tanımsal istatistikler (`describe`, `value_counts`, gruplandırma)
- 6 farklı görselleştirme (eksik değer, histogram, boxplot, scatter, bar, KDE)
- Bulgular, sınırlılıklar ve gelecek çalışmalar
- Mobil uyumlu (responsive) HTML rapor — kod ve çıktılar birlikte

## Proje Yapısı

```
veri-analiz-raporu/
├── data/titanic.csv
├── notebook/rapor.ipynb
├── docs/
│   ├── index.html
│   ├── assets/responsive.css
│   └── ozet/index.html
├── scripts/
│   ├── export_html.sh
│   └── postprocess_html.py
├── requirements.txt
└── README.md
```

## Yerel Çalıştırma

```bash
cd veri-analiz-raporu
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
jupyter notebook notebook/rapor.ipynb
```

## HTML Dışa Aktarma

```bash
./scripts/export_html.sh
```
