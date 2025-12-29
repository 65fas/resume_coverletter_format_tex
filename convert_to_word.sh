#!/bin/bash
echo "=== Simple Resume Converter ==="
echo ""
echo "This will create Word and OpenDocument versions of your resume."
echo ""

# Get your name from the LaTeX file for naming
YOUR_NAME=$(grep -oP '\\textcolor{secondary}{\K[^}]+' main.tex | head -1)
if [ -z "$YOUR_NAME" ]; then
    YOUR_NAME="Resume"
else
    # Replace spaces with underscores
    YOUR_NAME=$(echo "$YOUR_NAME" | tr ' ' '_')
fi

DATE=$(date +%Y%m%d)
OUTPUT_FILE="${YOUR_NAME}_${DATE}"

echo "Creating: ${OUTPUT_FILE}.docx and ${OUTPUT_FILE}.odt"
echo ""

# First, ensure we have the latest PDF
echo "1. Updating PDF..."
make clean > /dev/null 2>&1
make pdf > /dev/null 2>&1

# Create a simplified LaTeX file for better conversion
echo "2. Preparing for conversion..."
cat > temp_simple.tex << 'SIMPLE'
\documentclass{article}
\usepackage{hyperref}
\begin{document}
SIMPLE

# Extract content between begin{document} and end{document}
sed -n '/\\begin{document}/,/\\end{document}/p' main.tex | sed '1d;$d' >> temp_simple.tex
echo "\end{document}" >> temp_simple.tex

# Convert to DOCX
echo "3. Creating Word document (DOCX)..."
pandoc temp_simple.tex -o "${OUTPUT_FILE}.docx"

# Convert to ODT
echo "4. Creating OpenDocument (ODT)..."
pandoc temp_simple.tex -o "${OUTPUT_FILE}.odt"

# Clean up
rm temp_simple.tex

echo ""
echo "✅ Conversion complete!"
echo ""
echo "Created files:"
echo "  📄 ${OUTPUT_FILE}.pdf   (original LaTeX PDF)"
echo "  📝 ${OUTPUT_FILE}.docx  (Microsoft Word)"
echo "  📝 ${OUTPUT_FILE}.odt   (OpenOffice/LibreOffice)"
echo ""
echo "Note: LaTeX formatting won't transfer perfectly to Word."
echo "Use the PDF for applications when possible."
