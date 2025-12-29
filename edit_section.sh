#!/bin/bash
echo "=== Edit Resume Section ==="
echo ""
echo "Which section would you like to edit?"
echo "1. Summary"
echo "2. Experience"
echo "3. Skills"
echo "4. Projects"
echo "5. Education"
echo "6. Optional sections"
echo ""
read -p "Enter choice (1-6): " choice

case $choice in
    1) nano sections/summary.tex ;;
    2) nano sections/experience.tex ;;
    3) nano sections/skills.tex ;;
    4) nano sections/projects.tex ;;
    5) nano sections/education.tex ;;
    6) nano sections/optional.tex ;;
    *) echo "Invalid choice" ;;
esac
echo "✅ Section updated. Run 'make pdf' to see changes."
