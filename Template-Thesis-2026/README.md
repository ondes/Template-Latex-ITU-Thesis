# ITU Graduate Thesis LaTeX Template / İTÜ Lisansüstü Tez LaTeX Şablonu

> **Unofficial, modified copy.** This folder is the official ITU Graduate School template v2.0.0 plus the fixes listed in [CHANGES.md](CHANGES.md). The official template is at <https://lee.itu.edu.tr/belgeler>. Report problems with this copy in this repository's issues, not to lee@itu.edu.tr.
>
> **Resmi olmayan, değiştirilmiş kopya.** Bu klasör, İTÜ Lisansüstü Eğitim Enstitüsü'nün resmi şablonuna (v2.0.0) [CHANGES.md](CHANGES.md) dosyasındaki düzeltmelerin eklenmiş hâlidir. Resmi şablon: <https://lee.itu.edu.tr/belgeler>. Bu kopyadaki sorunları lee@itu.edu.tr adresine değil, bu deponun "Issues" sayfasına bildirin.

**[English](#english) · [Türkçe](#türkçe)**

---

## English

### 1. About the templates

| | |
|---|---|
| **Name** | LaTeX Thesis Template, version 2.0.0 |
| **Purpose** | Master's and PhD theses for the Istanbul Technical University (ITU) Graduate School (Lisansüstü Eğitim Enstitüsü) |
| **Originally prepared by** | ITU Informatics Institute |
| **Modified by** | Alican Mertan, Gülçin Baykal Can, Yusuf Özçevik |
| **Updated in May 2026 by** | Res. Asst. Uğur Ayvaz, Res. Asst. Oktay Çiçek, Res. Asst. Mehmet Onur Demirtürk, Prof. Dr. Tolga Ovatman, Res. Asst. Batuhan Can |
| **Version 2** | Generated from the official MS Word templates in October 2026 by Claude Opus 5.5. Audited by Prof. Dr. Tolga Ovatman. |
| **Contact** | lee@itu.edu.tr |

### 2. What each folder builds

There are four templates: two thesis languages × two citation styles. Each template folder is **self-contained**, so you only need the one you're going to use.

| Folder | Thesis language | Citation style | Main file | Output |
|---|---|---|---|---|
| `ITU Graduate Thesis Template/APA Style Bib Template` | English | APA 7, author–year: (Smith, 2020) | `thesis.tex` | `out/thesis.pdf` |
| `ITU Graduate Thesis Template/Numeric Style Bib Template` | English | Numbered: [1], [2] | `thesis.tex` | `out/thesis.pdf` |
| `ITU Lisansustu Tez Sablonu/APA Stili Bib Sablonu` | Turkish | APA 7, author–year | `tez.tex` | `out/tez.pdf` |
| `ITU Lisansustu Tez Sablonu/Numerik Stil Bib Sablonu` | Turkish | Numbered | `tez.tex` | `out/tez.pdf` |

Inside every template folder:

```
thesis.tex / tez.tex          main file: thesis information, what goes in which order
ituthesis.cls / itutez.cls    document class (page layout, cover pages); don't edit
ituapa7.bst / ituapa7num.bst  bibliography style, APA 7 (author–year / numbered): apacite.bst with small changes
itubib.bst                    earlier numbered style, no longer used
thesis.bib / thesisApa.bib    your references (Turkish: tez.bib / tezApa.bib)
preamble/   (tanimlar/)       defs.tex: extra packages and macros
frontmatter/ (onsayfalar/)    foreword, abbreviations, symbols, Turkish and English abstracts
chapters/   (bolumler/)       ch1.tex … ch6.tex: the chapters of your thesis
backmatter/ (sonsayfalar/)    appendix cover, appendices, CV
fig/                          images (ITU logo, your figures)
out/                          created when you compile: the PDF and temporary files
```

The folder names in parentheses are the ones used in the Turkish templates.

### 3. How to use a template

1. **Choose a folder** from the table above and copy it to where you'll write your thesis. Work only in that copy.
2. **Fill in your details** at the top of the main file (`thesis.tex` or `tez.tex`):
   - `\documentclass[...]` options. Pick one from each group:
     - `onluarkali` (two-sided, required for the submitted thesis) or `tekyonlu` (one-sided, drafts only)
     - `turkce` or `ingilizce` (thesis language)
     - `yukseklisans` (master's) or `doktora` (PhD)
     - `bez` (hardcover) or `karton` (paperback)
     - `LisansustuEgitim` (Graduate School). Older institute options: `bilisim`, `fenbilimleri`, `sosyalbilimler`, `avrasya`, `enerji`.
   - `\yazar{Name}{SURNAME}` and `\ogrencino{...}`. Write no academic titles, only your name and surname.
   - `\anabilimdali{...}{...}` and `\programi{...}{...}`. The first argument is Turkish, the second is English. Capitalise only the first letter of each word.
   - `\tarih` and `\tarihKucuk`: the faculty submission date for the paperback version, or the defense date for the hardcover version.
   - `\tezyoneticisi` / `\tezyoneticisiTR` (advisor) and `\esdanismani` / `\esdanismaniTR` (co-advisor). The `TR` versions are required for the Turkish cover page.
   - `\title`, `\baslikENG`, `\baslik` (up to three lines each), `\subtitle` and `\altbaslik` (subtitle, if there is one: first as on the covers, then as in the abstract title) and `\onaybaslik` (title on the approval page, in title case).
   - `\tezvermetarih`, `\tezsavunmatarih` and the jury members `\juriBir` … `\juriBes`.
   - `\ithaf{...}` for the dedication page.
3. **Letter case matters.** `{Name}{SURNAME}` means the name starts with a capital letter and the surname is all capitals.
4. **Don't delete commands you don't use.** Leave their arguments empty instead, e.g. `\esdanismani{}{}` or `\unvan{}`.
5. **Write your content** in `frontmatter/`, `chapters/` and `backmatter/`. To add a chapter, create `chapters/ch7.tex` and add `\input chapters/ch7.tex` after the `ch6` line in the main file. In the Turkish templates, write it as `\input{bolumler/ch7.tex}`.
6. **Figures:** put image files in `fig/` and include them with `\includegraphics{./fig/name}`.
   **Tables longer than one page:** use `longtable`, and put `\continuedcaption{...}` and the column headers before `\endhead`, as the last table of chapter 3 does. Each further page then starts with "Table 3.4 (continued): …" and the headers.
7. **References:** add BibTeX entries to the `.bib` file and cite them:
   - APA templates: `\citep{key}` gives (Smith, 2020), `\citet{key}` gives Smith (2020). The manual requires APA 7 (section 3.10).
   - Numeric templates: `\cite{key}` gives [1]. The entries of the list are in APA 7 form too, numbered in the order of first citation.
   - In `author` and `editor` fields, write letters outside ASCII as LaTeX commands (`{\c S}`, `{\"O}`, `{\i}`): BibTeX cannot abbreviate or order names typed in UTF-8. Protect capitals in titles with braces (`{Turkey}`) and give months as `month = mar`.
   - The templates include `\nocite{*}` so the whole sample reference list is shown. **Delete `\nocite{*}`** in your own thesis so that only the sources you cite appear.

### 4. How to build

Compile the **main file** (`thesis.tex` or `tez.tex`). The engine is **pdfLaTeX** with **BibTeX**, and `latexmk` runs them as many times as needed. The result is `out/thesis.pdf` (or `out/tez.pdf`) inside that template folder.

**In VS Code** (recommended, see sections 5 and 6):
open the main file and save it, or click the green ▶ **Build LaTeX project** button. The PDF opens with the **View LaTeX PDF** button.

**From a terminal**, inside the template folder:

```bash
latexmk -pdf -outdir=out thesis.tex     # Turkish templates: tez.tex
latexmk -c -outdir=out thesis.tex       # delete temporary files, keep the PDF
```

Always include `-pdf`. Without it, the container's system-wide latexmk configuration selects LuaLaTeX instead of pdfLaTeX.

**On Overleaf:** zip one template folder, upload it as a new project and set the main file (`thesis.tex` or `tez.tex`) as the main document.

### 5. What is `.devcontainer` and how to use it

`.devcontainer/` describes a ready-made development environment, called a **dev container**. It contains:

- `dockerfile`: an Ubuntu image with a full TeX Live installation (pdfLaTeX, XeLaTeX, LuaLaTeX, BibTeX, Biber, latexmk, Turkish language support) and the fonts the template needs, including Times New Roman.
- `devcontainer.json`: tells VS Code to build that image and install the **LaTeX Workshop** extension inside it.

With it, you don't have to install LaTeX on your own computer, and everyone gets the same LaTeX setup.

**To use it:**

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) (on Windows, with the WSL 2 backend) and [VS Code](https://code.visualstudio.com/).
2. In VS Code, install the **Dev Containers** extension (`ms-vscode-remote.remote-containers`).
3. Open this folder in VS Code. When it offers **Reopen in Container**, click it. You can also press `Ctrl+Shift+P` and run **Dev Containers: Reopen in Container**.
4. The first start downloads and installs TeX Live, which takes a while (often 20+ minutes) and several GB of disk space. Later starts are quick.
5. When the window shows **Dev Container: latex-env** in the bottom-left corner, you're ready. Build as described in section 4.

To build without the dev container, install a TeX distribution yourself (TeX Live or MiKTeX) and the LaTeX Workshop extension.

### 6. What is `.vscode` and how to use it

`.vscode/settings.json` holds VS Code settings for this folder only. It contains one setting for LaTeX Workshop:

```json
"latex-workshop.latex.outDir": "%DIR%/out"
```

It puts the PDF and all temporary files (`.aux`, `.log`, `.bbl`, …) into an `out/` folder **next to the main file you compile**. Each template keeps its own output, and your source folders stay clean.

- You don't need to do anything. VS Code applies it automatically when you open this folder.
- If you change this file and builds still use the old location, press `Ctrl+Shift+P` and run **Developer: Reload Window**.
- `out/` can be deleted at any time; it's recreated on the next build.

---

## Türkçe

### 1. Şablonlar hakkında

| | |
|---|---|
| **Ad** | LaTeX Tez Şablonu, sürüm 2.0.0 |
| **Amaç** | İstanbul Teknik Üniversitesi (İTÜ) Lisansüstü Eğitim Enstitüsü yüksek lisans ve doktora tezleri |
| **İlk hazırlayan** | İTÜ Bilişim Enstitüsü |
| **Düzenleyenler** | Alican Mertan, Gülçin Baykal Can, Yusuf Özçevik |
| **Mayıs 2026 güncellemesi** | Arş. Gör. Uğur Ayvaz, Arş. Gör. Oktay Çiçek, Arş. Gör. Mehmet Onur Demirtürk, Prof. Dr. Tolga Ovatman, Arş. Gör. Batuhan Can |
| **Sürüm 2** | Ekim 2026'da resmi MS Word şablonlarından Claude Opus 5.5 ile üretilmiştir. Denetleyen: Prof. Dr. Tolga Ovatman |
| **İletişim** | lee@itu.edu.tr |

### 2. Hangi klasör neyi üretir

Dört şablon vardır: iki tez dili × iki kaynak gösterme stili. Her şablon klasörü **kendi başına yeterlidir**; yalnızca kullanacağınız klasöre ihtiyacınız var.

| Klasör | Tez dili | Kaynak stili | Ana dosya | Çıktı |
|---|---|---|---|---|
| `ITU Graduate Thesis Template/APA Style Bib Template` | İngilizce | APA 7, yazar–yıl: (Smith, 2020) | `thesis.tex` | `out/thesis.pdf` |
| `ITU Graduate Thesis Template/Numeric Style Bib Template` | İngilizce | Numaralı: [1], [2] | `thesis.tex` | `out/thesis.pdf` |
| `ITU Lisansustu Tez Sablonu/APA Stili Bib Sablonu` | Türkçe | APA 7, yazar–yıl | `tez.tex` | `out/tez.pdf` |
| `ITU Lisansustu Tez Sablonu/Numerik Stil Bib Sablonu` | Türkçe | Numaralı | `tez.tex` | `out/tez.pdf` |

Her şablon klasörünün içinde:

```
tez.tex / thesis.tex          ana dosya: tez bilgileri, bölümlerin sırası
itutez.cls / ituthesis.cls    belge sınıfı (sayfa düzeni, kapaklar); değiştirmeyin
ituapa7.bst / ituapa7num.bst  kaynakça stili, APA 7 (yazar–yıl / numaralı): küçük değişikliklerle apacite.bst
itubib.bst                    önceki numaralı stil, artık kullanılmıyor
tez.bib / tezApa.bib          kaynaklarınız (İngilizce: thesis.bib / thesisApa.bib)
tanimlar/   (preamble/)       defs.tex: ek paketler ve makrolar
onsayfalar/ (frontmatter/)    önsöz, kısaltmalar, semboller, özet, summary
bolumler/   (chapters/)       ch1.tex … ch6.tex: tezin bölümleri
sonsayfalar/ (backmatter/)    ekler kapağı, ekler, özgeçmiş
fig/                          görseller (İTÜ logosu, şekilleriniz)
out/                          derlemede oluşur: PDF ve geçici dosyalar
```

Parantez içindeki klasör adları İngilizce şablonlarda kullanılanlardır.

### 3. Şablon nasıl kullanılır

1. Yukarıdaki tablodan **bir klasör seçin** ve tezinizi yazacağınız yere kopyalayın. Yalnızca o kopya üzerinde çalışın.
2. Ana dosyanın (`tez.tex` veya `thesis.tex`) başındaki **bilgileri doldurun**:
   - `\documentclass[...]` seçenekleri. Her gruptan birini seçin:
     - `onluarkali` (çift yüz; teslim edilen tez için zorunlu) veya `tekyonlu` (tek yüz; yalnızca taslaklar için)
     - `turkce` veya `ingilizce` (tez dili)
     - `yukseklisans` veya `doktora`
     - `bez` (ciltli) veya `karton` (karton kapak)
     - `LisansustuEgitim` (Lisansüstü Eğitim Enstitüsü). Eski enstitü seçenekleri: `bilisim`, `fenbilimleri`, `sosyalbilimler`, `avrasya`, `enerji`.
   - `\yazar{Ad}{SOYAD}` ve `\ogrencino{...}`. Unvan yazmayın, yalnızca ad ve soyad.
   - `\anabilimdali{...}{...}` ve `\programi{...}{...}`. İlk argüman Türkçe, ikincisi İngilizcedir. Yalnızca kelimelerin ilk harfi büyük olmalıdır.
   - `\tarih` ve `\tarihKucuk`: karton kapak için fakülteye teslim tarihi, ciltli sürüm için savunma tarihi.
   - `\tezyoneticisi` / `\tezyoneticisiTR` (danışman) ve `\esdanismani` / `\esdanismaniTR` (eş danışman). `TR` sürümleri Türkçe kapak için gereklidir.
   - `\title`, `\baslikENG`, `\baslik` (her biri en fazla üç satır), `\subtitle` ve `\altbaslik` (varsa alt başlık: önce kapaklardaki, sonra özet başlığındaki yazılış) ve `\onaybaslik` (onay sayfasındaki başlık, kelimelerin ilk harfleri büyük).
   - `\tezvermetarih`, `\tezsavunmatarih` ve jüri üyeleri `\juriBir` … `\juriBes`.
   - İthaf sayfası için `\ithaf{...}`.
3. **Büyük/küçük harf önemlidir.** `{Ad}{SOYAD}`: adın ilk harfi büyük, soyadın tamamı büyük harf.
4. **Kullanmadığınız komutları silmeyin.** Argümanlarını boş bırakın, ör. `\esdanismani{}{}` veya `\unvan{}`.
5. **İçeriğinizi** `onsayfalar/`, `bolumler/` ve `sonsayfalar/` klasörlerine yazın. Yeni bölüm için `bolumler/ch7.tex` dosyasını oluşturun ve ana dosyada `ch6` satırından sonra `\input{bolumler/ch7.tex}` ekleyin. İngilizce şablonlarda bu satır `\input chapters/ch7.tex` şeklindedir.
6. **Şekiller:** görselleri `fig/` klasörüne koyun ve `\includegraphics{./fig/ad}` ile ekleyin.
   **Bir sayfadan uzun çizelgeler:** `longtable` kullanın; `\endhead` satırından önce `\continuedcaption{...}` ile sütun başlıklarını yazın (3. bölümün son çizelgesindeki gibi). Sonraki her sayfa "Çizelge 3.4 (devamı): …" ve sütun başlıklarıyla başlar.
7. **Kaynaklar:** BibTeX kayıtlarını `.bib` dosyasına ekleyin ve metinde gösterin:
   - APA şablonları: `\citep{anahtar}` → (Smith, 2020), `\citet{anahtar}` → Smith (2020). Kılavuz APA 7'yi gerektirir (bölüm 3.10).
   - Numaralı şablonlar: `\cite{anahtar}` → [1]. Listedeki kaynaklar da APA 7 biçimindedir ve metinde ilk geçtikleri sırayla numaralanır.
   - `author` ve `editor` alanlarında ASCII dışı harfleri LaTeX komutlarıyla yazın (`{\c S}`, `{\"O}`, `{\i}`): BibTeX, UTF-8 ile yazılmış adları kısaltamaz ve sıralayamaz. Başlıklardaki büyük harfleri süslü parantezle koruyun (`{T}{\"u}rkiye`); ayları `month = mar` biçiminde verin.
   - Şablonlarda örnek kaynakçanın tamamı görünsün diye `\nocite{*}` vardır. Kendi tezinizde **`\nocite{*}` satırını silin**; böylece yalnızca atıf yaptığınız kaynaklar listelenir.

### 4. Nasıl derlenir

**Ana dosyayı** (`tez.tex` veya `thesis.tex`) derleyin. Derleyici **pdfLaTeX**, kaynakça aracı **BibTeX**'tir; `latexmk` bunları gerektiği kadar çalıştırır. Sonuç, o şablon klasörünün içindeki `out/tez.pdf` (veya `out/thesis.pdf`) dosyasıdır.

**VS Code'da** (önerilen; bkz. bölüm 5 ve 6):
ana dosyayı açıp kaydedin ya da yeşil ▶ **Build LaTeX project** düğmesine tıklayın. PDF'i **View LaTeX PDF** düğmesiyle açabilirsiniz.

**Terminalden**, şablon klasörünün içinde:

```bash
latexmk -pdf -outdir=out tez.tex        # İngilizce şablonlarda: thesis.tex
latexmk -c -outdir=out tez.tex          # geçici dosyaları siler, PDF kalır
```

`-pdf` seçeneğini her zaman yazın. Yazmazsanız konteynerin sistem geneli latexmk ayarı pdfLaTeX yerine LuaLaTeX'i seçer.

**Overleaf'te:** bir şablon klasörünü zip'leyip yeni proje olarak yükleyin ve ana dosyayı (`tez.tex` veya `thesis.tex`) "Main document" olarak seçin.

### 5. `.devcontainer` nedir, nasıl kullanılır

`.devcontainer/` klasörü hazır bir geliştirme ortamını, yani bir **dev container**'ı tanımlar. İçeriği:

- `dockerfile`: tam TeX Live kurulumu (pdfLaTeX, XeLaTeX, LuaLaTeX, BibTeX, Biber, latexmk, Türkçe dil desteği) ve şablonun ihtiyaç duyduğu yazı tiplerini (Times New Roman dahil) içeren bir Ubuntu imajı.
- `devcontainer.json`: VS Code'a bu imajı oluşturmasını ve içine **LaTeX Workshop** eklentisini kurmasını söyler.

Böylece kendi bilgisayarınıza LaTeX kurmanız gerekmez ve herkes aynı LaTeX ortamını kullanır.

**Kullanımı:**

1. [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows'ta WSL 2 altyapısıyla) ve [VS Code](https://code.visualstudio.com/) kurun.
2. VS Code'da **Dev Containers** eklentisini (`ms-vscode-remote.remote-containers`) kurun.
3. Bu klasörü VS Code'da açın. **Reopen in Container** önerisi çıkınca tıklayın. Önerinin yerine `Ctrl+Shift+P` ile **Dev Containers: Reopen in Container** komutunu da çalıştırabilirsiniz.
4. İlk açılışta TeX Live indirilip kurulur. Bu uzun sürer (çoğu zaman 20 dakikadan fazla) ve birkaç GB disk alanı ister. Sonraki açılışlar hızlıdır.
5. Pencerenin sol alt köşesinde **Dev Container: latex-env** yazısını gördüğünüzde ortam hazırdır. Bölüm 4'teki gibi derleyin.

Dev container kullanmadan derlemek için kendi bilgisayarınıza bir TeX dağıtımı (TeX Live veya MiKTeX) ve LaTeX Workshop eklentisini kurun.

### 6. `.vscode` nedir, nasıl kullanılır

`.vscode/settings.json` yalnızca bu klasör için geçerli VS Code ayarlarını tutar. İçinde LaTeX Workshop için tek bir ayar vardır:

```json
"latex-workshop.latex.outDir": "%DIR%/out"
```

Bu ayar PDF'i ve tüm geçici dosyaları (`.aux`, `.log`, `.bbl`, …) **derlenen ana dosyanın yanındaki** `out/` klasörüne koyar. Böylece her şablonun çıktısı ayrı kalır ve kaynak klasörleriniz temiz kalır.

- Sizin bir şey yapmanız gerekmez; klasörü açtığınızda VS Code ayarı otomatik uygular.
- Bu dosyayı değiştirdiğiniz hâlde derleme eski konumu kullanıyorsa `Ctrl+Shift+P` ile **Developer: Reload Window** komutunu çalıştırın.
- `out/` klasörünü istediğiniz zaman silebilirsiniz; bir sonraki derlemede yeniden oluşur.
