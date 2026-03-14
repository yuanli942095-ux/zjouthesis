% 浙江海洋大学本科毕业论文LaTeX模板
% 最新版的模板可以在此获得：https://gitee.com/xmlu/zjouthesis

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{zjouthesis}[2025/06/19 Zhejiang Ocean University Thesis Template]
\def\version{1.4}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax
% 正文字号为小四
\LoadClass[a4paper,UTF8,zihao=-4,scheme=chinese]{ctexbook}
\RequirePackage{zjou-cover-config}
% 建议在模板开始处载入全部宏包，不要轻易改变加载顺序。
% \pkg{hyperref} 一般在最后加载。
\RequirePackage{gbt7714}
\RequirePackage{filehook} %provides hooks for input files
\RequirePackage{fancyhdr} % 页眉页脚
\RequirePackage{titletoc}
\RequirePackage{amsmath}
\RequirePackage{graphicx}
\RequirePackage[amsmath,thmmarks,hyperref]{ntheorem}% 定理类环境宏包，其中 amsmath 选项用来兼容 AMS LaTeX 的宏包
\RequirePackage{datetime} % 日期格式
\RequirePackage[driver=xetex]{geometry}
\RequirePackage{kvdefinekeys}
\RequirePackage{kvsetkeys}
\RequirePackage{kvoptions}
\RequirePackage{caption}
\RequirePackage{emptypage}
\RequirePackage{color}

% 载入字体配置文件
\RequirePackage{zjou-font-config}

% 添加参数
\SetupKeyvalOptions{
    family=zjou,
    prefix=zjou@
}
\ProcessKeyvalOptions*

% ===========================================
% 纸张和页面 - Word模板的页边距
% ===========================================
\geometry{
    paper      = a4paper,
    top        = 2.5cm,
    bottom     = 3.3cm,
    left       = 2.5cm,
    right      = 2cm,
    headheight = 0.5cm,
    headsep    = 0.37cm,
    footskip   = 0.79cm,
}


