\NeedsTeXFormat{LaTeX2e}[1996/12/01]
\ProvidesClass{ituthesis}[15/02/2011 BE]

\DeclareOption{openbib}{\PassOptionsToClass{openbib}{report}}
\DeclareOption{draft}{\PassOptionsToClass{draft}{report}}
\DeclareOption{final}{\PassOptionsToClass{final}{report}}
\DeclareOption{openright}{\PassOptionsToClass{openright}{report}}
\DeclareOption{openany}{\PassOptionsToClass{openany}{report}}

\DeclareOption{titlepage}{\ClassWarning{ituthesis}{Title page always generated. Option ignored.}}
\DeclareOption{notitlepage}{\ClassWarning{ituthesis}{Option 'notitlepage' not available for thesis.}}
\DeclareOption{twoside}{\ClassWarning{ituthesis}{Option 'twoside' not available for thesis.}}
\DeclareOption{twocolumn}{\ClassWarning{ituthesis}{Option 'twocolumn' not available for thesis.}}
\DeclareOption{landscape}{\ClassWarning{ituthesis}{Option 'landscape' not available for thesis.}}
\DeclareOption{legalpaper}{\ClassWarning{ituthesis}{Option 'legalpaper' not available for thesis.}}
\DeclareOption{a4paper}{\ClassWarning{ituthesis}{Option 'a4paper' not available for this class.}}
\DeclareOption{a5paper}{\ClassWarning{ituthesis}{Option 'a5paper' not available for this class.}}
\DeclareOption{executivepaper}{\ClassWarning{ituthesis}{Option 'executivepaper' not available.}}
\DeclareOption{b5paper}{\ClassWarning{ituthesis}{Option 'b5paper' not available for this class.}}
\DeclareOption{letterpaper}{\ClassWarning{ituthesis}{Option 'letterpaper' superfluous. Ignored.}}
\DeclareOption{onecolumn}{\ClassWarning{ituthesis}{Option 'onecolumn' superfluous.  Ignored.}}
\DeclareOption{oneside}{\ClassWarning{ituthesis}{Option 'oneside' superfluous.  Ignored.}}

%====================================== TEZ DERLEME SEÇENEKLERİ ======================================
\newif\if@Onluarkali
\newif\if@Ingilizce
\@Ingilizcefalse
\newif\if@Doktora
\@Doktorafalse
\newif\if@Bez
\newif\if@Bilisim
\newif\if@Avrasya
\newif\if@FenBilimleri
\newif\if@SosyalBilimler
\newif\if@Enerji
\newif\if@LisansustuEgitim
\@Bezfalse
\DeclareOption{onluarkali}{ \PassOptionsToClass{twoside}{report} \@Onluarkalitrue}
% One-sided is what the class produces without onluarkali. The option is declared so that it
% is not reported as unused; the manual (section 2.1) requires duplex printing.
\DeclareOption{tekyonlu}{\ClassWarningNoLine{ituthesis}{Option 'tekyonlu' (one-sided): the manual
  requires duplex printing (section 2.1). Use 'onluarkali' for the submitted thesis}}
\DeclareOption{ingilizce}{\@Ingilizcetrue}
\DeclareOption{doktora}{\@Doktoratrue}
\DeclareOption{turkce}{\@Ingilizcefalse}
\DeclareOption{yukseklisans}{\@Doktorafalse}
\DeclareOption{karton}{\@Bezfalse}
\DeclareOption{bez}{\@Beztrue}
\DeclareOption{bilisim}{\@Bilisimtrue}
\DeclareOption{avrasya}{\@Avrasyatrue}
\DeclareOption{fenbilimleri}{\@FenBilimleritrue}
\DeclareOption{sosyalbilimler}{\@SosyalBilimlertrue}
\DeclareOption{enerji}{\@Enerjitrue}
\DeclareOption{LisansustuEgitim}{\@LisansustuEgitimtrue}

\ProcessOptions

\LoadClass[a4paper,onecolumn,12pt]{report}[1996/10/31]
\RequirePackage{ifthen}
\RequirePackage[T1]{fontenc}       % Türkçe karakter desteği
\RequirePackage[utf8]{inputenc}    % UTF-8 karakter kodlaması
\RequirePackage[final,nopatch=footnote]{microtype} % Harf genişletme/taşırma: taşan ve gevşek satırları azaltır
\RequirePackage{fancyhdr}
%\RequirePackage[hang]{caption}
\RequirePackage{calc}
\RequirePackage{appendix}
\usepackage[absolute]{textpos}
\RequirePackage{graphicx}
% pdflscape is lscape plus a mark in the PDF: a viewer shows a landscape page upright.
% On paper nothing changes: the sheet is read by turning it to the right.
\usepackage{pdflscape}
% Landscape pages: the class sets the page number on the long edge, turned like the page
% content, centred in the column and as far from the edge as on upright pages
% (manual, sections 2.2 and 2.5). Nothing has to be placed by hand.
\newif\ifth@Yatay
\newcommand*{\th@YatayNo}{\ifth@Yatay
  \put(\dimexpr\paperwidth-13.4mm\relax,-0.5\paperheight){%
    \makebox(0,0)[r]{\rotatebox{90}{\normalfont\normalsize\thepage}}}\fi}
\@ifundefined{AddToHook}{}{% LaTeX before 2020-10: the number stays at the foot of the page
  \AddToHook{shipout/foreground}{\th@YatayNo}%
  \g@addto@macro\landscape{\global\th@Yataytrue\pagestyle{empty}}%
  \g@addto@macro\endlandscape{\global\th@Yatayfalse}}
