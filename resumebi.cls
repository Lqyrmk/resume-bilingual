%% resumebi.cls -- a bilingual (English / 中文) single-page resume class.
%%
%% Derived from resume.cls in https://github.com/fky2015/resume-ng, which is
%% distributed under the LaTeX Project Public License 1.3c. This file is a
%% modified version, so (as LPPL 1.3c requires for modified files) it carries
%% a different name. It is distributed under the same licence; see LICENSE.
%%
%% Usage:
%%   \documentclass[lang=en]{resumebi}   % English typography
%%   \documentclass[lang=zh]{resumebi}   % Chinese typography
%% The class only changes typography per language; the document commands are
%% identical, so the two resumes stay in sync.

\RequirePackage{expl3,l3keys2e}
\ProvidesExplClass{resumebi}
  {2026-12-08}{1.0.0}{Bilingual single-page resume class (resume-ng derivative)}

% Keep Quiet
\PassOptionsToPackage{quiet}{xeCJK}

%%% Options %%%

\tl_new:N \l__resumebi_lang_tl

\msg_new:nnn { resumebi } { unknown-lang }
  { Unknown~language~'#1'.~Use~lang=en~or~lang=zh. }

\keys_define:nn { resumebi }
  {
    lang .choices:nn =
      { en , zh }
      { \tl_set_eq:NN \l__resumebi_lang_tl \l_keys_choice_tl },
    lang / unknown .code:n =
      { \msg_error:nnx { resumebi } { unknown-lang } { \l_keys_choice_tl } },
    lang .initial:n = { en },
  }

\ProcessKeysOptions { resumebi }

% The two languages differ in a handful of typographic parameters only. They
% are stored in token lists so that \ResumeTitle and \ResumeItem can stay
% language-agnostic.
\tl_new:N \l__resumebi_title_style_tl
\tl_new:N \l__resumebi_item_style_tl
% Scratch slot used by \ResumeContacts.
\seq_new:N \l__resumebi_input_seq

%%% Base class and packages %%%

\LoadClass[zihao=5,autoindent=0.5em]{ctexart}

\RequirePackage{geometry}
\RequirePackage{fancyhdr}          % remove the default header and footer
\RequirePackage{enumitem}          % list style
\RequirePackage[para]{footmisc}    % align all footnotes in a row
\RequirePackage[colorlinks=false,hidelinks]{hyperref}
\RequirePackage{xeCJKfntef}        % \CJKunderline
\RequirePackage{xcolor}

% Do not silently squeeze the page: if the content overflows, break the page
% instead of shrinking it.
\raggedbottom
\pagestyle{empty}
\pagenumbering{gobble}

\geometry{a4paper,margin=0.5cm,bottom=0.5cm,left=1cm,right=1cm}
\linespread{1.15}

%%% Per-language typography %%%
%
% Only the Latin face, the type scale and a few skips change; both languages
% use \heiti for entry titles and section titles (Chinese glyphs come from
% xeCJK, so they are available either way).

\str_case:Vn \l__resumebi_lang_tl
  {
    { en }
      {
        % Libertine: narrower and more editorial than Computer Modern, which
        % leaves more room for content on a single page.
        \RequirePackage[tt=false]{libertine}
        \tl_set:Nn \l__resumebi_title_style_tl { \bfseries \LARGE }
        \tl_set:Nn \l__resumebi_item_style_tl { \zihao{5} }
        \ctexset{
          section = {
            format     = \noindent \bfseries \scshape \large
                         \__resumebi_section_title_format:n,
            nameformat = {},
            number     = {},
            indent     = -1em,
            afterskip  = 0.3em,
            beforeskip = 0.45em,
          },
        }
        % Note: enumitem's \setlist resets every unspecified key, so each
        % language must pass the whole set in one call.
        \setlist{
          labelsep=2pt,
          labelwidth=5pt,
          leftmargin=1.3em,
          itemsep=0em,
          topsep=0em,
          parsep=0.12em,
        }
      }
    { zh }
      {
        \tl_set:Nn \l__resumebi_title_style_tl { \zihao{-2} \heiti }
        \tl_set:Nn \l__resumebi_item_style_tl { \zihao{-4} }
        \ctexset{
          section = {
            format     = \noindent \zihao{4} \heiti
                         \__resumebi_section_title_format:n,
            nameformat = {},
            number     = {},
            indent     = -1em,
            afterskip  = 0.5em,
            beforeskip = 0.2em,
          },
        }
        \setlist{
          labelsep=2pt,
          labelwidth=5pt,
          leftmargin=1.3em,
          itemsep=0em,
          topsep=0em,
          parsep=0.20em,
        }
      }
  }

%%% Global variables %%%

% Store all contact info.
\seq_new:N \g__resumebi_contacts_seq
% Store the title name.
\tl_new:N \g__resumebi_title_name_tl
% Counter for PDF bookmarks.
\newcounter{resumebibookmark}

%%% Internal commands %%%

\cs_new:Npn \__resumebi_append_contact:n #1
  { \seq_put_right:Nn \g__resumebi_contacts_seq {#1} }

\cs_new:Npn \__resumebi_section_title_format:n #1
  { #1 \vspace{3pt} \hrule }

%%% User commands %%%

% Add one contact item.
\NewDocumentCommand{\ResumeContact}{m}
  { \__resumebi_append_contact:n {#1} }

% Add several contact items at once:
%   \ResumeContacts{ itemA, itemB, itemC }
\NewDocumentCommand{\ResumeContacts}{m}
  {
    \seq_set_from_clist:Nn \l__resumebi_input_seq {#1}
    \seq_map_inline:Nn \l__resumebi_input_seq
      { \__resumebi_append_contact:n {##1} }
  }

% Set the resume title, which normally is the name.
\NewDocumentCommand{\ResumeName}{m}
  { \tl_set:Nn \g__resumebi_title_name_tl {#1} }

% Render the title and the contact line.
\NewDocumentCommand{\ResumeTitle}{}
  {
    \vspace*{-0.8cm}
    \begin{center}
      \tl_use:N \l__resumebi_title_style_tl \g__resumebi_title_name_tl
    \end{center}
    \vspace{-1.4em}
    \begin{center}
      \seq_use:Nnnn \g__resumebi_contacts_seq {~|~} {~|~} {~|~}
    \end{center}
  }

% Render one entry (education, internship, project, ...).
% #1 (optional): PDF bookmark text; defaults to #2.
% #2: entry title.
% #3 (optional): extra information, rendered in italics after a "|".
% #4 (optional): right-aligned content, normally the date range.
\NewDocumentCommand{\ResumeItem}{omoo}
  {
    {
      \tl_use:N \l__resumebi_item_style_tl
      \par
      \noindent
      {
        \heiti
        #2
        \IfValueTF{#1}
          { \pdfbookmark[2]{#1}{subsec:\arabic{resumebibookmark}} }
          { \pdfbookmark[2]{#2}{subsec:\arabic{resumebibookmark}} }
        \stepcounter{resumebibookmark}
      }
      \IfValueT{#3}{
        \tl_if_empty:nF {#3} {
          \ |
          \textit{ #3 }
        }
      }
      \hfill
      \IfValueT{#4}{
        { \color{black!55} #4 }
      }
      \par
    }
  }

% Gray out content.
\NewDocumentCommand{\GrayText}{m}
  { \textcolor{gray}{#1} }

% Render content with a hyperlink, marked with an underline.
\NewDocumentCommand{\ResumeUrl}{mm}
  { \href{#1}{\CJKunderline{#2}} }

\endinput