% 定义签名显示命令
\newcommand{\zjou@display@signature}[2]{%
    % #1: 签名内容（图片名或文字）
    % #2: 高度（如1.5cm）
    \ifx#1\@empty
        % 如果为空，显示下划线
        \underline{\hspace{3cm}}
    \else
        % 检查是否为图片文件
        \IfFileExists{#1}{
            % 如果文件存在，作为图片显示
            \includegraphics[height=#2]{#1}
        }{
            % 如果文件不存在，检查是否有常见图片扩展名
            \IfFileExists{#1.pdf}{
                \includegraphics[height=#2]{#1.pdf}
            }{
                \IfFileExists{#1.png}{
                    \includegraphics[height=#2]{#1.png}
                }{
                    \IfFileExists{#1.jpg}{
                        \includegraphics[height=#2]{#1.jpg}
                    }{
                        % 如果都不是图片文件，显示为文字
                        \underline{\makebox[3cm]{\kaishu #1}}
                    }
                }
            }
        }
    \fi
}
% =======================
% 设置页眉页脚样式
% =======================
% 正文页面样式（带页眉）
\fancypagestyle{plain}{
    \fancyhf{}
    \fancyhead[R]{\zjou@header@font \zjou@titleA}%
    \fancyfoot[C]{\zjou@footer@font ~\thepage~}
    \renewcommand{\headrulewidth}{0.4pt}
    \renewcommand{\footrulewidth}{0.4pt}
}

% 摘要和目录页面样式（无页眉，只有页码）
\fancypagestyle{abstractpage}{
    \fancyhf{}
    \fancyfoot[C]{\zjou@footer@font ~\thepage~}
    \renewcommand{\headrulewidth}{0pt}
    \renewcommand{\footrulewidth}{0pt}
    \setlength{\footskip}{0cm}
}

% 空白页面样式
\fancypagestyle{emptypage}{
    \fancyhf{}
    \renewcommand{\headrulewidth}{0pt}
}

% =======================
% 设置主要信息
% =======================
\SetupKeyvalOptions{
    family=zjou,
    prefix=zjou@,
    setkeys=\kvsetkeys
}

\let\zjou@setup@hook\@empty
\newcommand\zjousetup[1]{%
    \let\zjou@setup@hook\@empty
    \kvsetkeys{zjou}{#1}%
    \zjou@setup@hook
}

\newcommand\zjou@define@key[1]{%
    \kvsetkeys{zjou@key}{#1}%
}

\kv@set@family@handler{zjou@key}{%
    \@namedef{zjou@#1@@name}{#1}%
    \def\zjou@@default{}%
    \def\zjou@@choices{}%
    \kv@define@key{zjou@value}{name}{%
        \@namedef{zjou@#1@@name}{##1}%
    }%
    \@namedef{zjou@#1@@check}{}%
    \@namedef{zjou@#1@@code}{}%
    \kv@define@key{zjou@value}{choices}{%
        \def\zjou@@choices{##1}%
        \@namedef{zjou@#1@@reset}{}%
        \@namedef{zjou@#1@@check}{%
            \@ifundefined{%
                ifzjou@\@nameuse{zjou@#1@@name}@\@nameuse{zjou@\@nameuse{zjou@#1@@name}}%
            }{%
                \zjou@error{Invalid value "#1 = \@nameuse{zjou@\@nameuse{zjou@#1@@name}}"}%
            }%
        \@nameuse{zjou@#1@@reset}%
        \@nameuse{zjou@\@nameuse{zjou@#1@@name}@\@nameuse{zjou@\@nameuse{zjou@#1@@name}}true}%
    }%
}%
  
\kv@define@key{zjou@value}{default}{%
    \def\zjou@@default{##1}%
}%
\kvsetkeys{zjou@value}{#2}%

\@namedef{zjou@\@nameuse{zjou@#1@@name}}{}%
\kv@set@family@handler{zjou@choice}{%
    \ifx\zjou@@default\@empty
        \def\zjou@@default{##1}%
    \fi
    \expandafter\newif\csname ifzjou@\@nameuse{zjou@#1@@name}@##1\endcsname
    \expandafter\g@addto@macro\csname zjou@#1@@reset\endcsname{%
        \@nameuse{zjou@\@nameuse{zjou@#1@@name}@##1false}%
    }%
}%
\kvsetkeys@expandafter{zjou@choice}{\zjou@@choices}%
\expandafter\let\csname zjou@\@nameuse{zjou@#1@@name}\endcsname\zjou@@default
\expandafter
    \ifx\csname zjou@\@nameuse{zjou@#1@@name}\endcsname\@empty
    \else\@nameuse{zjou@#1@@check}%
    \fi
    \kv@define@key{zjou}{#1}{%
        \@namedef{zjou@\@nameuse{zjou@#1@@name}}{##1}%
        \@nameuse{zjou@#1@@check}%
        \@nameuse{zjou@#1@@code}%
    }%
}
\newcommand\zjou@option@hook[2]{%
    \expandafter\g@addto@macro\csname zjou@#1@@code\endcsname{#2}%
}

% =======================
% 定义论文信息参数
% =======================
\zjou@define@key{
    title = { % 标题
        default = {标题},
    },
    titleA = { % 封面标题第一行
        default = {标题},
    },
    titleB = { % 封面标题第二行
        default = {},
    },
    title* = { % 英文标题
        default = {Title},
        name    = title@en,
    },
    school = {
        default = {信息工程学院},
    },
    discipline = {
        default = {电子信息工程},
    },
    discipline* = {
        default = {Electronics Engineering},
        name    = discipline@en,
    },
    classes = {
        default = {班级},
    },
    classes* = {
        default = {classes number},
        name    = classes@en,
    },
    studentID = {
        default = {},
    },
    author = {
        default = {学生姓名},
    },
    author* = {
        default = {Name of author},
        name    = author@en,
    },
    supervisor = {
        default = {导师姓名},
    },
    supervisor* = {
        default = {Name of supervisor},
        name    = supervisor@en,
    },
    date = {
        default = {XX年XX月XX日},
    },
    date* = {
        default = {\monthname, \the\year},
        name = date@en,
    },
    originalitydeclaredate = {
            default = {},
    },
    copyrightAuthorizationdate = {
            default = {},
    },
    keywords,
    keywords* = {
        name = keywords@en,
    },
    % 2025 封面新增选项
    supervisorB = {
        default = {},
    },
    secretLevel = {
        default = {},
    },
    % 专业硕士/博士学位论文参数
    degreeCategory = {
        default = {},
    },
    field = {
        default = {}
    },
    % 添加签名图片路径
    authorSignature = {
        default = {},
    },
    supervisorSignature = {
        default = {},
    },
}

% ============================================================
% 前置部分，包括封面，原创性声明和使用授权声明，中、英文摘要，目录
% ============================================================

\renewcommand\maketitle{%
  \cleardoublepage
  \pagestyle{emptypage}%
  \zjou@cover % 封面
  \cleardoublepage 
  \zjou@title@page@originality % 原创性声明和使用授权声明
  \cleardoublepage
}

% ==============================
%  封面
% ==============================
\def\ZJOU@underline[#1]#2{%
    \underline{\hbox to #1{\hfill#2\hfill}}
}
\def\ZJOUunderline{\@ifnextchar[\ZJOU@underline\underline}

% 新版封面 (2025 年更新)
\newcommand\zjou@cover{
    \thispagestyle{empty}



    % Logo部分
    \vspace*{\zjou@logo@top@space}
    \begin{center}
        \hspace*{\zjou@logo@left@space}
        \includegraphics[width=\zjou@logo@width]{logo.jpg}
        \hspace*{\zjou@logo@right@space}
    \end{center}
    
    % 学位类型标题
    \vspace*{\zjou@logotitle@middle@space}
    \begin{center}
        \hspace*{\zjou@logotitle@left@space}
        \renewcommand{\arraystretch}{2.5} 
        \begin{tabular}{c}
            \noindent{\heiti\fontseries{sb}\zihao{-0} 本科毕业论文（设计）}\\
            \noindent{\heiti\zihao{-1} 
            \vspace{-4mm}
            \textcolor{black}{\hspace{8mm}\fontspec{simhei.ttf}\fontseries{m}（2026届）} }\\
        \end{tabular}
        \renewcommand{\arraystretch}{1}
    \end{center}

    \vspace{\zjou@logo@bottom@space}

    % 使用改进的表格布局
    \zjou@cover@info@table
}
% ============================
% 题目智能换行的实现细节
% ============================

% 定义更精确的题目处理
\newcommand{\zjou@process@title@content}{
    % 首先检查titleA的长度
    \settowidth{\zjou@title@test@width}{\kaishu\zihao{3}\zjou@titleA}
    
    \ifdim\zjou@title@test@width > \zjou@title@content@width
        % titleA太长，需要处理
        \ifx\zjou@titleB\@empty
            % 如果titleB为空，将titleA分成两行
            \parbox[t]{\zjou@title@content@width}{
                \centering\kaishu\zihao{3}
                \zjou@titleA
            }
        \else
            % 如果titleB不为空，显示两行
            \parbox[t]{\zjou@title@content@width}{
                \centering\kaishu\zihao{3}
                \zjou@titleA\\[2mm]
                \zjou@titleB
            }
        \fi
    \else
        % titleA长度合适
        \ifx\zjou@titleB\@empty
            % 只有一行
            \parbox[t]{\zjou@title@content@width}{
                \centering\kaishu\zihao{3}
                \zjou@titleA
            }
        \else
            % 显示两行
            \parbox[t]{\zjou@title@content@width}{
                \centering\kaishu\zihao{3}
                \zjou@titleA\\[2mm]
                \zjou@titleB
            }
        \fi
    \fi
}
% ============================
% 字体和间距的精确控制
% ============================

% 确保所有标签使用4个字符宽度
\newcommand{\zjou@make@four@char@label}[1]{
    \parbox[t]{4\ccwd}{\centering\zjou@cover@label@font #1}
}

% 专门为两字标签添加适当间距
\newcommand{\zjou@two@char@with@space}[2]{
    #1\hfill #2
}

% ===========================
% 学位论文原创性声明和使用授权说明
% ===========================

\newcommand{\zjou@title@page@originality}{
    \newpage
    \thispagestyle{empty}
    
    \vspace*{17mm}
    
    \begin{center}
        \hspace{-8mm}
        \zjou@declaration@title@font
        学位论文原创性声明 \\ 
    \end{center}

    \vspace*{18mm}
    {
        \hspace{-15mm}
        \parbox{\dimexpr\textwidth+4mm}{
        \zjou@declaration@body@font
        \hspace{2.8em}
        郑重声明：所呈交的学位论文《\zjou@titleA》，是本人在导师的指导下，独立进行研究取得的成果。除文中已经注明引用的内容外，本论文不包括个人或集体已经发表或撰写过的作品成果。对本文的研究做出贡献的个人和集体，均已在文中以明确方式标明。本人完全意识到本声明的法律后果，并承诺因本声明而产生的法律结果由本人承担。
        }
        \vspace*{18mm}
        
        % 添加签名位置，支持图片插入
        \noindent
        \makebox[\textwidth]{
            \hspace{80mm}
            \zjou@declaration@body@font
            %\hfill
            学位论文作者: 
            \zjou@display@signature{\zjou@authorSignature}{1.5cm}
            \hspace{2cm}
        }
        
        \vspace{9mm}
        \noindent
        \makebox[\textwidth]{
            \zjou@declaration@body@font
            \hspace{58mm}
            日期：\zjou@originalitydeclaredate
            \hspace{2cm}
        }
        
        \par
    }

    \newpage
    \thispagestyle{empty}
     \vspace*{7mm}

     \begin{center}
        \zjou@declaration@title@font
        学位论文版权使用授权书 \\ 
    \end{center}

    \vspace{8mm}
  
    {
        \zjou@authorization@body@font{
        本学位论文作者完全了解学校有关保留、使用学位论文的规定，同意学校保留并向国家有关部门或机构送交论文的复印件和电子版，允许论文被查阅和借阅。本人授权浙江海洋大学将本学位论文的全部或部分内容编入有关数据库进行检索，可以采用影印、缩印或扫描等复制手段保存和汇编本学位论文。}
  
        \vspace{24mm}
        {
        
        \zjou@authorization@option@font{
        \noindent
        本学位论文属于

        \vspace{6mm}
        \noindent 保~~密 $\square$，在\underline{\hspace{1cm}}年后使用本授权书。
        
        \vspace{6mm}
        
        \noindent 不保密 \resizebox{0.5cm}{!}{\fbox{\checkmark} }
        }
         \vspace{14mm}
        
        {
            \noindent
            \hspace{-3mm}
            \begin{tabular}{ll}
                & \\
                学位论文作者签名：
                \zjou@display@signature{\zjou@authorSignature}{1.2cm}
                & 
                指导教师签名：
                \zjou@display@signature{\zjou@supervisorSignature}{1.2cm} \\
                ~ & ~\\
                日期：\zjou@copyrightAuthorizationdate & 日期：\zjou@copyrightAuthorizationdate
            \end{tabular}
            \par
        }
        }
    }
}

% ============================
% 中文摘要环境
% ============================
\newenvironment{abstract}{
    %\pagestyle{abstractpage}  % 使用无页眉的页面样式
    \begingroup
    \ctexset{
        chapter = {
            format = \centering\zjou@abstract@heading@font,  % 强制居中
            beforeskip = 0mm,  % 减少章节标题前的间距
            afterskip = 7mm,
            fixskip = true,
        }
    }
    \chapter*{\hspace{-2mm}\centering\zjou@abstract@title@font\zjou@titleA\\
    \vspace{13mm}
    \centering\zjou@abstract@heading@font 摘~~~~要}
    \endgroup
    \thispagestyle{abstractpage}  % 先清空页面样式
    \setcounter{page}{1}
    \addcontentsline{toc}{chapter}{摘\hspace{3.5em}要}
    \vspace{-2mm}
    \zjou@abstract@body@font
}{  \vspace{1mm}
    \par\null\par\noindent\hangindent=4\ccwd\relax
    {\zjou@keywords@label@font 关键词}：{\zjou@keywords@content@font\zjou@keywords}\par
}



% ============================
% 英文摘要环境
% ============================
\newenvironment{abstract*}{
    %\pagestyle{abstractpage}  % 使用无页眉的页面样式
    \begingroup
    \ctexset{
        chapter = {
            format = \centering\zjou@abstract@en@heading@font,  % 强制居中
            beforeskip = 1mm,  % 减少章节标题前的间距
        }
    }
    \chapter*{\centering\zjou@abstract@en@title@font\zjou@title@en
    \\
    \thispagestyle{abstractpage}
    \vspace{11mm}
    \centering\zjou@abstract@en@heading@font ABSTRACT}
    \endgroup
    \addcontentsline{toc}{chapter}{ABSTRACT}
    \zjou@abstract@en@body@font
    \vspace{10mm}
}{
    \vspace{3mm}
    \par\null\par\noindent\hangindent=5.3em\relax
    {\zjou@keywords@en@font KEYWORDS}: \zjou@keywords@en\par
    \cleardoublepage
}

% ============================
% 致谢环境
% ============================
\newenvironment{acknowledgements}{
    \chapter*{\hspace{-2.7mm}\zjou@acknowledgement@title@font 谢辞}
    \addcontentsline{toc}{chapter}{谢辞}
    \zjou@acknowledgement@body@font
}{
  \clearpage
}

% ============================
% 目录格式设置
% ============================
\titlecontents{chapter}
              [\z@]
              {\zjou@toc@content@font\addvspace{2pt}}%
              {\contentspush{\thecontentslabel\hspace{0.2em}}}{}
              {\titlerule*[4bp]{.}\thecontentspage}%
\titlecontents{section}
              [1.8\ccwd]
              {\zjou@toc@content@font\addvspace{2pt}}
              {\contentspush{\thecontentslabel\hspace{0.2em}}}{}
              {\titlerule*[4bp]{.}\thecontentspage}%
\titlecontents{subsection}
              [3.6\ccwd]
              {\zjou@toc@content@font\addvspace{2pt}}
              {\contentspush{\thecontentslabel\hspace{0.2em}}}{}
              {\titlerule*[4bp]{.}\thecontentspage}%

% 重定义目录命令
\RenewDocumentCommand \tableofcontents { }
{
    \begingroup
    \ctexset{
        chapter = {
            format = \centering\zjou@toc@title@font,  % 强制居中
            beforeskip = 2mm,  % 减少章节标题前的间距
        }
    }
    %\pagestyle{abstractpage}  % 目录页也使用无页眉样式
    \raggedbottom
    \ctexset{
        contentsname = {\zjou@toc@title@font 目\hspace{5mm}录
        },
    }
    \chapter*{\contentsname}
    \endgroup
    \vspace{2mm}
    %\addcontentsline{toc}{chapter}{目录}
    \thispagestyle{plain}
    \@starttoc{toc}
}

% 章节标题格式设置
\ctexset{
    chapter = {
        format      = \hspace{-4.3mm}\zjou@chapter@font,
        name = {,},
        number      = \arabic{chapter},
        aftername   = \hspace{0.5\ccwd},
        beforeskip  = 1\baselineskip,
        afterskip   = 0.8\baselineskip,
        fixskip     = true,
    },
    section = {
        format     = \hspace{-2.5mm}\zjou@section@font,
        aftername  = \hspace{0.5\ccwd},
        %beforeskip  = 0\baselineskip,
        afterskip   = 0.7\baselineskip,
        fixskip     = true,
    },
    subsection = {
        format     = \hspace{-1mm}\zjou@subsection@font,
        % aftername  = \hspace{0.5\ccwd},
        afterskip   = 0.6\baselineskip,
        fixskip     = true,
   },
}

\renewcommand\frontmatter{%
    \cleardoublepage
    \@mainmatterfalse
    \pagenumbering{Roman}%
}

\renewcommand\mainmatter{%
    \cleardoublepage
    \@mainmattertrue
    \pagestyle{plain}  % 正文使用带页眉的样式
    \pagenumbering{arabic}%
    \zjou@body@font  % 应用正文字体设置
}

\RequirePackage{hyperref}
\AtEndOfPackageFile*{hyperref}{
  \hypersetup{
    linktoc            = all,
    bookmarksdepth     = 2,
    bookmarksnumbered  = true,
    bookmarksopen      = true,
    bookmarksopenlevel = 1,
    bookmarksdepth     = 3,
    unicode            = true,
    psdextra           = true,
    breaklinks         = true,
    plainpages         = false,
    pdfdisplaydoctitle = true,
    hidelinks,
  }%
  
  \pdfstringdefDisableCommands{
    \let\\\relax
    \let\quad\relax
    \let\qquad\relax
    \let\hspace\@gobble
  }%
  \@ifpackagelater{hyperref}{2019/04/27}{}{%
    \g@addto@macro\psdmapshortnames{\let\mu\textmu}
  }%
  \hypersetup{
    pdflang = zh-CN,
  }
}

\AtBeginDocument{%
    \hypersetup{
        pdftitle    = \zjou@titleA,
        pdfauthor   = \zjou@author,
        pdfkeywords = \zjou@keywords,
        pdfcreator={zjouthesis-v\version},
    }%
    \zjou@body@font  % 应用默认正文字体
}

% 图和表的标题格式设置
\DeclareCaptionFont{zjou}{\zjou@caption@font}
\captionsetup{font=zjou}  

% ============================
% 参考文献格式
% ============================
\PassOptionsToPackage{sort&compress}{gbt7714}

% ============================
% 提供一些常用命令
% ============================
\DeclareRobustCommand\cmd[1]{\texttt{#1}}
\DeclareRobustCommand\cs[1]{\texttt{\char`\\#1}}
\DeclareRobustCommand\file{\nolinkurl}
\DeclareRobustCommand\env{\textsf}
\DeclareRobustCommand\pkg{\textsf}
\DeclareRobustCommand\cls{\textsf}

% ============================
% 相关环境设置
% ============================
\theoremstyle{plain}
\theorembodyfont{\zjou@theorem@body@font}
\theoremheaderfont{\zjou@theorem@head@font}
\newtheorem{definition}{\heiti 定义}[chapter]
\newtheorem{property}{\heiti 性质}[chapter]
\newtheorem{example}{\heiti 例}[chapter]
\newtheorem{algo}{\heiti 算法}[chapter]
\newtheorem{theorem}{\heiti 定理}[chapter]
\newtheorem{axiom}{\heiti 公理}[chapter]
\newtheorem{proposition}{\heiti 命题}[chapter]
\newtheorem{lemma}{\heiti 引理}[chapter]
\newtheorem{corollary}{\heiti 推论}[chapter]
\newtheorem{remark}{\heiti 注解}[chapter]
\newenvironment{proof}{\noindent{\heiti 证明：}}{\hfill $ \square $ \vskip 4mm}
\theoremsymbol{$\square$}