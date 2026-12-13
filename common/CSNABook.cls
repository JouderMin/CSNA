\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{CSNABook}[2026/12/05 CSNA book class]

\newif\ifcsna@times
\csna@timesfalse
\newif\ifcsna@ncm
\csna@ncmfalse
\newif\ifcsna@euler
\csna@eulerfalse
\newif\ifcsna@stixtwo
\csna@stixtwofalse
\newif\ifcsna@timesten
\csna@timestenfalse
\DeclareOption{times}{\csna@timestrue}
\DeclareOption{ncm}{\csna@ncmtrue}
\DeclareOption{euler}{\csna@eulertrue}
\DeclareOption{stixtwo}{\csna@stixtwotrue}
\DeclareOption{timesten}{\csna@timestentrue}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax

\LoadClass[a4paper,11pt,openany]{book}

\RequirePackage[hidelinks,pdfversion=2.0]{hyperref}

\ifcsna@times
\RequirePackage{fontspec}
\RequirePackage{unicode-math}
\setmainfont{Times New Roman}
\setmathfont{MTPro2 Math}
\else
\ifcsna@timesten
\RequirePackage{fontspec}
\RequirePackage{unicode-math}
\setmainfont{Times Ten}
\setmathfont{MTPro2 Math}
\else
\ifcsna@ncm
\RequirePackage[default]{fontsetup}
\else
\ifcsna@euler
\RequirePackage[euler]{fontsetup}
\else
\ifcsna@stixtwo
\RequirePackage[stixtwo]{fontsetup}
\else
\RequirePackage[concrete]{fontsetup}
\fi
\fi
\fi
\fi
\fi

\RequirePackage{fixdif}
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{tabularray}
\RequirePackage{enumitem}
\RequirePackage{xcolor-material}
\RequirePackage{tikz}
\RequirePackage{physics2}
\RequirePackage{amsthm}
\RequirePackage{thmtools}
\RequirePackage{siunitx}
\RequirePackage{tasks}
\RequirePackage{microtype}
\RequirePackage{calc}
\RequirePackage{makeidx}

\geometry{margin=2.5cm}
\usephysicsmodule{ab}
\UseTblrLibrary{diagbox}
\setlist{noitemsep}

\makeindex

\declaretheorem[style=definition, name=Definition,
      numberwithin=chapter]{definition}
\declaretheorem[style=definition, name=Example, numberwithin=chapter]{example}
\declaretheorem[style=definition, name=Solution, numbered=no]{solution}
\declaretheorem[style=definition, name=Remark, numbered=no]{remark}

\newcommand\csna@titlea{}
\newcommand\csna@titleb{}
\newcommand\csna@version{}
\newcommand\csna@serise{}
\newcommand\csna@logo{../assets/csna-logo.pdf}
\newcommand\csnatitle[2]{\gdef\csna@titlea{#1}\gdef\csna@titleb{#2}}
\newcommand\csnaversion[1]{\gdef\csna@version{#1}}
\newcommand\csnalogo[1]{\gdef\csna@logo{#1}}
\newcommand\csnaserise[1]{\gdef\csna@serise{#1}}

\renewcommand\maketitle{%
      \begin{titlepage}%
            \newlength{\widthA}%
            \newlength{\widthB}%
            \settowidth{\widthA}{{\fontsize{34}{26}\selectfont\bfseries\csna@titlea}}%
            \settowidth{\widthB}{{\fontsize{34}{26}\selectfont\bfseries\csna@titleb}}%
            \thispagestyle{empty}%
            \noindent{\fontsize{16}{22}\selectfont\itshape\csna@serise\par}%
            \vspace*{4cm}%
            \noindent%
            {{\fontsize{34}{26}\selectfont\bfseries\csna@titlea}}%
            \par\vspace{0.5em}%
            \noindent\rule{\maxof{\widthA}{\widthB}}{0.5pt}\par
            \vspace{1.5em}%
            \noindent
            {{\fontsize{34}{26}\selectfont\bfseries\csna@titleb}}%
            \par\vspace{0.7em}%
            \noindent{\fontsize{16}{22}\selectfont\itshape\csna@version\par}%
            \vfill%
            \noindent%
            {\fontsize{20}{24}\selectfont Jouder Min}%
            \vspace{0.2em}%
            \par\noindent%
            {\fontsize{10}{12}\selectfont\itshape CSNA Team}%
            \vfill%
            \noindent%
            \includegraphics[width=6cm]{\csna@logo}\par%
            \vspace{1cm}%
      \end{titlepage}%
}
