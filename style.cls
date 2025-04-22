\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{maxkhrichtchatyi}[21/4/2021 0.1.0 Template for my documents]
\LoadClass[12pt]{article}

% Packages
\RequirePackage{lastpage} % Add this line to include the lastpage package
\RequirePackage{xcolor} % For custom colors
\definecolor{maxkhrichtchatyi-blue}{RGB}{5,60,94} % Define yb-blue color
\RequirePackage{graphicx} % For including graphics
\RequirePackage{svg} % For SVG image support
\RequirePackage{microtype} % For improved text layout

%\RequirePackage{libertine} % Use the Libertine font
\RequirePackage[absolute]{textpos} % For precise text positioning
\TPGrid{16}{16} % Divide page into 16x16 grid
\RequirePackage[top=1\TPVertModule, bottom=2\TPVertModule, left=2\TPHorizModule, right=2\TPHorizModule]{geometry} % Set page margins
\RequirePackage{tikz} % For creating graphics and diagrams
% \RequirePackage{fancyhdr} % For custom headers and footers
%   \pagestyle{fancy} % Use fancy page style
%   \renewcommand{\headrulewidth}{0pt} % Remove header rule
%   \fancyhf{} % Clear header and footer
%   \fancyfoot[C]{
%     \fancyfoot[C]{\ifnum\value{page}=1\else\color{gray} page \thepage{} of \pageref*{LastPage}\fi} % Footer text
%     \begin{textblock}{2}(0,0){
%       \tikz[x=\TPHorizModule,y=\TPVertModule] \filldraw[fill=maxkhrichtchatyi-blue, draw=none] (0,0) rectangle (2,16);
%     }\end{textblock}
%   }



% Footer configuration using fancyhdr
\RequirePackage{fancyhdr} % For custom headers and footers
\pagestyle{fancy} % Use fancy page style
\renewcommand{\headrulewidth}{0pt} % Remove header rule
\fancyhf{} % Clear header and footer
\fancyfoot[C]{\ifnum\value{page}=1\else\color{gray} page \thepage{} of \pageref*{LastPage}\fi} % Footer text - only on pages after the first

% Sidebar configuration using TikZ
% This should be placed in the document preamble, outside of any command definition
% \RequirePackage{tikz} % Ensure TikZ is loaded
% \RequirePackage{eso-pic} % Package to add content to every page

% Define a command that adds the sidebar to every page
% \AddToShipoutPictureBG{%
%   \begin{tikzpicture}[remember picture, overlay]
%     % Draw a filled rectangle from top-left to bottom-left
%     % spanning 2 horizontal modules in width
%     \fill[maxkhrichtchatyi-blue] 
%       ([xshift=0,yshift=0]current page.north west) 
%       rectangle 
%       ([xshift=2\TPHorizModule,yshift=0]current page.south west);
%   \end{tikzpicture}%
% }

% Alternatively, you can define a command to be called at the beginning of the document
% \newcommand{\addsidebar}{%
%   \AddToShipoutPictureBG{%
%     \begin{tikzpicture}[remember picture, overlay]
%       \fill[maxkhrichtchatyi-blue] 
%         ([xshift=0,yshift=0]current page.north west) 
%         rectangle 
%         ([xshift=1\TPHorizModule,yshift=0]current page.south west);
%     \end{tikzpicture}%
%   }%
% }
% Then call \addsidebar in your \AtBeginDocument{...} command



\RequirePackage{longtable}
\RequirePackage{hyperref}
\RequirePackage{xcolor}

% Define custom link style
\newcommand{\customlink}[2]{%
  \href{#1}{\underline{#2}}%
}


% Remove link borders
\hypersetup{
  colorlinks=true,
  urlcolor=black
}

% Custom commands and settings
\newcommand\nospell[1]{#1} % Command to disable spellcheck
\AtBeginDocument{%
  \setlength{\topskip}{0mm} % Space above first line of text
  \setlength{\parindent}{0pt} % Paragraph indentation
  \setlength{\parskip}{5pt} % Paragraph spacing
  \tolerance=2000 % Tolerance for word spacing
  \raggedbottom % Avoid extra vertical spacing
  \large % Set font size to large
  % \addsidebar
}

% \newcommand\maxkhrichtchatyiPrintPhoto{%
%   \begin{textblock}{2.4}[1,0](14,1.5)
%     \includegraphics[width=\textwidth]{photo.jpeg} % Include photo
%   \end{textblock}
% }


\newcommand\maxkhrichtchatyiPrintPhoto{%
  \begin{textblock}{2.4}[1,0](14,2.5)
    \begin{tikzpicture}
      % Определяем размер фото
      \def\photosize{2.4\TPHorizModule}
      
      % Создаем круглую маску для фото
      \begin{scope}
        \clip (0,0) circle (\photosize/2);
        \node[inner sep=0pt] at (0,0) {
          \includegraphics[width=\photosize]{photo.jpeg}
        };
      \end{scope}
      
      % Опционально: добавляем тонкую круглую рамку
      % \draw[maxkhrichtchatyi-blue, line width=0.0pt] (0,0) circle (\photosize/2);
    \end{tikzpicture}
  \end{textblock}
}

\endinput % End of maxkhrichtchatyi.cls
