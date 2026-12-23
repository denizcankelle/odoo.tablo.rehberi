"""Şema sorgusunun çıktısını (CSV) rehberle karşılaştırır.
Kullanım: python dogrulama/karsilastir.py sema.csv"""
import csv
import io
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "arac"))
from veri_uret import oku

MODUL = re.compile(r"\[(?:[^\]]*, )?`(\w+)` modülü\]$")


def csv_oku(yol):
    ham = Path(yol).read_bytes()
    kodlar = ["utf-16"] if ham[:2] in (b"\xff\xfe", b"\xfe\xff") else ["utf-8-sig", "cp1254", "latin-1"]
    for kod in kodlar:
        try:
            metin = ham.decode(kod)
            break
        except UnicodeDecodeError:
            pass
    ayrac = max(",;\t|", key=metin.split("\n", 1)[0].count)
    satirlar = [{(k or "").strip().lower(): (v or "").strip() for k, v in s.items() if not isinstance(v, list)}
                for s in csv.DictReader(io.StringIO(metin), delimiter=ayrac)]
    if not satirlar or not satirlar[0].get("tablo") or not satirlar[0].get("alan"):
        sys.exit("CSV'de tablo ve alan başlıkları bulunamadı.")
    return satirlar


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    sizde = {}
    for s in csv_oku(sys.argv[1]):
        sizde.setdefault(s["tablo"], {})[s["alan"]] = s
    rehber = {t[0]: t for _, _, liste in oku() for t in liste}
    ortak = [t for t in rehber if t in sizde]
    yok = [t for t in rehber if t not in sizde]
    tamam, detay = 0, []
    for t in ortak:
        eksik, modulsuz, tip = [], {}, []
        for a, r_tip, r_uz, aciklama in rehber[t][2]:
            g = sizde[t].get(a)
            if not g:
                m = MODUL.search(aciklama)
                modulsuz.setdefault(m.group(1), []).append(a) if m else eksik.append(a)
            elif g.get("tip") and (g["tip"] != r_tip or r_uz and g.get("uzunluk") and r_uz != g["uzunluk"]):
                tip.append(f"`{a}` (rehber {r_tip} {r_uz}, sizde {g['tip']} {g.get('uzunluk', '')})".replace(" ,", ",").replace(" )", ")"))
        if not (eksik or tip):
            tamam += 1
        if eksik or tip or modulsuz:
            detay += [f"## {t}", ""]
        if eksik:
            detay += ["Sizde olmayan sütunlar: " + ", ".join(f"`{a}`" for a in eksik), ""]
        if tip:
            detay += ["Tipi veya uzunluğu farklı: " + ", ".join(tip), ""]
        for m, l in modulsuz.items():
            detay += [f"`{m}` modülü kurulu değilse normaldir: " + ", ".join(f"`{a}`" for a in l), ""]
    ozet = [f"- Karşılaştırılan tablo: {len(ortak)}", f"- Uyuşan: {tamam}", f"- Farklı: {len(ortak) - tamam}",
            f"- Sizde bulunmayan tablo: {len(yok)} (modülü kurulu değilse normaldir)"]
    o = ["# Fark Raporu", ""] + ozet + [""]
    if yok:
        o += ["## Sizde bulunmayan tablolar", "", ", ".join(f"`{t}`" for t in yok), ""]
    Path("fark-raporu.md").write_text("\n".join(o + detay), encoding="utf-8")
    print("\n".join(ozet) + "\nAyrıntı: fark-raporu.md")


if __name__ == "__main__":
    main()
