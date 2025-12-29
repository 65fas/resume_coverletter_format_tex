.PHONY: all pdf clean open edit help sections

# Default target
all: pdf open

# PDF compilation
pdf:
	@echo "Compiling modular resume..."
	pdflatex -interaction=nonstopmode main.tex
	pdflatex -interaction=nonstopmode main.tex
	@echo "✅ PDF compiled: main.pdf"

# Clean auxiliary files
clean:
	@rm -f *.aux *.log *.out *.toc *.fls *.fdb_latexmk
	@rm -f *.bbl *.blg *.run.xml *.synctex.gz
	@echo "🧹 Cleaned temporary files"

# Open PDF
open:
	@if [ -f "main.pdf" ]; then \
	    xdg-open main.pdf 2>/dev/null || \
	    evince main.pdf 2>/dev/null || \
	    echo "📄 PDF ready: main.pdf (open manually)"; \
	else \
	    echo "⚠️  No PDF found. Run 'make pdf' first."; \
	fi

# Edit sections
edit:
	@./edit_section.sh

# Update personal info
personal:
	@./update_personal.sh

# List all sections
sections:
	@echo "Available sections in sections/ directory:"
	@ls -la sections/*.tex | awk '{print $9}'
	@echo ""
	@echo "Edit with: nano sections/filename.tex"
	@echo "Or use: ./edit_section.sh"

# Create all formats
allformats: pdf
	@if command -v pandoc >/dev/null; then \
	    echo "Creating DOCX..."; \
	    pandoc main.tex -o resume.docx 2>/dev/null && echo "✅ DOCX: resume.docx"; \
	    echo "Creating ODT..."; \
	    pandoc main.tex -o resume.odt 2>/dev/null && echo "✅ ODT: resume.odt"; \
	else \
	    echo "❌ pandoc not installed. Install: sudo apt install pandoc"; \
	fi

# Help
help:
	@echo "Available commands:"
	@echo "  make           - Compile and open PDF"
	@echo "  make pdf       - Compile LaTeX to PDF"
	@echo "  make clean     - Remove temporary files"
	@echo "  make open      - Open the PDF"
	@echo "  make edit      - Edit a section (interactive)"
	@echo "  make personal  - Update personal information"
	@echo "  make sections  - List all section files"
	@echo "  make allformats- Create PDF, DOCX, and ODT"
	@echo "  make help      - Show this help"

# ========== COVER LETTER TARGETS ==========
cover-template:
	@echo "Opening cover letter template..."
	@nano cover-letter/cover_letter.tex

cover-new:
	@./generate_cover_letter.sh

cover-compile:
	@if [ -f "cover-letter/cover_letter.tex" ]; then \
	    echo "Compiling cover letter..."; \
	    cd cover-letter && pdflatex -interaction=nonstopmode cover_letter.tex; \
	    cd ..; \
	    echo "✅ Cover letter: cover-letter/cover_letter.pdf"; \
	else \
	    echo "❌ No cover letter template found. Run 'make cover-new' first."; \
	fi

cover-open:
	@if [ -f "cover-letter/cover_letter.pdf" ]; then \
	    xdg-open cover-letter/cover_letter.pdf 2>/dev/null || \
	    echo "📄 Cover letter: cover-letter/cover_letter.pdf"; \
	else \
	    echo "⚠️  No cover letter PDF. Run 'make cover-compile' first."; \
	fi

# Build both resume and cover letter
all-docs: pdf cover-compile
	@echo "✅ All documents compiled"
	@echo "  Resume: main.pdf"
	@echo "  Cover letter: cover-letter/cover_letter.pdf"

# Clean usage guide files
clean-usage:
	@rm -f USAGE_GUIDE.aux USAGE_GUIDE.log USAGE_GUIDE.out USAGE_GUIDE.toc
	@rm -f USAGE_GUIDE.fls USAGE_GUIDE.fdb_latexmk USAGE_GUIDE.synctex.gz
	@echo "🧹 Cleaned usage guide temporary files"

# Clean everything
clean-all: clean
	@cd cover-letter && rm -f *.aux *.log *.out *.pdf 2>/dev/null || true
	@rm -f USAGE_GUIDE.aux USAGE_GUIDE.log USAGE_GUIDE.out USAGE_GUIDE.toc 2>/dev/null || true
	@rm -f USAGE_GUIDE.fls USAGE_GUIDE.fdb_latexmk 2>/dev/null || true
	@echo "🧹 Cleaned all documents"

# ========== USAGE GUIDE TARGETS ==========
usage-guide:
	@echo "Creating comprehensive usage guide..."
	@if [ -f "USAGE_GUIDE.tex" ]; then \
	    pdflatex -interaction=nonstopmode USAGE_GUIDE.tex; \
	    pdflatex -interaction=nonstopmode USAGE_GUIDE.tex; \
	    if [ -f "USAGE_GUIDE.pdf" ]; then \
	        echo "✅ Usage guide: USAGE_GUIDE.pdf"; \
	        echo "   Pages: $$(pdfinfo USAGE_GUIDE.pdf 2>/dev/null | grep Pages | awk '{print $$2}' || echo 'Unknown')"; \
	    else \
	        echo "❌ Failed to create usage guide. Check USAGE_GUIDE.log"; \
	    fi; \
	else \
	    echo "❌ USAGE_GUIDE.tex not found."; \
	    echo "   Run: curl -O https://example.com/USAGE_GUIDE.tex"; \
	fi

usage-open:
	@if [ -f "USAGE_GUIDE.pdf" ]; then \
	    xdg-open USAGE_GUIDE.pdf 2>/dev/null || \
	    echo "📘 Guide: USAGE_GUIDE.pdf (open manually)"; \
	else \
	    echo "⚠️  No usage guide found. Run 'make usage-guide' first."; \
	fi
