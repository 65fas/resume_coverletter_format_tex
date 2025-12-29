#!/bin/bash
echo "=== Cover Letter Generator ==="
echo ""
echo "This will help you create a customized cover letter."

# Create output directory
mkdir -p cover-letter/output

# Get company info
echo ""
echo "Enter company information:"
read -p "Company Name: " company_name
read -p "Position Title: " position_title
read -p "Hiring Manager Name (or leave blank): " hiring_manager
read -p "Source (where you found the job): " job_source

# If no hiring manager name, use generic
if [ -z "$hiring_manager" ]; then
    hiring_manager="Hiring Manager"
fi

# Generate a filename
clean_company=$(echo "$company_name" | tr ' ' '_' | tr -cd '[:alnum:]_')
DATE=$(date +%Y%m%d)
OUTPUT_FILE="cover-letter/output/${clean_company}_Cover_Letter_${DATE}.tex"

# Create personalized cover letter
echo "Creating cover letter for $company_name..."

cat > "$OUTPUT_FILE" << 'COVERLETTER'
\documentclass[11pt, a4paper]{article}

% ========== SHARED SETTINGS ==========
\usepackage{libertine}
\usepackage[libertine]{newtxmath}
\usepackage{zi4}
\usepackage[protrusion=true, expansion=true]{microtype}
\SetTracking{encoding=*, shape=sc}{40}
\spaceskip=0.35em plus 0.15em minus 0.1em

\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[margin=1in]{geometry}
\usepackage{xcolor}
\usepackage{enumitem}
\usepackage{parskip}
\usepackage{fontawesome5}
\usepackage{hyperref}
\usepackage[us]{datetime}
\newdateformat{monthyear}{\monthname[\THEMONTH] \THEYEAR}

% ========== SHARED COLORS ==========
\definecolor{primary}{RGB}{46, 125, 175}
\definecolor{secondary}{RGB}{60, 60, 60}
\definecolor{accent}{RGB}{190, 80, 70}
\definecolor{linkblue}{RGB}{30, 100, 180}

\hypersetup{
    colorlinks=true,
    linkcolor=linkblue,
    urlcolor=linkblue,
    citecolor=linkblue,
    pdftitle={Cover Letter - COMPANY_NAME}
}

\newcommand{\tech}[1]{\texttt{\textbf{#1}}}
\newcommand{\icon}[1]{\textcolor{accent}{\faIcon{#1}}\hspace{4pt}}
\newcommand{\letterrule}{\noindent\rule{\textwidth}{0.5pt}}

% Load personal information
\input{../sections/personal}

\begin{document}

% ========== LETTER HEADER ==========
\noindent
{\fontsize{20}{24}\selectfont\bfseries \textcolor{secondary}{\myName}}\\[6pt]
\icon{envelope} \href{mailto:\myEmail}{\myEmail} \hspace{20pt}
\icon{phone} \myPhone \\[4pt]
\icon{map-marker-alt} \myLocation \hspace{20pt}
\icon{github} \href{https://github.com/\myGitHub}{github.com/\myGitHub}

\letterrule
\vspace{20pt}

% ========== RECIPIENT INFO ==========
\begin{flushright}
  \monthyear\today
\end{flushright}

\vspace{10pt}

\begin{tabular}{@{} l}
  \textbf{HIRING_MANAGER} \\
  \textbf{COMPANY_NAME} \\
  123 Company Street \\
  City, State 12345
\end{tabular}

\vspace{20pt}

% ========== LETTER BODY ==========
Dear HIRING_MANAGER,

\vspace{12pt}

I am writing to express my enthusiastic interest in the POSITION_TITLE position at COMPANY_NAME, which I discovered through JOB_SOURCE. With my extensive experience in software engineering, particularly in building scalable distributed systems, I am confident in my ability to contribute significantly to your team.

As a Senior Software Engineer with expertise in Python, Go, and cloud infrastructure, I have successfully designed and implemented systems handling millions of requests daily. My experience aligns directly with the technical challenges at COMPANY_NAME, and I am particularly impressed by YOUR_SPECIFIC_PROJECT_OR_TECH_STACK.

My technical background includes distributed systems, machine learning infrastructure, and cloud-native development. I am drawn to COMPANY_NAME because of its reputation for INNOVATION/TECHNICAL_EXCELLENCE/IMPACT. I am excited by the opportunity to contribute to YOUR_TEAM_OR_PROJECT and help solve CHALLENGES_MENTIONED_IN_JOB_POST.

I have attached my resume for your review. I am available for an interview at your earliest convenience and look forward to discussing how I can contribute to COMPANY_NAME.

\vspace{20pt}

Sincerely,\\
\vspace{20pt}
\textbf{\myName}

\vfill
\noindent
\textit{Enclosures: Resume}

\end{document}
COVERLETTER

# Replace placeholders
sed -i "s/COMPANY_NAME/$company_name/g" "$OUTPUT_FILE"
sed -i "s/POSITION_TITLE/$position_title/g" "$OUTPUT_FILE"
sed -i "s/HIRING_MANAGER/$hiring_manager/g" "$OUTPUT_FILE"
sed -i "s/JOB_SOURCE/$job_source/g" "$OUTPUT_FILE"

# Also update the PDF title
sed -i "s/pdftitle={Cover Letter - COMPANY_NAME}/pdftitle={Cover Letter - $company_name}/" "$OUTPUT_FILE"

echo ""
echo "✅ Cover letter created: $OUTPUT_FILE"
echo ""
echo "Next steps:"
echo "1. Edit the placeholders marked with CAPITAL_LETTERS"
echo "2. Customize the paragraphs for this specific position"
echo "3. Compile with: pdflatex $OUTPUT_FILE"
echo ""
echo "To edit: nano $OUTPUT_FILE"
