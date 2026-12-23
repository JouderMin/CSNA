\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{CSNABook}[2026/12/13 CSNA book class]

\ExplSyntaxOn

\bool_new:N \l__csna_nolabelsep_bool
\bool_new:N \l__csna_index_bool
\bool_set_true:N \l__csna_index_bool
\str_new:N \l__csna_font_str
\str_set:Nn \l__csna_font_str { concrete }
\bool_new:N \l__csna_font_seen_bool

\cs_new_protected:Npn \__csna_select_font:n #1
      {
            \bool_if:NTF \l__csna_font_seen_bool
                  {
                        \ClassError {CSNABook}
                              {Only~one~font~option~may~be~given}
                              {
                                    You~passed~more~than~one~of~concrete,~ncm,~
                                    euler,~stixtwo,~times.
                              }
                  }
                  {
                        \str_case:nnF {#1}
                              {
                                    { concrete } {}
                                          { ncm } {}
                                          { euler } {}
                                          { stixtwo } {}
                                          { times } {}
                              }
                              {
                                    \ClassError {CSNABook} {Unknown~font~'#1'}
                                          {
                                                Use~one~of~concrete,~ncm,~
                                                euler,~stixtwo,~times.
                                          }
                              }
                        \bool_set_true:N \l__csna_font_seen_bool
                        \str_set:Nn \l__csna_font_str {#1}
                  }
      }

\keys_define:nn { CSNABook }
      {
            font .code:n = { \__csna_select_font:n {#1} },
            times .code:n = { \__csna_select_font:n { times } },
            ncm .code:n = { \__csna_select_font:n { ncm } },
            euler .code:n = { \__csna_select_font:n { euler } },
            stixtwo .code:n = { \__csna_select_font:n { stixtwo } },
            nolabelsep .code:n = { \bool_set_true:N \l__csna_nolabelsep_bool },
            noindex .code:n = { \bool_set_false:N \l__csna_index_bool },
            unknown .code:n = { \PassOptionsToClass {\l_keys_key_str} {book} },
      }
\ProcessKeyOptions
\ExplSyntaxOff

\LoadClass[a4paper,11pt,openany]{book}

\RequirePackage[hidelinks,pdfversion=2.0]{hyperref}

\ExplSyntaxOn
\str_case:VnF \l__csna_font_str
      {
            { concrete } { \RequirePackage [concrete] {fontsetup} }
                  { ncm } { \RequirePackage [default] {fontsetup} }
                  { euler } { \RequirePackage [euler] {fontsetup} }
                  { stixtwo } { \RequirePackage [stixtwo] {fontsetup} }
                  { times }
                  {
                        \RequirePackage {fontspec}
                        \RequirePackage {unicode-math}
                        \setmainfont {Times~New~Roman}
                        \setmathfont {MTPro2~Math}
                  }
      }
      {}
\ExplSyntaxOff
\setmonofont{Courier Prime}

\RequirePackage{fixdif}
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{caption}
\ExplSyntaxOn
\bool_if:NT \l__csna_nolabelsep_bool
      { \captionsetup {labelsep = none} }
\ExplSyntaxOff
\RequirePackage{tabularray}
\RequirePackage{enumitem}
\RequirePackage{xcolor-material}
\RequirePackage{tikz}
\RequirePackage{tcolorbox}
\tcbuselibrary{breakable,skins}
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

\ExplSyntaxOn
\bool_if:NT \l__csna_index_bool
      { \makeindex }
\ExplSyntaxOff

\declaretheorem[style=definition, name=Definition,
      numberwithin=chapter]{definition}
\declaretheorem[style=definition, name=Example, numberwithin=chapter]{example}
\declaretheorem[style=definition, name=Remark, numbered=no]{remark}

\tcolorboxenvironment{example}
      {
            breakable,
            enhanced,
            colback=MaterialGrey50,
            colframe=MaterialGrey700,
            boxrule=0.5pt,
            arc=1.5pt,
            left=8pt,
            right=8pt,
            top=8pt,
            bottom=8pt,
      }

\newif\ifcsna@inexample
\AddToHook{env/example/before}{\csna@inexampletrue}
\AddToHook{env/example/after}{\csna@inexamplefalse}
\newcommand\solution{%
      \ifcsna@inexample\else
            \ClassError{CSNABook}
                  {\string\solution\space used outside the example environment}
                  {Put the solution inside the example environment.}%
      \fi
      \par\vspace{0.75em}%
      \noindent{\color{MaterialGrey400}\rule{\linewidth}{0.4pt}}\par
      \vspace{0.35em}%
      \noindent\textbf{Solution.}\par
}

% \tikzset{every path/.style = {line width = 1pt}}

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
