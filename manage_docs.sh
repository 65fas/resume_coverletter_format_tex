#!/bin/bash
echo "=== Document Management ==="
echo ""
echo "1. Update personal info (both resume & cover letters)"
echo "2. Edit resume"
echo "3. Create new cover letter"
echo "4. Compile all documents"
echo "5. Open all PDFs"
echo ""
read -p "Enter choice (1-5): " choice

case $choice in
    1)
        nano sections/personal.tex
        echo "✅ Personal info updated. Both documents will reflect changes."
        ;;
    2)
        ./edit_section.sh
        ;;
    3)
        ./generate_cover_letter.sh
        ;;
    4)
        echo "Compiling resume..."
        make clean
        make pdf
        
        echo "Compiling cover letter..."
        make cover-compile
        
        echo "✅ All documents compiled"
        ls -la *.pdf cover-letter/*.pdf 2>/dev/null
        ;;
    5)
        if [ -f "main.pdf" ]; then
            xdg-open main.pdf 2>/dev/null &
        fi
        if [ -f "cover-letter/cover_letter.pdf" ]; then
            xdg-open cover-letter/cover_letter.pdf 2>/dev/null &
        fi
        echo "✅ PDFs opened (if available)"
        ;;
    *)
        echo "Invalid choice"
        ;;
esac