\usepackage{url}
\urlstyle{same}   % URL'ler metinle aynı yazı tipinde
\newcommand*{\th@UrlHarfleri}{\do a\do b\do c\do d\do e\do f\do g\do h\do i\do j\do k\do l\do m\do n\do o\do p\do q\do r\do s\do t\do u\do v\do w\do x\do y\do z\do A\do B\do C\do D\do E\do F\do G\do H\do I\do J\do K\do L\do M\do N\do O\do P\do Q\do R\do S\do T\do U\do V\do W\do X\do Y\do Z\do 0\do 1\do 2\do 3\do 4\do 5\do 6\do 7\do 8\do 9}
\g@addto@macro\UrlBreaks{\th@UrlHarfleri}% iki yana yaslı satırlarda URL her yerden bölünebilir
\RequirePackage{booktabs}
\RequirePackage{multirow}
\RequirePackage[list=true, listformat=simple]{subcaption}
%\RequirePackage{hyperref}\hypersetup{hidelinks}  % Eğer bağlantı stilini devre dışı bırakmak istiyorsanız açabilirsiniz.
\usepackage{scrextend}  % AKC
\usepackage{caption}  % AKC
%========================================= CAPTION SETTINGS =========================================
\DeclareCaptionLabelSeparator{colon}{\bf{:} } 				% Proper colomn separation in the figure labels - SBÖ
\DeclareCaptionLabelFormat{subfigure}{\figurename#1~\thefigure\alph{subfigure}}
\captionsetup[table]{labelfont=bf,textfont=it,labelsep=colon,position=top,justification=centering,skip=6pt}
\captionsetup[figure]{labelfont=bf,textfont=it,labelsep=colon,position=top,justification=centering,skip=6pt} % -12
\subcaptionsetup[figure]{labelformat=subfigure,labelfont=bf,font=normalsize,labelsep=colon,position=bottom,justification=centering,skip=6pt}
% Space above the caption of a float (the caption stands on top). The first caption line is then
% 31.8 pt below the text line above the float: 6 pt after the paragraph, 12 pt before the caption
% and one single-spaced line (manual, sections 2.6.1 and 2.6.2). The distance between text and
% float is fixed, so that it does not shrink on a full page.
\setlength{\intextsep}{14\p@}
\g@addto@macro\@floatboxreset{\vskip 5.2\p@}
% Tables longer than one page (manual, section 2.6.1): the longtable package repeats the
% column headers, and \continuedcaption writes "Table 3.4 (continued): ..." above each
% further part. \continuedcaption also works in a table or figure float that continues the
% float before it. \LTpre and \LTpost give a long table the distances of a table float.
\RequirePackage{longtable}
\setlength{\LTcapwidth}{\linewidth}
\setlength{\LTpre}{19.1\p@}\setlength{\LTpost}{-0.6\p@}
\newcommand*{\continuedname}{\if@Ingilizce continued\else devam\i\fi}
\newcommand{\continuedcaption}[1]{\caption*{\textup{\textbf{\csname\@captype name\endcsname~\csname the\@captype\endcsname\ (\continuedname):}} #1}}

%========================================= EQUATION SETTINGS =========================================
% 12 pt above and below a displayed equation, also after a short text line (manual, section 2.6.3).
% In the source, leave no blank line before or after an equation: a blank line starts a new
% paragraph, which adds its own space.
\newcommand*{\th@DisplaySkips}{\abovedisplayskip 12\p@ \belowdisplayskip 12\p@
  \abovedisplayshortskip 12\p@ \belowdisplayshortskip 12\p@}
\@ifundefined{normalsize }% the size command is robust in current LaTeX: patch its inner macro
  {\g@addto@macro\normalsize{\th@DisplaySkips}}%
  {\expandafter\g@addto@macro\csname normalsize \endcsname{\th@DisplaySkips}}

%========================================= ENUMARATE SETTINGS ========================================
\renewcommand\labelitemi{\normalsize$\bullet$} % Set the bullet size similar to the word template
% \setlist{itemsep=6pt, parsep=6pt, topsep=6pt}
\setlength{\labelsep}{.4cm}            % Enumeration  
\setlength{\labelwidth}{1.5em}
\setlength{\leftmargin}{0mm}
\setlength{\leftmargini}{1.26cm}
\setlength{\leftmarginii}{2.2em}
\setlength{\leftmarginiii}{2.2em}
\setlength{\leftmarginiv}{2.2em}
\setlength{\leftmarginv}{2.2em}
\setlength{\leftmarginvi}{2.2em}
% liste öğeleri arasında ek boşluk yok
% 6 pt above and below a list: 0 pt of the items plus 6 pt of the neighbouring paragraph
% (manual, section 3.7). Paragraphs are 12 pt apart, hence -6 pt; only for lists, so that
% center and similar environments keep the paragraph distance.
\def\@listI{\leftmargin\leftmargini \parsep\z@ \partopsep\z@ \itemsep\z@
  \topsep\ifnum\@listdepth=\@ne -6\p@\else\z@\fi}
\let\@listi\@listI

%======================================= HYPHENATION SETTINGS =======================================
% Hyphenation patterns of the language of the text. The official template selects none, so
% Turkish text was hyphenated by the English rules ("bulunuy-or"). The patterns are part of
% the LaTeX format; where a format has none for Turkish, nothing changes. Minimum fragment
% lengths as in babel. The reference list keeps the English rules: most titles are English.
\newcommand*{\th@HeceTR}{\@ifundefined{l@turkish}{}{\language\l@turkish \lefthyphenmin\tw@ \righthyphenmin\thr@@}}
\newcommand*{\th@HeceEN}{\@ifundefined{l@english}{\language\z@}{\language\l@english}\lefthyphenmin\tw@ \righthyphenmin\thr@@}
\AtBeginDocument{\if@Ingilizce\else\th@HeceTR\fi}
% Heceleme için hyphenpenalty değerini küçültebilirsiniz. 
% Değer küçüldükçe hecelemek isteyecek, değer büyükdükçe hecelemekten kaçacaktır.
\hyphenpenalty=5000
\exhyphenpenalty=5000
\widowpenalty=5000
\clubpenalty=5000

\def\BolumSagdaKalsin{
  \clearpage
  \if@twoside
    \ifodd
      \c@page
    \else
      \hbox{}
      \thispagestyle{empty}
      \newpage
      \if@twocolumn
	\hbox{}
	\newpage
      \fi
    \fi
  \fi
} 

\def\BolumSagdaKalsinNolu{
  \clearpage
  \if@twoside
    \ifodd
      \c@page
    \else
      \hbox{}
      %\thispagestyle{empty}
      \newpage
      \if@twocolumn
	\hbox{}
	\newpage
      \fi
    \fi
  \fi
} 

\def\@citex[#1]#2{%
  \let\@citea\@empty
  \@cite{\@for\@citeb:=#2\do
    {\@citea\def\@citea{], [}%
     \edef\@citeb{\expandafter\@firstofone\@citeb\@empty}%
     \if@filesw\immediate\write\@auxout{\string\citation{\@citeb}}\fi
     \@ifundefined{b@\@citeb}{\mbox{\reset@font\bfseries ?}%
       \G@refundefinedtrue
       \@latex@warning
         {Citation `\@citeb' on page \thepage \space undefined}}%
       {\hbox{\csname b@\@citeb\endcsname}}}}{#1}}
\def\citepunct{], [}
\def\citedash{]--[}

\lhead{}
\chead{}
\rhead{}
\lfoot{}
\cfoot{\thepage}
\rfoot{}
\renewcommand{\headrulewidth}{0pt}

%Heceleme için hyphenpenalty değerini küçültebilirsiniz. 
%Değer küçüldükçe hecelemek isteyecek, değer büyükdükçe hecelemekten kaçacaktır.
\hyphenpenalty=10000
\exhyphenpenalty=10000
\widowpenalty=10000
\clubpenalty=10000

\newlength{\ChapterUstenBosluk}
\setlength{\ChapterUstenBosluk}{24mm} %birinci derece başlık üst boşluk
\newlength{\UstenBosluk}
\setlength{\UstenBosluk}{14mm}

\newlength{\LoFparskip}     %% List of Figure parskip 08-05-2006
\setlength{\LoFparskip}{0em}

\newlength{\LoTparskip}     %% List of Table parskip 08-05-2006
\setlength{\LoTparskip}{0em}

\newlength{\ToCparskip}     %% Table of Content parskip 08-05-2006
\setlength{\ToCparskip}{0em}

\newif\if@SembolListesiVar  %% Sembol Listesi Olsun mu?
\@SembolListesiVarfalse

\newif\if@KisaltmaListesiVar  %% Kisaltma Listesi Olsun mu?
\@KisaltmaListesiVarfalse

\newif\if@TabloListesiVar   %% Tablo Listesi Olsun mu?
\@TabloListesiVartrue       %% Default = Var

\newif\if@SekilListesiVar   %% Sekil Listesi Olsun mu?
\@SekilListesiVartrue       %% Default = Var

\newif\if@ToCisDotted   %% ToC Noktalı / Noktasız
\@ToCisDottedfalse      %% Default = Noktasız

\newif\if@ChapterBoldToC%% ToC da BÖLÜM 1-2.. bold mu?
\@ChapterBoldToCfalse   %% Default = Bold Değil

\newif\if@TesekkurVar   %% Teşekkür var mı?
\@TesekkurVarfalse      %% Default = False

\newcommand*{\TabloListesiYok}{\@TabloListesiVarfalse}
\newcommand*{\SekilListesiYok}{\@SekilListesiVarfalse}
\newcommand*{\KisaltmaListesiYok}{\@KisaltmaListesiVarfalse}

\newcommand{\th@StoreIn}[2]{\gdef#1{#2}}  %% Stores the second arg in the command specified by the first arg.

\newcommand*{\yazar}[2]{
    \th@StoreIn{\th@isimsoyisim}{#1 #2}
    \th@StoreIn{\th@soyisimisim}{#2, #1}
}

%\newcommand*{\danismani[2]}{
%   \th@StoreIn{\th@danismani}{#1}
%   \th@StoreIn{\th@danismaniuniv}{#2}
%}


\newcommand*{\juriBir}[2]{
  \th@StoreIn{\th@juribir}{#1}
  \th@StoreIn{\th@juribiruniv}{#2}
}

\newcommand*{\juriIki}[2]{
  \th@StoreIn{\th@juriiki}{#1}
  \th@StoreIn{\th@juriikiuniv}{#2}
}

\newcommand*{\juriUc}[2]{
  \th@StoreIn{\th@juriuc}{#1}
  \th@StoreIn{\th@juriucuniv}{#2}
}

\newcommand*{\juriDort}[2]{
  \th@StoreIn{\th@juridort}{#1}
  \th@StoreIn{\th@juridortuniv}{#2}
}

\newcommand*{\juriBes}[2]{
  \th@StoreIn{\th@juribes}{#1}
  \th@StoreIn{\th@juribesuniv}{#2}
}


\newcommand{\tezyoneticisi}[2]{
      \th@StoreIn{\th@TezYoneticisi}{#1}
      \th@StoreIn{\th@TezYoneticisiUniv}{#2}
}

\newcommand{\tezyoneticisiTR}[2]{
      \th@StoreIn{\th@TezYoneticisiTR}{#1}
      \th@StoreIn{\th@TezYoneticisiUnivTR}{#2}
}

\newcommand*{\anabilimdali}[2]{
      \th@StoreIn{\th@AnaBilimDali}{#1}
      \th@StoreIn{\th@Department}{#2}
      }
\newcommand*{\programi}[2]{
      \th@StoreIn{\th@Programi}{#1}
      \th@StoreIn{\th@Programme}{#2}
      }

\newcommand*{\ithaf}[1]{\th@StoreIn{\th@Ithaf}{#1}}

\newcommand*{\unvan}[1]{\th@StoreIn{\th@Unvan}{#1}}
 
      \if@Bilisim
       \def\th@Enstitu{B\.il\.i\c s\.im Enst\. it\"us\"u}
       \def\th@Institute{Informatics Institute}
       \def\th@Instituteiki{}
      \fi
      \if@FenBilimleri
       \def\th@Enstitu{Fen B\. il\. imler\. i Enst\. it\"us\"u}
       \def\th@Institute{Graduate School of Science}
       \def\th@Instituteiki{Engineering and Technology} %FBE ingilizce yeni baslik icin
      \fi
      \if@SosyalBilimler
       \def\th@Enstitu{Sosyal B\. il\. imler Enst\. it\"us\"u}
       \def\th@Institute{Graduate School of Arts and Sciences}
       \def\th@Instituteiki{}
      \fi
      \if@Enerji
       \def\th@Enstitu{Enerj\. i Enst\. it\"us\"u}
       \def\th@Institute{Institute of Energy}
       \def\th@Instituteiki{}
      \fi
      \if@Avrasya
       \def\th@Enstitu{Avrasya Yer B\. il\. imler\. i Enst\. it\"us\"u}
       \def\th@Institute{Eurasia Institute of Earth Sciences}
       \def\th@Instituteiki{}
      \fi
      \if@LisansustuEgitim
       \def\th@Enstitu{L\.isans\"ust\"u E\u g\.it\.im Enst\.it\"us\"u}
       \def\th@Institute{Graduate School}
       \def\th@Instituteiki{}
      \fi

% \newcommand{\kapak}[1]{\th@StoreIn{\th@Kapak}{#1}}
% \if@Bez
%   \kapak{\th@DisKapak\th@IcKapak\if@Ingilizce \th@IcKapakTurkce\fi \th@onaypage}
% \else
%   \kapak{\th@DisKapak\th@IcKapak\if@Ingilizce \th@IcKapakTurkce\fi \th@onaypage}
% \fi

%AKC: Türkçe tezlerde ingilizce iç kapak da olsun
\newcommand{\kapak}[1]{\th@StoreIn{\th@Kapak}{#1}}
\if@Bez
  \kapak{
  \th@DisKapak
  \newpage \thispagestyle{empty} \ \newpage %AKC
  \setcounter{page}{1}
  \if@Ingilizce 
    \th@IcKapak
    \newpage \thispagestyle{empty} \ \newpage %AKC
    \th@IcKapakTurkce
    \newpage \thispagestyle{empty} \ \newpage %AKC
  \else
    \th@IcKapak
    \newpage \thispagestyle{empty} \ \newpage %AKC
    \th@IcKapakIngilizce
    \newpage \thispagestyle{empty} \ \newpage %AKC
  \fi 
  \th@onaypage
  \newpage \thispagestyle{empty} \ \newpage %AKC
  \th@AkademikDurustluk
  \newpage \thispagestyle{empty} \ \newpage %AKC
  }
\else
  \kapak{
  \th@DisKapak
  \newpage \thispagestyle{empty} \ \newpage %AKC
  \setcounter{page}{1}
  \if@Ingilizce 
    \th@IcKapak
    \newpage \thispagestyle{empty} \ \newpage %AKC
    \th@IcKapakTurkce
    \newpage \thispagestyle{empty} \ \newpage %AKC
  \else
    \th@IcKapak
    \newpage \thispagestyle{empty} \ \newpage %AKC
    \th@IcKapakIngilizce
    \newpage \thispagestyle{empty} \ \newpage %AKC
  \fi 
  \th@onaypage
  \newpage \thispagestyle{empty} \ \newpage %AKC
  \th@AkademikDurustluk
  \newpage \thispagestyle{empty} \ \newpage %AKC
  } 
\fi

\newcommand*{\th@titleFtSz}{\fontseries{b}\fontsize{12}{12}\selectfont}             %% Title Font Boyutu
\newcommand*{\th@titleAnaBilimDaliFtSz}{\fontseries{b}\fontsize{12}{12}\selectfont} %% Anabilimdalı Font Boyutu
\newcommand*{\th@DestekFtSz}{\fontseries{b}\fontsize{12}{12}\selectfont}            %% Destek Font Boyutu
\newcommand*{\th@HdFnt}{\fontfamily{ptm}\selectfont\bfseries}                       %% Başlıklar Kalın (Bold) olacak
% Headings are set with 1.5-line spacing (manual, section 3.1): a second heading line is 20.7 pt
% below the first, and the heading itself is one such line below the text above it.
\newcommand*{\th@ChSz}{\normalsize\fontsize{12}{12}\selectfont\oneandonehalf}       %% Chapter Font Boyutu 
\newcommand*{\th@ScSz}{\normalsize\fontsize{12}{12}\selectfont\oneandonehalf}       %% Section Font Boyutu

\newcommand*{\baslik}[3]{
  \th@StoreIn{\th@baslikbir}{#1}
  \th@StoreIn{\th@baslikiki}{#2}
  \th@StoreIn{\th@baslikuc}{#3}
}

\newcommand*{\baslikENG}[3]{
  \th@StoreIn{\th@baslikbirENG}{#1}
  \th@StoreIn{\th@baslikikiENG}{#2}
  \th@StoreIn{\th@baslikucENG}{#3}
}

\renewcommand*{\title}[3]{
  \th@StoreIn{\th@Titlebir}{#1}
  \th@StoreIn{\th@Titleiki}{#2}
  \th@StoreIn{\th@Titleuc}{#3}
}
% Subtitle, if there is one (manual, sections 2.7.1 and 3.6): \subtitle for the English title,
% \altbaslik for the Turkish one. First argument: as on the covers (title case; set in regular
% weight on a new line, without a colon). Second argument: as in the abstract title (capitals;
% set in the font of the title, after a colon).
\newcommand*{\th@SubtitleCover}{}\newcommand*{\th@SubtitleAbs}{}
\newcommand*{\th@altbaslikKapak}{}\newcommand*{\th@altbaslikOzet}{}
\newcommand*{\subtitle}[2]{\th@StoreIn{\th@SubtitleCover}{#1}\th@StoreIn{\th@SubtitleAbs}{#2}}
\newcommand*{\altbaslik}[2]{\th@StoreIn{\th@altbaslikKapak}{#1}\th@StoreIn{\th@altbaslikOzet}{#2}}
\newcommand*{\tarih}[2]{
      \th@StoreIn{\th@tarih}{#1}
      \th@StoreIn{\th@date}{#2}
      }
\newcommand*{\tarihKucuk}[2]{
      \th@StoreIn{\th@tarihKucuk}{#1}
      \th@StoreIn{\th@dateKucuk}{#2}
      }
\newcommand*{\ogrencino}[1]{\th@StoreIn{\th@ogrencino}{#1}}
\newcommand*{\tezvermetarih}[2]{
  \th@StoreIn{\th@tezvermetarih}{#1}
  \th@StoreIn{\th@submissiondate}{#2}
}
\newcommand*{\tezsavunmatarih}[2]{
  \th@StoreIn{\th@tezsavunmatarih}{#1}
  \th@StoreIn{\th@defencedate}{#2}
}

\newcommand*{\esdanismani}[2]{
   \th@StoreIn{\th@esdanisman}{#1}
   \th@StoreIn{\th@esdanismanuniv}{#2}
}

\newcommand*{\esdanismaniTR}[2]{
   \th@StoreIn{\th@esdanismanTR}{#1}
   \th@StoreIn{\th@esdanismanunivTR}{#2}
}

% ====================== INGILIZCE TURKCE TANIMLAMALAR ================================
\if@Ingilizce
  \if@Doktora
    \def\TezSeviyesi{Ph.D. THESIS}
    \def\TezSeviyesiTR{DOKTORA TEZ{\.I}}
  \else
    \def\TezSeviyesi{M.Sc. THESIS}
    \def\TezSeviyesiTR{Y\"UKSEK L{\.I}SANS TEZ{\.I}}
  \fi
  \def\th@EnstituUpper{ISTANBUL TECHNICAL UNIVERSITY \raisebox{0.4mm}{$\bigstar$} \MakeUppercase{\th@Institute}}
  \def\th@EnstituUpperTR{İSTANBUL TEKNİK ÜNİVERSİTESİ \raisebox{0.4mm}{$\bigstar$} \MakeUppercase{\th@Enstitu}}
  %\def\th@EnstituUpper{İSTANBUL TECHNICAL UNIVERSITY $\bigstar$ INSTITUTE OF SCIENCE AND TECHNOLOGY}
  \def\Baslikbir{\th@Titlebir}
  \def\Baslikiki{\th@Titleiki}
  \def\Baslikuc{\th@Titleuc}
  \def\Anabilim{\th@Department}
  \def\AnabilimBaslik{Department}
  \def\Program{\th@Programme}
  \def\ProgramBaslik{Programme}
  \def\TarihBuyuk{\th@date}
  \def\TarihKucuk{\th@dateKucuk}
  \def\VermeTarihi{\th@submissiondate}
  \def\VermeTarihiBaslik{Date of submission}
  \def\SavunmaTarihi{\th@defencedate}
  \def\SavunmaTarihiBaslik{Date of defence examination}
  \def\YoneticiBaslik{Supervisor (Chairman)}
  \def\DanismanBaslik{Thesis Advisor}
  \def\EsDanismanBaslik{Co Advisor}
  \def\JuriBaslik{Members of the Examining Committee}
  \def\EklerinBasligi{APPENDICES}
\else
  \if@Doktora
    \def\TezSeviyesi{DOKTORA TEZİ}
    \def\TezSeviyesiENG{Ph.D. THESIS} %AKC
  \else
    \def\TezSeviyesi{YÜKSEK LİSANS TEZİ}
    \def\TezSeviyesiENG{M.Sc. THESIS} %AKC
  \fi
  \def\th@EnstituUpper{İSTANBUL TEKNİK ÜNİVERSİTESİ \raisebox{0.4mm}{$\bigstar$} \MakeUppercase{\th@Enstitu}}
  \def\th@EnstituUpperENG{ISTANBUL TECHNICAL UNIVERSITY \raisebox{0.4mm}{$\bigstar$} \MakeUppercase{\th@Institute}} %AKC
  %\def\th@EnstituUpper{İSTANBUL TEKNİK ÜNİVERSİTESİ $\bigstar$ FEN BİLİMLERİ ENSTİTÜSÜ}
  \def\Baslikbir{\th@baslikbir}
  \def\Baslikiki{\th@baslikiki}
  \def\Baslikuc{\th@baslikuc}
  \def\Anabilim{\th@AnaBilimDali}
  \def\AnabilimBaslik{Anabilim Dalı}
  \def\Program{\th@Programi}
  \def\ProgramBaslik{Programı}
  \def\TarihBuyuk{\th@tarih}
  \def\TarihKucuk{\th@tarihKucuk}
  \def\VermeTarihi{\th@tezvermetarih}
  \def\VermeTarihiBaslik{Tezin Enstitüye Verildiği Tarih}
  \def\SavunmaTarihi{\th@tezsavunmatarih}
  \def\SavunmaTarihiBaslik{Tezin Savunulduğu Tarih}
  \def\YoneticiBaslik{Tez Danışmanı}
  \def\DanismanBaslik{Tez Danışmanı}
  \def\EsDanismanBaslik{Eş Danışman}
  \def\JuriBaslik{Diğer Jüri Üyeleri}
  \def\EklerinBasligi{EKLER}
\fi
%====================== BIBTEX ICIN TANIMALAMALAR ========================================
\if@Ingilizce
  \def\baglac{and}
  \def\etal{et~al.}
  \def\duzenciler{editors}
  \def\duzenci{editor}
  \def\duzenleyen{edited by}
  \def\surum{edition}
  \def\cilt{volume}
  \def\kisasayi{no.}
  \def\sayi{number}
  \def\ssayfa{pp.}
  \def\sayfa{p.}
  \def\bolum{chapter}
  \def\teknikrapor{Technical Report}
  \def\yuksektezi{Master's thesis}
  \def\doktoratezi{Ph.D. thesis}
\else
  \def\baglac{ve}
  \def\etal{ve diğerleri}
  \def\duzenciler{(düzenleyenler)}
  \def\duzenci{(düzenleyen)}
  \def\duzenleyen{düzenleyen}
  \def\surum{sürüm}
  \def\cilt{cilt}
  \def\kisasayi{sayi}
  \def\sayi{sayi}
  \def\ssayfa{s.}
  \def\sayfa{s.}
  \def\bolum{bölüm}
  \def\teknikrapor{Teknik Rapor}
  \def\yuksektezi{{{(Yüksek Lisans Tezi)}}}
  \def\doktoratezi{{ {(Doktora Tezi)}}}
\fi

\newlength{\defbaselineskip}
\setlength{\defbaselineskip}{13.8pt}  % Word'de 12 pt Times için tek satır aralığı
%%\setlinespacing --> #1 * \defbaselineskip işlemini gerçekleştiriyor
\newcommand{\setlinespacing}[1]{\setlength{\baselineskip}{#1\defbaselineskip}}         
\newcommand{\doublespacing}{\setlength{\baselineskip}{2.0\defbaselineskip}}            %%\doublespacing = 2*\defbaselineskip
\newcommand{\singlespacing}{\setlength{\baselineskip}{\defbaselineskip}}                %%\singlespacing = 1*\defbaselineskip
\newcommand{\oneandonehalf}{\setlength{\baselineskip}{1.5\defbaselineskip}}            %%\oneandonehalf = 1.5*\defbaselineskip
\newcommand{\LoFspacing}{\setlength{\baselineskip}{1.0\defbaselineskip}}               %%\LoFspacing = 1.2*\defbaselineskip 08-05-2006
\newcommand{\LoTspacing}{\setlength{\baselineskip}{1.0\defbaselineskip}}               %%\LoTspacing = 1.2*\defbaselineskip 08-05-2006
\newcommand{\ToCspacing}{\setlength{\baselineskip}{1.0\defbaselineskip}}               %%\ToCspacing = 1.2*\defbaselineskip 08-05-2006
\newcommand{\Baslikspacing}{\setlength{\baselineskip}{1.3\defbaselineskip}}            %%\Baslikspacing = 1.2*\defbaselineskip 08-05-2006


%
% Sayfa yapısı tanımlanıyor...
%

\AtBeginDocument{

        \setlength{\voffset}{0mm}
        \setlength{\hoffset}{0mm}


        \setlength{\oddsidemargin}{14.6mm}
        \setlength{\evensidemargin}{-0.4mm}     %% Sayfa Sağı = 1in(25.4 mm) + 15.6mm = 40 mm

        \setlength{\headheight}{14.5pt}         %% Sayfa Başlığı (Numarası) = 10 mm
        \setlength{\topmargin}{\dimexpr-0.4mm-\headheight\relax}       % üst kenar boşluğu 25 mm
        \setlength{\headsep}{0.0mm}             %% Sayfa Başlığı ile Sayfa Metni Arası Boşluk
        \setlength{\textheight}{247mm}%{248mm}          %% Sayfa Metni Yüksekliği (alt kenar boşluğu 25 mm)


        \setlength{\textwidth}{145mm}           %% Sayfa Metni Genişliği
        \setlength{\marginparsep}{0mm}
        \setlength{\marginparwidth}{0mm}
        \setlength{\leftmargini}{1.26cm}
        \setlength{\leftmarginii}{2.2em}
        \setlength{\leftmarginiii}{2.2em}
        \setlength{\leftmarginiv}{2.2em}
        \setlength{\leftmarginv}{2.2em}
        \setlength{\leftmarginvi}{2.2em}
        \setlength{\leftmargin}{0mm}
        \setlength{\labelsep}{.4cm}
        \setlength{\labelwidth}{1.5em}
        \setlength{\footskip}{11.6mm} % sayfa no ile metin arası boşluk (sayfa no alt kenardan 12,5 mm)


        \setlength{\topskip}{12pt}
        \setlength{\parindent}{0pt}             %% Paragrafların ilk satırlarının ne kadar içeri gireceği
        \setlength{\parskip}{12pt}       % paragraftan önce ve sonra 6 pt
        \pagestyle{fancy}
        \markright{}
        \onecolumn
        \raggedbottom
        \normalsize
        \normalfont
        \oneandonehalf
        \setcounter{tocdepth}{4}
        \setcounter{secnumdepth}{5}            %% Bütün başlıklar numaralanacak
        }

\AtEndDocument{
    \th@ozgecmispage
}

\newcommand*{\th@ChapterStyle}{\th@HdFnt\th@ChSz}
\newcommand*{\th@SectionStyle}{\th@HdFnt\th@ScSz}
\newcommand*{\th@SubSectionStyle}{\th@HdFnt\th@ScSz}
\newcommand*{\th@OtherSecHeadStyles}{\th@HdFnt\th@ScSz}

\newcommand*{\th@DoChapCenter}{}
\newcommand*{\th@ChapHead}[1]{\protect\th@ChapterStyle \protect\th@DoChapCenter #1}

\newcommand*{\chapternameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce CHAPTER\else BÖLÜM\fi\normalfont}
\newcommand*{\contentsnameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce CONTENTS\else
İÇİNDEKİLER\fi\normalfont}
\newcommand*{\listtablenameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce LIST OF TABLES\else ÇİZELGE
LİSTESİ\fi\normalfont}
\newcommand*{\listfigurenameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce LIST OF FIGURES\else ŞEKİL
LİSTESİ\fi\normalfont}
\newcommand*{\abstractnameToC}{\fontfamily{ptm}\normalsize\selectfont ABSTRACT\normalfont}
\newcommand*{\onaynameToC}{\fontfamily{ptm}\normalsize\selectfont KABUL VE ONAY\normalfont}
\newcommand*{\ozetnameToC}{\fontfamily{ptm}\normalsize\selectfont ÖZET\normalfont}
\newcommand*{\onsoznameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce PREFACE\else ÖNSÖZ\fi\normalfont}
\newcommand*{\ozgecmisnameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce CURRICULUM VITAE\else
ÖZGEÇMİŞ\fi\normalfont}
\newcommand*{\appendixnameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce APPENDICES\else EKLER\fi\normalfont}
\newcommand*{\symbolnameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce SYMBOLS\else SEMBOLLER\fi\normalfont}
\newcommand*{\bibnameToC}{%
  \fontfamily{ptm}\normalsize\selectfont
  \if@Ingilizce REFERENCES\else KAYNAKLAR\fi\normalfont
}
\newcommand*{\symbolname}{\th@ChapHead{\if@Ingilizce SYMBOLS\else SEMBOLLER\fi}}
\newcommand*{\kisaltmanameToC}{\fontfamily{ptm}\normalsize\selectfont \if@Ingilizce ABBREVIATIONS\else
KISALTMALAR\fi\normalfont}
\newcommand*{\kisaltmaname}{\th@ChapHead{\if@Ingilizce ABBREVIATIONS\else KISALTMALAR\fi}} 

\def\prefacename{\th@ChapHead{\if@Ingilizce PREFACE\else ÖNSÖZ\fi}}%
\def\refname{\th@ChapHead{\if@Ingilizce REFERENCES\else KAYNAKLAR\fi}}%
\def\abstractname{\th@ChapHead{ÖZET}}%
\def\summaryname{\th@ChapHead{ABSTRACT}}%
\def\ozgecmisname{\th@ChapHead{\if@Ingilizce CURRICULUM VITAE\else ÖZGEÇMİŞ\fi}}%
\def\bibname{\th@ChapHead{\if@Ingilizce REFERENCES\else KAYNAKLAR\fi}}%
\def\chaptername{\th@ChapHead{\if@Ingilizce CHAPTER\else BÖLÜM\fi}}%
\def\appendixname{\th@ChapHead{\if@Ingilizce APPENDIX\else EK\fi}}%
\def\contentsname{\th@ChapHead{\if@Ingilizce CONTENTS\else İÇİNDEKİLER\fi}}%
\def\listfigurename{\th@ChapHead{\if@Ingilizce LIST OF FIGURES\else ŞEKİL LİSTESİ\fi}}%
\def\listtablename{\th@ChapHead{\if@Ingilizce LIST OF TABLES\else ÇİZELGE LİSTESİ\fi}}%
\def\indexname{\th@ChapHead{\if@Ingilizce INDEX\else DİZİN\fi}}%
\def\figurename{\bf \if@Ingilizce Figure\else Şekil\fi}%
\def\tablename{\bf \if@Ingilizce Table\else Çizelge\fi}%
\def\partname{\th@ChapHead{\if@Ingilizce PART\else KISIM\fi}}%
\def\glossaryname{\th@ChapHead{\if@Ingilizce DICTIONARY\else TERİMLER SÖZLÜĞÜ\fi}}

\newcommand*{\th@DefTheChapter}{\arabic{chapter}}
\newcommand*{\th@DefTheSection}{\th@DefTheChapter.\arabic{section}}
\newcommand*{\th@DefTheSubsection}{\th@DefTheSection.\arabic{subsection}}
\newcommand*{\th@DefTheSubsubsection}{\th@DefTheSubsection.\arabic{subsubsection}}
\newcommand*{\th@DefTheSubsubsubsection}{\th@DefTheSubsubsection.\arabic{subsubsubsection}}

\renewcommand*{\thechapter}{\th@DefTheChapter}
\renewcommand*{\thesection}{\th@DefTheSection}
\renewcommand*{\thesubsection}{\th@DefTheSubsection}
\renewcommand*{\thesubsubsection}{\th@DefTheSubsubsection}
\newcommand*{\thesubsubsubsection}{\th@DefTheSubsubsubsection}

\newcommand*{\ToCLineisDotted}{\@ToCisDottedtrue}
\ToCLineisDotted

\renewcommand*\l@part[2]{%
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}%
    \vskip 0.1em \@plus\p@
    \setlength\@tempdima{1.5em}%
    \begingroup
      \parindent \z@ \rightskip \@pnumwidth
      \parfillskip -\@pnumwidth
      \leavevmode \bfseries
      #1\nobreak
       \if@ToCisDotted
       \leaders\hbox{$\m@th\hbox{.}$}
%        \mkern \@dotsep mu\hbox{.}\mkern \@dotsep
%         mu$}
       \fi
      \hfil\nobreak\hb@xt@\@pnumwidth{\hss #2}\par
      \penalty\@highpenalty
    \endgroup
  \fi
}

\renewcommand*\l@chapter[2]{%
  \ifnum \c@tocdepth >\m@ne
    \addpenalty{-\@highpenalty}%
    \vskip 1.0em \@plus\p@
    \setlength\@tempdima{1.5em}%
    \begingroup
      \parindent \z@ \rightskip \@pnumwidth
      \parfillskip -\@pnumwidth
      \leavevmode \bfseries
      #1\nobreak
       \if@ToCisDotted
       \leaders\hbox{$\m@th\hbox{.}$}
%        \mkern \@dotsep mu\hbox{.}\mkern \@dotsep
%         mu$}
       \fi
      \hfil\nobreak\hb@xt@\@pnumwidth{\hss #2}\par
      \penalty\@highpenalty
    \endgroup
  \fi}
  
\def\@tocline#1#2#3#4#5{%
  \vskip 1\p@
  \ifnum #1=\c@tocdepth \else
    \vskip \z@ \@plus.2\p@
    {\leftskip #2\relax \rightskip \@tocrmarg \parfillskip -\rightskip
     \parindent #2\relax\@afterindenttrue
     \interlinepenalty\@M
     \leavevmode
     \@tempdima #3\relax
     \advance\leftskip \@tempdima \null\nobreak\hskip -\leftskip
     {#4}\nobreak
      \if@ToCisDotted
       \leaders\hbox{$\m@th\hbox{.}$}
%        \mkern \@dotsep mu\hbox{.} \mkern\@dotsep
%         mu$}
       \fi
     \hfill
     \nobreak
     \nobreak\hb@xt@\@pnumwidth{\hss #5}
     \par}%
  \fi}

\newcommand{\specialcite}[1]{\@nameuse{b@#1}} %AKC

%%%% İÇİNDEKİLER SAYFASINDAKİ HİZALAMALAR (INDENT MİKTARLARI)
\newcommand*\l@mistix{\@tocline{1}{0mm}{0mm}}
\renewcommand*\l@section{\@tocline{1}{1.1em}{1.5em}}
\renewcommand*\l@subsection{\@tocline{2}{2.1em}{2.5em}}
\renewcommand*\l@subsubsection{\@tocline{3}{3.3em}{3.0em}}
\newcommand*\l@subsubsubsection{\@tocline{4}{4.4em}{4.9em}}
\renewcommand*\l@table{\@tocline{1}{0em}{5.5em}}
\renewcommand*\l@figure\l@table

%\newcommand*\l@mistix{\@tocline{1}{0mm}{0mm}}
%\renewcommand*\l@section{\@tocline{1}{1.1em}{1.5em}}
%\renewcommand*\l@subsection{\@tocline{2}{1.9em}{2.3em}}
%\renewcommand*\l@subsubsection{\@toclinealper{3}{3.5em}{3.9em}}
%\renewcommand*\l@table{\@tocline{1}{0em}{5.5em}}
%\renewcommand*\l@figure\l@table


\newcommand*{\th@baslikbir}{
    \ClassError{ituthesis}{*** You must specify the TITLE of your thesis! ***}
    {Use the \protect\title{} command in the preamble.}}

\newcommand*{\th@Titlebir}{
    \ClassError{ituthesis}{*** You must specify the ENGLISH TITLE of your thesis! ***}
    {Use the \protect\title{}{}{} command in the preamble.}}

\newcommand*{\th@tarih}{
    \ClassError{ituthesis}{*** You must specify the DATE of your thesis! ***}
    {Use the \protect\tarih{} command in the preamble.}}


\newcommand*{\th@TeziYoneten}{
    \ClassError{ituthesis}{*** You must specify the TEZIYONETEN of your thesis! ***}
    {Use the \protect\TeziYoneten{} command in the preamble.}}

\newcommand*{\th@isimsoyisim}{
        \ClassError{ituthesis}{*** You must specify the AUTHOR of your thesis! ***}
        {Use the \protect\author{}{} command in the \MessageBreak
                preamble. The first arg is your first name and \MessageBreak
                middle initial.  The second arg is your last name.}}
        
\newcommand{\th@abstractStash}{
    \ClassError{ituthesis}{*** You must specify an abstract! ***}
    {Use the \protect\abstractpage[]{} command in the \MessageBreak
        preamble.  If your abstract runs over a page, \MessageBreak
        use the optional argument with the word 'long'.}
}

\newcommand{\th@ozetStash}{
    \ClassError{ituthesis}{*** You must specify an ozet! ***}
    {Use the \protect\ozetpage[]{} command in the \MessageBreak
        preamble.  If your abstract runs over a page, \MessageBreak
        use the optional argument with the word 'long'.}
}

\newcommand{\th@AnaBilimDali}{
    \ClassError{ituthesis}{*** You must specify an AnaBilimDali! ***}
    {Use the \protect\anabilimdali[]{} command in the \MessageBreak
        preamble.  If your abstract runs over a page, \MessageBreak
        use the optional argument with the word 'long'.}
}

\newcommand{\th@ozgecmisStash}{
    \ClassError{ituthesis}{*** You must specify an ozgecmis ***}
    {Use the \protect\ozgecmispage[]{} command in the \MessageBreak
        preamble.  If your abstract runs over a page, \MessageBreak
        use the optional argument with the word 'long'.}
}

\newcommand{\summary}[1]{\th@StoreIn{\th@abstractStash}{#1}}
\newcommand{\ozet}[1]{\th@StoreIn{\th@ozetStash}{#1}}
\newcommand{\ozgecmis}[1]{\th@StoreIn{\th@ozgecmisStash}{#1}}
\newcommand{\onsoz}[1]{\@TesekkurVartrue\th@StoreIn{\th@tesekkurStash}{#1}}
\newcommand{\sembollistesi}[1]{\@SembolListesiVartrue\th@StoreIn{\th@symbollistStash}{#1}}
\newcommand{\kisaltmalistesi}[1]{\@KisaltmaListesiVartrue\th@StoreIn{\th@kisaltmalistStash}{#1}}

% A page break is welcome before a heading, but not directly after another heading:
% a heading must never be the last line of a page.
\newcommand{\th@HeadingBreak}{\if@nobreak\nobreak\else\goodbreak\fi}
% The space after a heading is kept when the next heading follows directly: the space after
% the first and the space before the second add up, as everywhere else in the manual.
\newcommand{\th@RemoveLastSkip}{\if@nobreak\else\removelastskip\fi}
% Space above a level-1 heading. Its first line stays where it was when headings had a
% 12 pt line pitch, level with the titles of the contents and the two lists.
\newcommand*{\th@ChapterTop}{\vspace*{\dimexpr\ChapterUstenBosluk-1.5\defbaselineskip+12pt\relax}}
\def\section{\@ifstar\unnumberedsection\numberedsection}
\def\numberedsection{\@ifnextchar[%]
  \numberedsectionwithtwoarguments\numberedsectionwithoneargument}
\def\unnumberedsection{\@ifnextchar[%]
  \unnumberedsectionwithtwoarguments\unnumberedsectionwithoneargument}
\def\numberedsectionwithoneargument#1{\numberedsectionwithtwoarguments[#1]{#1}}
\def\unnumberedsectionwithoneargument#1{\unnumberedsectionwithtwoarguments[#1]{#1}}
\def\numberedsectionwithtwoarguments[#1]#2{%
   \ifhmode\par\fi
  \th@RemoveLastSkip
  \vspace{12pt}\th@HeadingBreak %ikinci derece başlık üst boşluk
  \refstepcounter{section}%
  \addcontentsline{toc}{section}{\protect\numberline{\thesection}#1}%
  \nobreak\noindent
  \leavevmode
  \begingroup
  \th@HdFnt\th@ScSz
  \thesection\;\ 
  #2\par\nobreak
  \endgroup
  \vskip 6\p@ % ikinci derece başlık alt boşluk (12 pt + paragraf öncesi 6 pt)
  \@afterheading}
\def\unnumberedsectionwithtwoarguments[#1]#2{%
  \ifhmode\par\fi
  \removelastskip
  \vspace*{8pt}\th@HeadingBreak %ikinci derece başlık alt boşluk
  \nobreak\noindent
  \leavevmode
  \begingroup
  \bfseries
  #2\par\nobreak
  \endgroup
  \addcontentsline{toc}{section}{#1}\nobreak
  \@afterheading}
    
\def\subsection{\@ifstar\unnumberedsubsection\numberedsubsection}
\def\numberedsubsection{\@ifnextchar[%]
  \numberedsubsectionwithtwoarguments\numberedsubsectionwithoneargument}
\def\unnumberedsubsection{\@ifnextchar[%]
  \unnumberedsubsectionwithtwoarguments\unnumberedsubsectionwithoneargument}
\def\numberedsubsectionwithoneargument#1{\numberedsubsectionwithtwoarguments[#1]{#1}}
\def\unnumberedsubsectionwithoneargument#1{\unnumberedsubsectionwithtwoarguments[#1]{#1}}
\def\numberedsubsectionwithtwoarguments[#1]#2{%
  \ifhmode\par\fi
  \th@RemoveLastSkip
   \vspace{6pt}\th@HeadingBreak %üçüncü derece başlık üst boşluk
  \refstepcounter{subsection}%
  \addcontentsline{toc}{subsection}{\protect\numberline{\thesubsection}#1}%
  \nobreak\noindent
  \leavevmode
  \begingroup
  \th@HdFnt\th@ScSz
  \thesubsection\;\ 
  #2\par\nobreak
  \endgroup
  \vskip 0\p@ %üçüncü derece başlık alt boşluk
  \@afterheading}
\def\unnumberedsubsectionwithtwoarguments[#1]#2{%
  \ifhmode\par\fi
  \removelastskip
  \vspace*{6pt}\th@HeadingBreak
  \nobreak\noindent
  \leavevmode
  \begingroup
  \bfseries
  #2\par\nobreak
  \endgroup
  \addcontentsline{toc}{subsection}{#1}\nobreak
  \@afterheading}

\def\subsubsection{\@ifstar\unnumberedsubsubsection\numberedsubsubsection}
\def\subsubsubsection{\unnumberedsubsubsubsection}
\def\numberedsubsubsection{\@ifnextchar[%]
  \numberedsubsubsectionwithtwoarguments\numberedsubsubsectionwithoneargument}
\def\unnumberedsubsubsection{\@ifnextchar[%]
  \unnumberedsubsubsectionwithtwoarguments\unnumberedsubsubsectionwithoneargument}
\def\unnumberedsubsubsubsection{\@ifnextchar[%]
  \unnumberedsubsubsubsectionwithtwoarguments\unnumberedsubsubsubsectionwithoneargument}

\def\numberedsubsubsectionwithoneargument#1{\numberedsubsubsectionwithtwoarguments[#1]{#1}}
\def\unnumberedsubsubsectionwithoneargument#1{\unnumberedsubsubsectionwithtwoarguments[#1]{#1}}

\def\unnumberedsubsubsubsectionwithoneargument#1{\unnumberedsubsubsubsectionwithtwoarguments[#1]{#1}}

\def\numberedsubsubsectionwithtwoarguments[#1]#2{%
  \ifhmode\par\fi
  \th@RemoveLastSkip
   \vspace{6pt}\th@HeadingBreak %dördüncü derece başlık üst boşluk
  \refstepcounter{subsubsection}%
  \addcontentsline{toc}{subsubsection}{\protect\numberline{\thesubsubsection}#1}%
  \nobreak\noindent
  \leavevmode
  \begingroup
  \th@HdFnt\th@ScSz
  \thesubsubsection\;\ 
  #2\par\nobreak
  \endgroup
  \vskip 0\p@ %dördüncü derece başlık alt boşluk
  \@afterheading}
\def\unnumberedsubsubsectionwithtwoarguments[#1]#2{%
  \ifhmode\par\fi
  \removelastskip
  \vspace*{6pt}\th@HeadingBreak
  \nobreak\noindent
  \leavevmode
  \begingroup
  \bfseries
  #2\par\nobreak
  \endgroup
  \addcontentsline{toc}{subsubsection}{#1}\nobreak
  \@afterheading}

\def\unnumberedsubsubsubsectionwithtwoarguments[#1]#2{%
  \ifhmode\par\fi
  \th@RemoveLastSkip
  \vspace{0pt}\th@HeadingBreak
  \nobreak\noindent
  \leavevmode
  \begingroup
  \bfseries
  #2\par\nobreak
  \endgroup
  \vskip -6\p@ % beşinci derece başlık içindekiler listesinde yer almaz
  \@afterheading}
 
\def\@part[#1]#2{\ifnum \c@secnumdepth >\m@ne
                 \refstepcounter{part}%
                 \addcontentsline{toc}{part}{\thepart\protect\hspace{1em}#1}%
                 \addcontentsline{toc}{part}{#1}%
    \else
       \relax  
    \fi
    \markboth{}{}%
    {\centering
     \interlinepenalty \@M
     \normalfont
     \ifnum \c@secnumdepth >-2\relax
       \huge\bfseries \partname\nobreakspace\thepart
       \par
       \vskip 20\p@
     \fi
     \Huge \bfseries #2\par}%
    \@endpart}

\newif\if@appendix\@appendixfalse

\renewcommand\chapter{  
                      \global\@topnum\z@
                      \@afterindentfalse
                      \secdef\@chapter\@schapter}

%%EK BÖLÜMÜNDE BÖLÜM NUMARASI OLMASIN DİYE
\newcommand{\eklerkapak}{\global\@topnum\z@
                      \@afterindentfalse
                      \secdef\@eklerkapak\@schapter}

\def\@chapter[#1]#2{\if@appendix\ifnum\c@chapter>\z@\clearpage\fi\else\BolumSagdaKalsinNolu\fi
                    \ifnum \c@secnumdepth >\m@ne
                         \refstepcounter{chapter}%
                          \addtocontents{toc}{\protect\addvspace{0\p@}}
                          %\addtocontents{toc}{\protect\addvspace{0\p@}}%
                          \if@appendix
	                      \addtocontents{toc}{\protect\addvspace{0\p@}}
                              \addcontentsline{toc}{section}{\protect #1}										
% \relax
								  \else
                              \addcontentsline{toc}{chapter}{\thechapter. \protect \bf{#1}}
								  \fi
                    \else
                      \relax
                    \fi
                    \chaptermark{#1}%
                    %LoT ve LoF da bölümler arası geçişde bir boşluk bırakılacaksa...
                    %\addtocontents{lof}{\protect\addvspace{10\p@}}%
                    %\addtocontents{lot}{\protect\addvspace{10\p@}}%
                    \if@twocolumn
                      \@topnewpage[\@makechapterhead{#2}]%
                    \else
                      \@makechapterhead{#2}%
                      \@afterheading
                    \fi
                    }

%%EK BÖLÜMÜNDE BÖLÜM NUMARASI OLMASIN DİYE
\def\@eklerkapak[#1]#2{\BolumSagdaKalsinNolu
                    \ifnum \c@secnumdepth >\m@ne
                         \refstepcounter{chapter}%
                          \addtocontents{toc}{\protect\addvspace{0\p@}}
                          %\addtocontents{toc}{\protect\addvspace{0\p@}}%
                          \if@appendix
										\relax
								  \else
										\addcontentsline{toc}{chapter}{\protect \bf{\EklerinBasligi}}
								  \fi
                    \else
                      \relax
                    \fi
                    \chaptermark{\EklerinBasligi}%
                    %LoT ve LoF da bölümler arası geçişde bir boşluk bırakılacaksa...
                    %\addtocontents{lof}{\protect\addvspace{10\p@}}%
                    %\addtocontents{lot}{\protect\addvspace{10\p@}}%
                   \if@twocolumn
                     \@topnewpage[\@makechapterheadEK{\EklerinBasligi}]%
                   \else
                     \@makechapterheadEK{\EklerinBasligi}%
                     \@afterheading
                   \fi
}

\def\@makechapterhead#1{
    \if@appendix\ifnum\c@chapter>\@ne\else\vspace{24\p@}\fi\else\th@ChapterTop\fi% ekler ikinci derece başlık gibi
%		\addcontentsline{toc}{section}{\protect #1}
    {\parindent \z@ \parskip \z@ \raggedright
    \normalfont
    \ifnum \c@secnumdepth >\m@ne
     \if@appendix 
%      \th@HdFnt\th@ScSz \if@Ingilizce APPENDIX \else EK \fi \thechapter\;: #1
       \th@HdFnt\th@ScSz #1\par\nobreak\vskip 6\p@
%        \unnumberedsectionwithoneargument{#1}
%       \addcontentsline{toc}{subsection}{#1}
     \else
           \th@HdFnt\th@ScSz \thechapter. \;#1 
        \par\nobreak
        \vskip 12\p@ %birinci derece başlık alt boşluk
    \fi\fi
    \interlinepenalty\@M
    \th@HdFnt\th@ScSz \par\nobreak
    %\vskip 20\p@
  }}

%%EK BÖLÜMÜNDE BÖLÜM NUMARASI OLMASIN DİYE
\def\@makechapterheadEK#1{
    \th@ChapterTop
    {\parindent \z@ \parskip \z@ \raggedright
    \normalfont
    \ifnum \c@secnumdepth >\m@ne
         \th@HdFnt\th@ScSz #1
     \fi
    \interlinepenalty\@M
    \th@HdFnt\th@ScSz \par\nobreak
    %\vskip 20\p@
  }}


% numarasız birinci derece başlıklar (önsöz, listeler, kaynaklar, özgeçmiş) bölüm başlıklarıyla aynı konumda
\def\@makeschapterhead#1{%
    \th@ChapterTop
    {\parindent \z@ \parskip \z@ \raggedright \normalfont
    \interlinepenalty\@M
    \th@HdFnt\th@ScSz #1\par\nobreak
    \vskip 12\p@ %birinci derece başlık alt boşluk
  }}
\newcommand*{\th@SatirVarsa}[1]{\ifthenelse{\equal{#1}{}}{}{\\#1}}
\newcommand*{\th@AltVarsa}[1]{\ifthenelse{\equal{#1}{}}{}{: #1}}% subtitle in an abstract title

\def\@schapter#1{\BolumSagdaKalsinNolu
    \@makeschapterhead{#1}
    \@afterheading
    }


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% KAPAK SAYFALARI
% Ölçüler Enstitü kapak şablonundan alınmıştır (Kapak ölçüleri, kırmızı etiket).
% Tümü sayfanın üst kenarından ölçülür; bloklar 145 mm genişliğinde ve sayfaya ortalıdır:
%   Üniversite adı (üst)  30 mm   | Logo (üst) 55 mm, 30 mm x 40 mm
%   Tez adı (alt)        130 mm   | Yazar / danışman bloğu (üst) 140 mm
%   Tez türü (üst)       190 mm   | Enstitü bloğu (üst) 240 mm
% Yazı tipi: Times 14 pt (üniversite, tez adı, yazar), 12 pt (diğerleri), tek satır aralığı.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand*{\th@KapakLogo}{fig/itulogo}
\newcommand*{\kapaklogo}[1]{\renewcommand*{\th@KapakLogo}{#1}}
% İngilizce iç kapaktaki derece adı (ör. Master of Arts için \degreeENG{Master of Arts})
\newcommand*{\th@DegreeENG}{\if@Doktora Doctor of Philosophy\else Master of Science\fi}
\newcommand*{\degreeENG}[1]{\renewcommand*{\th@DegreeENG}{#1}}

% #1'i, adı #2 olan makronun değerine eşitler; o makro tanımlı değilse boş bırakır
\newcommand*{\th@KLet}[2]{\@ifundefined{#2}{\let#1\@empty}{\expandafter\let\expandafter#1\csname#2\endcsname}}
% #1 boş değilse #2'yi yazar
\newcommand*{\th@KDolu}[2]{\ifx#1\@empty\else#2\fi}
% Word'deki satır kutusuyla aynı yükseklik/derinlik (Times: 0.891em / 0.216em),
% böylece blokların üst/alt kenarı yazının satır kutusuna denk gelir
\newcommand*{\th@KStrut}{\rule[-0.216em]{0pt}{1.107em}}
\newcommand*{\th@KOndort}{\fontsize{14}{16.1}\selectfont}
\newcommand*{\th@KOniki}{\fontsize{12}{13.8}\selectfont}
% \th@KBlok{dikey referans: 0 = üst, 1 = alt}{sayfa üstünden mm}{içerik}
% Horizontal centre of the cover blocks, in mm from the left page edge: the page centre
% on the outer cover, the column centre (margins 4 cm and 2.5 cm) on the inner covers.
\newcommand*{\th@KMerkez}{105}
\newcommand{\th@KBlok}[3]{%
  \begin{textblock}{145}[0.5,#1](\th@KMerkez,#2)\centering\fontfamily{ptm}\selectfont#3\end{textblock}}

% Dil verileri: \th@KVeri{tr} veya \th@KVeri{en}
\newcommand*{\th@KVeri}[1]{%
  \ifnum\pdfstrcmp{#1}{tr}=0
    \def\th@K@Univ{İSTANBUL TEKNİK ÜNİVERSİTESİ}%
    \th@KLet\th@K@BaslikA{th@baslikbir} \th@KLet\th@K@BaslikB{th@baslikiki} \th@KLet\th@K@BaslikC{th@baslikuc}
    \th@KLet\th@K@AltBaslik{th@altbaslikKapak}
    \th@KLet\th@K@Danisman{\th@KAdvTR} \th@KLet\th@K@EsDanisman{\th@KCoTR}
    \def\th@K@Yazar{Yazar}\def\th@K@DanismanEt{Danışman}\def\th@K@EsDanismanEt{Eş Danışman}%
    \def\th@K@Tur{\if@Doktora DOKTORA TEZİ\else YÜKSEK LİSANS TEZİ\fi}%
    \def\th@K@Amac{\if@Doktora Doktora\else Yüksek lisans\fi\ derecesi gerekliliklerinin kısmen\\
                   yerine getirilmesi amacıyla sunulmuştur}%
    \th@KLet\th@K@Enstitu{th@Enstitu} \th@KLet\th@K@Anabilim{th@AnaBilimDali} \th@KLet\th@K@Program{th@Programi}
    \def\th@K@NoEt{Öğrenci Numarası}\th@KLet\th@K@Tarih{th@tarihKucuk}
  \else
    \def\th@K@Univ{ISTANBUL TECHNICAL UNIVERSITY}%
    \th@KLet\th@K@BaslikA{th@Titlebir} \th@KLet\th@K@BaslikB{th@Titleiki} \th@KLet\th@K@BaslikC{th@Titleuc}
    \th@KLet\th@K@AltBaslik{th@SubtitleCover}
    \th@KLet\th@K@Danisman{\th@KAdvEN} \th@KLet\th@K@EsDanisman{\th@KCoEN}
    \def\th@K@Yazar{Author}\def\th@K@DanismanEt{Advisor}\def\th@K@EsDanismanEt{Co-Advisor}%
    \def\th@K@Tur{\if@Doktora DOCTORAL DISSERTATION\else MASTER'S THESIS\fi}%
    \def\th@K@Amac{Submitted in partial fulfillment of the requirements\\
                   for the degree of \th@DegreeENG}%
    \th@KLet\th@K@Enstitu{th@Institute} \th@KLet\th@K@Anabilim{th@Department} \th@KLet\th@K@Program{th@Programme}
    \th@KLet\th@K@EnstituIki{th@Instituteiki}
    \th@KDolu\th@K@EnstituIki{\edef\th@K@Enstitu{\unexpanded\expandafter{\th@K@Enstitu}
                                                \unexpanded\expandafter{\th@K@EnstituIki}}}%
    \def\th@K@NoEt{Student Number}\th@KLet\th@K@Tarih{th@dateKucuk}
  \fi}

% Dış ve iç kapakta ortak olan kısımlar: üniversite adı, logo, tez adı
\newcommand*{\th@KUst}{%
  \th@KBlok{0}{30}{\th@KOndort\bfseries\th@KStrut\th@K@Univ}%
  \begin{textblock}{30}[0.5,0](\th@KMerkez,55)%
    \includegraphics[width=30mm,height=40mm]{\th@KapakLogo}%
  \end{textblock}%
  \th@KBlok{1}{130}{\th@KOndort\bfseries
    \th@KStrut\th@K@BaslikA
    \th@KDolu\th@K@BaslikB{\\\th@KStrut\th@K@BaslikB}%
    \th@KDolu\th@K@BaslikC{\\\th@KStrut\th@K@BaslikC}%
    \th@KDolu\th@K@AltBaslik{\\\mdseries\th@KStrut\th@K@AltBaslik}\par\kern0pt}}% kern: alt kenar = son satırın alt sınırı

% \th@KapakDis{tr|en}: dış kapak
\newcommand*{\th@KapakDis}[1]{%
  \BolumSagdaKalsin
  \thispagestyle{empty}%
  \begingroup
  \TPHorizModule=1mm\TPVertModule=1mm
  \textblockorigin{0pt}{-\voffset}% konumlar \voffset'ten bağımsız, sayfa kenarından ölçülür
  \th@KVeri{#1}%
  \th@KUst
  \th@KBlok{0}{140}{\th@KOndort\th@KStrut\th@isimsoyisim}%
  \th@KBlok{0}{190}{\th@KOniki\th@KStrut\th@K@Tur}%
  \th@KBlok{0}{240}{\th@KOniki
    \th@KStrut\th@K@Enstitu\\\th@KStrut\th@K@Anabilim\\\th@KStrut\th@K@Program\\
    \th@KStrut\\\th@KStrut\th@K@Tarih}%
  \endgroup
  \null}

% \th@KapakIc{tr|en}: iç kapak
\newcommand*{\th@KapakIc}[1]{%
  \BolumSagdaKalsin
  \thispagestyle{empty}%
  \begingroup
  \def\th@KMerkez{112.5}% centred within the column (manual, section 2.7.1.2)
  \TPHorizModule=1mm\TPVertModule=1mm
  \textblockorigin{0pt}{-\voffset}% konumlar \voffset'ten bağımsız, sayfa kenarından ölçülür
  \th@KVeri{#1}%
  \th@KUst
  \th@KBlok{0}{140}{\th@KOndort
    \th@KStrut\th@K@Yazar: \th@isimsoyisim\\
    \th@KStrut\th@K@DanismanEt: \th@K@Danisman
    \th@KDolu\th@K@EsDanisman{\\\th@KStrut\th@K@EsDanismanEt: \th@K@EsDanisman}}%
  \th@KBlok{0}{190}{\th@KOniki
    \th@KStrut\th@K@Tur\\\th@KStrut\th@K@Amac}%
  \th@KBlok{0}{240}{\th@KOniki
    \th@KStrut\th@K@Enstitu\\\th@KStrut\th@K@Anabilim\\\th@KStrut\th@K@Program\\
    \th@KStrut\th@K@NoEt: \th@ogrencino\\\th@KStrut\th@K@Tarih}%
  \endgroup
  \null}

\newcommand*{\th@DisKapak}{\th@KapakDis{\if@Ingilizce en\else tr\fi}}
\newcommand*{\th@IcKapak}{\th@KapakIc{\if@Ingilizce en\else tr\fi}}
\newcommand*{\th@IcKapakTurkce}{\th@KapakIc{tr}}
\newcommand*{\th@IcKapakIngilizce}{\th@KapakIc{en}}
% Danışman / eş danışman bilgisinin tutulduğu makro adları (TR ve EN)
\newcommand*{\th@KAdvTR}{th@TezYoneticisiTR}\newcommand*{\th@KAdvEN}{th@TezYoneticisi}
\newcommand*{\th@KCoTR}{th@esdanismanTR}\newcommand*{\th@KCoEN}{th@esdanisman}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
\newcommand*{\th@IthafSayfasi}{
      \BolumSagdaKalsin
      \thispagestyle{empty}
      %\thispagestyle{empty} %AKC
    % vertically centred on the page (manual, section 3.2)
    \vspace*{\dimexpr-\topskip\relax}\vspace*{\fill}\nointerlineskip
    {\parskip\z@\raggedleft\singlespacing\bfseries\itshape \th@Ithaf\par}
    \vspace*{\fill}
    \newpage \thispagestyle{empty} \ \newpage
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
% Onay ve akademik dürüstlük sayfaları (Enstitü şablonundaki konumlar):
% metin sayfa üstünden 50 mm'de başlar; imza çizelgesi sütunları 41 / 70 / 34 mm
\newcommand*{\th@Dil}[2]{\if@Ingilizce#2\else#1\fi}
\newcommand*{\th@OnayBaslik}{\Baslikbir\ifthenelse{\equal{\Baslikiki}{}}{}{ \Baslikiki}\ifthenelse{\equal{\Baslikuc}{}}{}{ \Baslikuc}}
% onay sayfasındaki cümle içinde yer alan tez adı (ör. \onaybaslik{Tez Başlığı: Alt Başlık})
\newcommand*{\onaybaslik}[1]{\renewcommand*{\th@OnayBaslik}{#1}}
% sayfanın ilk öğesi olarak kullanılır: sonraki satırın üst kenarı sayfa üstünden #1 uzaklıkta olur
\newcommand*{\th@SayfaUstunden}[1]{\vspace*{\dimexpr#1-25mm-\topskip\relax}}
% \th@ImzaSatiri{etiket}{ad}{kurum}{satır yüksekliği}{imza çizgisi: 1/0}
\newcommand{\th@ImzaSatiri}[5]{%
  \vbox to #4{\hbox{%
    \parbox[t]{41mm}{\raggedright\leavevmode#1}%
    \parbox[t]{70mm}{\raggedright\leavevmode#2\ifx\relax#3\relax\else\\#3\fi}%
    \parbox[t]{34mm}{\leavevmode\ifnum#5=1 \underline{\hspace{32mm}}\fi}}\vss}}
\newcommand*{\th@JuriSatiri}[3]{\ifthenelse{\equal{#2}{}}{}{\th@ImzaSatiri{#1}{#2}{#3}{20mm}{1}}}
\newcommand*{\th@InstituteTam}{\th@Institute\@ifundefined{th@Instituteiki}{}{\ifx\th@Instituteiki\@empty\else\ \th@Instituteiki\fi}}
\newcommand{\th@onaypage}{
    \BolumSagdaKalsin
    \thispagestyle{empty}
    \begingroup
    \singlespacing\setlength{\parskip}{0pt}\setlength{\lineskip}{0pt}\sloppy
    \th@SayfaUstunden{50mm}%
    \vbox to 40mm{%
      \if@Ingilizce
      \th@isimsoyisim, a \if@Doktora doctoral\else master's\fi\ student at Istanbul Technical University
      \th@InstituteTam, student number \th@ogrencino, having fulfilled all the requirements set forth
      in the relevant regulations, has successfully defended the \if@Doktora dissertation\else thesis\fi\
      titled \textit{\th@OnayBaslik} before the jury whose signatures appear below; the
      \if@Doktora dissertation\else thesis\fi\ has been found to meet the required standards in terms of
      scope and quality for a \if@Doktora doctoral\else master's\fi\ degree.
      \else
      İstanbul Teknik Üniversitesi \th@Enstitu nün \th@ogrencino\ numaralı
      \if@Doktora doktora\else yüksek lisans\fi\ öğrencisi \th@isimsoyisim, ilgili yönetmeliklerde
      belirtilen tüm şartları yerine getirdikten sonra hazırladığı \textit{\th@OnayBaslik} başlıklı
      tezini, aşağıda imzaları bulunan jüri önünde başarıyla savunmuş; tez, kapsam ve nitelik
      bakımından \if@Doktora doktora\else yüksek lisans\fi\ derecesi için yeterli bulunmuştur.
      \fi
      \par\vfil}
    % The signature rows start 9 cm from the top. The box keeps the date line at 25 cm
    % when there are fewer than seven rows (manual, section 2.8).
    \vbox to 160mm{%
    \th@ImzaSatiri{\th@Dil{Danışman:}{Advisor:}}{\th@TezYoneticisi}{\th@TezYoneticisiUniv}{20mm}{1}
    \th@JuriSatiri{\th@Dil{Eş Danışman:}{Co-Advisor:}}{\th@esdanisman}{\th@esdanismanuniv}
    \th@ImzaSatiri{\th@Dil{Jüri Üyeleri:}{Jury Members:}}{\th@juribir}{\th@juribiruniv}{20mm}{1}
    \th@JuriSatiri{}{\th@juriiki}{\th@juriikiuniv}
    \th@JuriSatiri{}{\th@juriuc}{\th@juriucuniv}
    \th@JuriSatiri{}{\th@juridort}{\th@juridortuniv}
    \th@JuriSatiri{}{\th@juribes}{\th@juribesuniv}
    \vss}
    \th@ImzaSatiri{\th@Dil{Savunma Tarihi:}{Date of Defense:}}{\th@Dil{\th@tezsavunmatarih}{\th@defencedate}}{}{20mm}{0}
    \endgroup
   }
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\th@AkademikDurustluk}{
    \BolumSagdaKalsin
    \thispagestyle{empty}
    \begingroup
    \singlespacing\setlength{\parskip}{0pt}\setlength{\lineskip}{0pt}\sloppy
    \th@SayfaUstunden{50mm}%
    \vbox to 35mm{%
      \if@Ingilizce
      I declare that all data and information in this \if@Doktora dissertation\else thesis\fi\ have been
      obtained and presented in accordance with the principles of academic integrity and ethical
      conduct. Furthermore, in accordance with said principles, I declare that the entire intellectual
      content of the manuscript is my own original work, except in cases where contributions from
      other individuals, institutions, or Generative AI tools are explicitly stated.
      \else
      Bu tezde yer alan tüm veri ve bilgilerin akademik dürüstlük ve etik davranış ilkeleri
      doğrultusunda elde edildiğini ve sunulduğunu beyan ederim. Ayrıca, söz konusu ilkeler gereğince,
      başka kişi, kurum veya Üretken Yapay Zekâ araçlarının katkılarının açıkça belirtildiği durumlar
      haricinde, tezin entelektüel içeriğinin tamamının tarafıma ait özgün bir çalışma niteliği
      taşıdığını da beyan ederim.
      \fi
      \par\vfil}
    \th@ImzaSatiri{\th@Dil{Yazar:}{Author:}}{\th@isimsoyisim}{}{20mm}{1}
    \vspace{65mm}
    \vbox to 25mm{%
      \if@Ingilizce
      I hereby declare that I have fulfilled my advisory responsibilities regarding the monitoring and
      guidance of the research and writing process of this \if@Doktora dissertation\else thesis\fi\ in
      accordance with the principles of academic integrity and ethical conduct.
      \else
      Bu \if@Doktora doktora\else yüksek lisans\fi\ tezinin araştırma ve yazım sürecinin izlenmesi ve
      yönlendirilmesi konusundaki danışmanlık sorumluluklarımı akademik dürüstlük ve etik davranış
      ilkeleri doğrultusunda yerine getirdiğimi beyan ederim.
      \fi
      \par\vfil}
    \th@ImzaSatiri{\th@Dil{Danışman:}{Advisor:}}{\th@TezYoneticisi}{}{15mm}{1}
    \th@JuriSatiri{\th@Dil{Eş Danışman:}{Co-Advisor:}}{\th@esdanisman}{}
    \endgroup
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\th@Onsoz}{
     \BolumSagdaKalsinNolu
     \addtocontents{toc}{\protect\addvspace{0\p@}} %AKC
     \addcontentsline{toc}{chapter}{\bf{\protect\onsoznameToC}}%AKC
     \singlespacing
     \hyphenpenalty=5000
     \@makeschapterhead{\prefacename}
    \sloppy
    \th@tesekkurStash   % the actual tesekkur
    \par
    \noindent\hspace*{\fill}\th@isimsoyisim\par % author name aligned to the right (manual, section 3.3)
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\th@ozetpage}{
     \BolumSagdaKalsinNolu
     \addtocontents{toc}{\protect\addvspace{0\p@}} %AKC
     \addcontentsline{toc}{chapter}{\bf{\protect\ozetnameToC}} %AKC
     \vspace*{\ChapterUstenBosluk}
     {\parskip\z@\centering\th@titleFtSz\singlespacing\lineskiplimit-\maxdimen \th@baslikbir\th@SatirVarsa{\th@baslikiki}\th@SatirVarsa{\th@baslikuc}\th@AltVarsa{\th@altbaslikOzet}\par}
     \vspace{36pt}  % tez adından sonra 18 pt, başlıktan önce 18 pt (the heading line itself is 1.5-line spaced)
     {\parskip\z@\centering\th@titleFtSz \abstractname\par}
     \vspace{12pt}  % başlıktan sonra 18 pt, paragraftan önce 6 pt
%     \begin{list}{}{\setlength{\leftmargin}{0cm}\setlength{\rightmargin}{0cm}}
%     \item[]
%     \th@ChapterStyle \th@baslikbir\ \th@baslikiki\ \th@baslikuc  \\
%     \vspace*{10pt}\\
%     \th@ChapterStyle \abstractname\ \\
%     \end{list}
     \singlespacing
     \sloppy
     \begingroup\th@HeceTR \th@ozetStash\par\endgroup   % the actual ozet, hyphenated as Turkish
     }
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%    
\newcommand{\th@Summarypage}{
     \BolumSagdaKalsinNolu
     \addtocontents{toc}{\protect\addvspace{0\p@}} %AKC
     \addcontentsline{toc}{chapter}{\bf{\protect\abstractnameToC}} %AKC
     \vspace*{\ChapterUstenBosluk}
     {\parskip\z@\centering\th@titleFtSz\singlespacing\lineskiplimit-\maxdimen \th@Titlebir\th@SatirVarsa{\th@Titleiki}\th@SatirVarsa{\th@Titleuc}\th@AltVarsa{\th@SubtitleAbs}\par}
     \vspace{36pt}  % tez adından sonra 18 pt, başlıktan önce 18 pt (the heading line itself is 1.5-line spaced)
     {\parskip\z@\centering\th@titleFtSz \summaryname\par}
     \vspace{12pt}  % başlıktan sonra 18 pt, paragraftan önce 6 pt
     \singlespacing
     \sloppy
     \begingroup\th@HeceEN \th@abstractStash\par\endgroup   % the actual abstract, hyphenated as English
     }
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%\newcommand{\th@ozgecmispage}{
%     \BolumSagdaKalsinNolu
%     \vspace*{\UstenBosluk}
%     \begin{list}{}{\setlength{\leftmargin}{0cm}\setlength{\rightmargin}{0cm}}
%     \item[]
%     \th@ChapterStyle\ozgecmisname\\
%     \end{list}
%	  \singlespacing
%     \vspace*{-2mm}
%     \sloppy
%     \th@ozgecmisStash   % the actual ozgecmis
%          \addtocontents{toc}{\protect\addvspace{0\p@}}
%    \addcontentsline{toc}{chapter}{\bf{\protect\ozgecmisnameToC}}%
%}


\newcommand{\th@ozgecmispage}{
    \clearpage % Yeni bir sayfa başlat
    \setcounter{page}{\value{page}} % Sayfa numarasını önceki sayfaya devam ettir
    \phantomsection % Başlık sayfası için doğru sayfa numarasını almak
    \BolumSagdaKalsinNolu % Başlık stilini uygula
    \chapter*{\ozgecmisname} % Başlık (numarasız)
    
    \addtocontents{toc}{\protect\addvspace{0\p@}} % ToC'ye boşluk ekle
    \addcontentsline{toc}{chapter}{\bf{\protect\ozgecmisnameToC}}
    % Başlık sayfasını ToC'ye ekle
    \@mkboth{\MakeUppercase\ozgecmisname}{\MakeUppercase\ozgecmisname} % Sayfa başlıklarını ekle
    \singlespacing % Tek aralıklı yazı
    \sloppy % Satır sonu düzeni
    \th@ozgecmisStash % İçeriği buraya yerleştir
}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% \renewcommand\tableofcontents{
%          \vspace*{\ChapterUstenBosluk}
%              {\chapter*{\contentsname}\addcontentsline{toc}{chapter}{\bf{\protect\contentsnameToC}}% AKC
%     \vspace*{-20pt}
%     \hfill\vspace*{0.5truecm}{\bf\underline{\if@Ingilizce Page\else Sayfa\fi}}}

%     \let\orig@numberline\numberline
%     \@mkboth{\MakeUppercase\listtablename}{\MakeUppercase\listtablename}
%     \newlength{\th@oldparskip}
%     \setlength{\th@oldparskip}{\parskip}
%     \setlength{\parskip}{\ToCparskip}
%     \@starttoc{toc}
%     \setlength{\parskip}{\th@oldparskip}
%     }
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%  
\newcommand\kisaltmalist{
    \chapter*{\kisaltmaname\@mkboth{\MakeUppercase\kisaltmaname}{\MakeUppercase\kisaltmaname}}
    \addtocontents{toc}{\protect\addvspace{0\p@}} %AKC
    \addcontentsline{toc}{chapter}{\bf{\protect\kisaltmanameToC}} %AKC
    {\singlespacing\setlength{\parskip}{0pt}\th@kisaltmalistStash\par}}
    
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%  
\newcommand\symbollist{
    \chapter*{\symbolname\@mkboth{\MakeUppercase\symbolname}{\MakeUppercase\symbolname}}
    \addtocontents{toc}{\protect\addvspace{0\p@}} %AKC
    \addcontentsline{toc}{chapter}{\bf{\protect\symbolnameToC}} %AKC
    {\singlespacing\setlength{\parskip}{0pt}\th@symbollistStash\par}
    }
% Blok alıntı: soldan 1,25 cm içeride; same distance to the text as between two paragraphs
\renewenvironment{quote}{\list{}{\leftmargin 1.25cm\rightmargin\z@\topsep\z@\partopsep\z@\parsep 12\p@}\item\relax}{\endlist}
% Özgeçmiş: \cvbaslik{ÖĞRENİM GEÇMİŞİ}, \cvogrenim{Lisans}{Mezuniyet yılı, ...}, \cvyayin{kaynak girdisi}
\newcommand{\cvbaslik}[1]{\par\vspace{12\p@}\noindent\textbf{#1}\par\nobreak}
\newcommand{\cvogrenim}[2]{\par\noindent\hangindent 30mm\hangafter\@ne\makebox[30mm][l]{\textbf{#1}}\textbf{:} #2\par}
\newcommand{\cvyayin}[1]{\par\noindent\hangindent 12.5mm\hangafter\@ne #1\par}
% Kısaltma ve sembol listesi girdisi: \kisaltma{AIC}{Akaike information criterion}
% Term in bold, then a bold colon in a column 25 mm from the margin, then the definition;
% continuation lines start at the colon column (manual, section 3.5)
\newlength{\th@ListeEtiket}\setlength{\th@ListeEtiket}{25mm}
\newcommand{\kisaltma}[2]{\par\noindent\hangindent\th@ListeEtiket\hangafter\@ne
  \sbox\z@{\textbf{#1}\ }\ifdim\wd\z@<\th@ListeEtiket\makebox[\th@ListeEtiket][l]{\textbf{#1}}\else\usebox\z@\fi
  \textbf{:}\ #2\par}
\let\sembol\kisaltma
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% APPENDIX command

\newcommand{\eklerbolum}[1]{\par
    \setcounter{chapter}{#1}%
    \setcounter{section}{0}%
	 \renewcommand{\theequation}{\thechapter.\arabic{equation}}% letter of the appendix, period, number (manual, section 2.6.3)
	 \setcounter{equation}{0}
    %\renewcommand\@chapapp{\appendixname}%
    \renewcommand\thechapter{\@Alph\c@chapter}
              %\addtocontents{toc}{\protect\addvspace{0\p@}}
%    \addcontentsline{toc}{chapter}{\bf{\protect\appendixnameToC}}
    \global \@appendixtrue
    \singlespacing % appendix text: single line spacing, 6 pt before and after a paragraph (manual, section 3.11)
    }
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\renewcommand{\@biblabel}[1]{#1}
\renewenvironment{thebibliography}[1]{%\singlespacing
     \chapter*{\bibname}%
     \singlespacing\th@HeceEN
     \addtocontents{toc}{\protect\addvspace{0\p@}}
     \addcontentsline{toc}{chapter}{\bf{\protect\bibnameToC}}
     \@mkboth{\MakeUppercase\bibname}{\MakeUppercase\bibname}%
     \list{\@biblabel{[\@arabic\c@enumiv]}}%
           {% number left-aligned at the margin, text one tab (12.5 mm) in (manual, section 3.10.2.3)
            \leftmargin 12.5mm \labelwidth\leftmargin \labelsep\z@ \itemindent\z@
            \def\makelabel##1{##1\hfil}%
            \itemsep 12\p@ \parsep\z@ % kaynaklar arasında 12 pt (önce ve sonra 6 pt)
  %         \setlength{\listparindent}{-20mm}%
            \@openbib@code
            \usecounter{enumiv}%
            \let\p@enumiv\@empty
            \renewcommand\theenumiv{\@arabic\c@enumiv}}%
      \sloppy
      \interlinepenalty\@M % an entry is never split across two pages
      \clubpenalty4000
      \@clubpenalty \clubpenalty
      \widowpenalty4000%
      \sfcode`\.\@m}
     {\def\@noitemerr
       {\@latex@warning{Empty `thebibliography' environment}}%
      \endlist}
\let\th@NumBib\thebibliography \let\th@endNumBib\endthebibliography
      
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% APA kaynakça (natbib uyumlu apacite paketi yüklendiğinde): Enstitü biçimi ve Türkçe ifadeler
\let\th@bibname\bibname
\newcommand*{\th@APAAyar}{%
  \let\bibname\th@bibname
  \renewcommand{\bibliographyprenote}{\singlespacing\th@HeceEN\interlinepenalty\@M % an entry is never split across two pages
    \addcontentsline{toc}{chapter}{\bf{\protect\bibnameToC}}}%
  \setlength{\bibleftmargin}{12.5mm}\setlength{\bibindent}{-12.5mm}% 1,25 cm asılı girinti
  \setlength{\bibitemsep}{12pt}\setlength{\bibparsep}{0pt}%        önce ve sonra 6 pt
  \@ifpackageloaded{natbib}{\setlength{\bibsep}{12pt}\setlength{\bibhang}{12.5mm}}{}% natbibapa: natbib listesi
  \renewcommand{\BRetrievedFrom}{}\renewcommand{\BRetrieved}[1]{}%  APA 7: yalnızca URL
  \renewcommand{\doiprefix}{https://doi.org/\ignorespaces}%
  \Urlmuskip=0mu plus 1mu% uzun URL'ler satır sonunda daha rahat bölünür
  \urlstyle{APACsame}\g@addto@macro\UrlBreaks{\th@UrlHarfleri}%
  % APA 7 (manual, section 3.10; the apacite package follows APA 6): "et al." from the first
  % citation of a work with three or more authors; "&" also in a citation in the running text;
  % no place of publication; a thesis as "Title [Doctoral dissertation, University]"
  \@ifpackageloaded{natbib}{\NAT@longnamesfalse}{% numeric system (apacite loaded with "nocitation"):
    % apacite writes the entries in APA 7 form; the list and its numbers are those of this class
    \let\thebibliography\th@NumBib \let\endthebibliography\th@endNumBib
    \renewcommand{\@biblabel}[1]{##1}%
    \def\@lbibitem[##1]##2{\@bibitem{##2}}%
    % no letter after the year ("2005a"): a source is identified by its number
    \DeclareRobustCommand{\BCnt}[1]{}\DeclareRobustCommand{\BCntIP}[1]{}\DeclareRobustCommand{\BCntND}[1]{}}%
  \if@Ingilizce\renewcommand{\BBAB}{\&}\fi
  \DeclareRobustCommand{\APACaddressPublisher}[2]{\ifx\@empty##2\@empty{##1}\else{##2}\fi}%
  \let\APACaddressInstitution\APACaddressPublisher
  \DeclareRobustCommand{\APACaddressSchool}[2]{\ifx\@empty##2\@empty{##1}\else{##2}\fi}%
  \DeclareRobustCommand{\APACtypeAddressSchool}[3]{%
    \ifx\@empty##1\@empty\ifx\@empty##3\@empty\else[{##3}]\fi
    \else[{##1}\ifx\@empty##3\@empty\else, {##3}\fi]\fi}%
  \if@Ingilizce\else
    \renewcommand{\BBAA}{ve}\renewcommand{\BBAB}{ve}\renewcommand{\BAnd}{ve}%
    \renewcommand{\BCBL}{}\renewcommand{\BCBT}{}%  ``ve''den önce virgül yok
    \renewcommand{\BOthers}[1]{ve diğ.\hbox{}}\renewcommand{\BOthersPeriod}[1]{ve diğ.\hbox{}}%
    \renewcommand{\BIn}{}\renewcommand{\Bby}{}%
    \renewcommand{\BED}{Ed.\hbox{}}\renewcommand{\BEDS}{Ed.\hbox{}}%
    \renewcommand{\BTRANS}{Çev.\hbox{}}\renewcommand{\BTRANSS}{Çev.\hbox{}}\renewcommand{\BTRANSL}{çev.\hbox{}}%
    \renewcommand{\BCHAIR}{Başkan}\renewcommand{\BCHAIRS}{Başkanlar}%
    \renewcommand{\BVOL}{Cilt}\renewcommand{\BVOLS}{Cilt}%
    \renewcommand{\BNUM}{No.\hbox{}}\renewcommand{\BNUMS}{No.\hbox{}}%
    \renewcommand{\BEd}{Baskı}\renewcommand{\PrintOrdinal}[1]{##1.}%
    \renewcommand{\BCHAP}{Bölüm}\renewcommand{\BCHAPS}{Bölüm}%
    \renewcommand{\BPG}{s.\hbox{}}\renewcommand{\BPGS}{ss.\hbox{}}%
    \renewcommand{\bibnodate}{t.y.\hbox{}}\renewcommand{\BIP}{baskıda}%
    \renewcommand{\BTR}{Teknik Rapor}%
    \renewcommand{\BPhD}{Doktora tezi}\renewcommand{\BUPhD}{Yayınlanmamış doktora tezi}%
    \renewcommand{\BMTh}{Yüksek lisans tezi}\renewcommand{\BUMTh}{Yayınlanmamış yüksek lisans tezi}%
    \renewcommand{\BAuthor}{Yazar}\renewcommand{\BOWP}{Orijinal eserin yayın tarihi}%
    \renewcommand{\BREPR}{Yeniden basım}\renewcommand{\BAvailFrom}{}%
    \renewcommand{\bibcomputersoftware}{Bilgisayar yazılımı}%
    \renewcommand{\APACmonth}[1]{\ifcase ##1\or Ocak\or Şubat\or Mart\or Nisan\or Mayıs\or Haziran\or
      Temmuz\or Ağustos\or Eylül\or Ekim\or Kasım\or Aralık\or Kış\or İlkbahar\or Yaz\or Güz\else {##1}\fi}%
    \renewcommand{\APACrefYearMonthDay}[3]{{\BBOP}{##1}%
      \ifx\@empty##2\@empty\else\unskip, \ifx\@empty##3\@empty\else{##3}~\fi{##2}\fi{\BBCP}}%
  \fi}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand{\th@MakeThesisPrologue}{
        \@ifpackageloaded{apacite}{\th@APAAyar}{}%
        \thispagestyle{empty}
        \fontfamily{ptm}
        \selectfont
        \setboolean{@twoside}{false} %AKC: Temporarily move to one-sided mode
        \pagenumbering{roman}% Türkçe iç kapak i numaralı sayfadır (bkz. \kapak)
        \th@Kapak
        \if@Onluarkali
            \setboolean{@twoside}{true} %AKC: Move back to two-sided mode
        \fi
        \fontfamily{cmr}
        \selectfont
%        \setcounter{page}{\if@Bez 3\else 1\fi}%{\if@Ingilizce\if@Bez 3\else 1\fi\else 1\fi}
        \singlespacing
		  \renewcommand{\ttdefault}{pcr} %MS Times fontu için
		  \normalfont\selectfont	       %MS Times fontu için
         

        \ifthenelse{\equal{\th@Ithaf}{}}{}{\th@IthafSayfasi} 
       
        \if@TesekkurVar
	  \th@Onsoz
        \fi
        %\ToCspacing
        \BolumSagdaKalsinNolu %AKC: icindekiler sayfasi tek sayfaya gelsin diye
        \renewcommand{\baselinestretch}{1}\normalsize\singlespacing\setlength{\parskip}{\ToCparskip} %AKC
        \addtocontents{toc}{\protect\addvspace{0\p@}} %AKC  
        \addcontentsline{toc}{chapter}{\bf{\protect\contentsnameToC}}
        \tableofcontents
        \renewcommand{\baselinestretch}{1}\normalsize
        \if@KisaltmaListesiVar
	  \kisaltmalist
        \fi
        \if@SembolListesiVar
	  \symbollist
        \fi
        \if@TabloListesiVar
          \BolumSagdaKalsinNolu %AKC
	      \LoTspacing\setlength{\parskip}{\LoTparskip}
	  
	      \addtocontents{toc}{\protect\addvspace{0\p@}} %AKC
	      \addcontentsline{toc}{chapter}{\bf{\protect\listtablenameToC}}
	      \listoftables
        \fi
        \if@SekilListesiVar
          \BolumSagdaKalsinNolu %AKC
	      \LoFspacing\setlength{\parskip}{\LoFparskip}
	  
	      \addtocontents{toc}{\protect\addvspace{0\p@}} %AKC
	      \addcontentsline{toc}{chapter}{\bf{\protect\listfigurenameToC}}	  
	      \listoffigures
        \fi
        \setlength{\parskip}{12pt}
        \if@Ingilizce
	      \th@Summarypage
	      \th@ozetpage
	    \else
	      \th@ozetpage
	      \th@Summarypage
	\fi
        \newpage
	\BolumSagdaKalsinNolu
        \oneandonehalf
     }

\let\th@OldBeginDocument\document
\renewcommand*{\document}{
    \th@OldBeginDocument
    \th@MakeThesisPrologue
    \hyphenpenalty=1000 % Ana metin: gerektiğinde hecelemeye izin ver (gevşek satırları önler)
    \oneandonehalf
    \pagenumbering{arabic}
}

\endinput
