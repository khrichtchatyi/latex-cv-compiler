# LaTeX CV Compiler

A streamlined, automated system for creating professional CVs/resumes using LaTeX with automated PDF generation via GitHub Actions.

[![CV Build](https://img.shields.io/github/actions/workflow/status/khrichtchatyi/latex-cv-compiler/build-and-release.yml?label=CV%20Build)](https://github.com/khrichtchatyi/latex-cv-compiler/actions/workflows/build-and-release.yml)
[![Latest Release](https://img.shields.io/github/v/release/khrichtchatyi/latex-cv-compiler?include_prereleases&label=Latest%20PDF)](https://github.com/khrichtchatyi/latex-cv-compiler/releases/tag/cv-latest)

## 📋 Overview

This project provides a complete LaTeX template and automated workflow for maintaining your professional CV/resume. Simply update your CV content in LaTeX, push to GitHub, and get an automatically compiled PDF ready to share.

### Key Features

- **Custom LaTeX Template**: Professional CV template with clean typography and layout
- **Automated PDF Generation**: GitHub Actions workflow compiles your CV automatically when you update it
- **Continuous Deployment**: Each update to your CV is automatically released as a downloadable PDF
- **Version Control**: Full history of your CV changes using Git

## 🚀 Getting Started

### Prerequisites

For local development:
- LaTeX distribution (TeX Live, MiKTeX, etc.)
- Git for version control

### Quick Start

1. **Fork or clone this repository**
   ```bash
   git clone https://github.com/khrichtchatyi/latex-cv-compiler.git
   cd latex-cv-compiler
   ```

2. **Edit your CV**
   - Update `cv.tex` with your personal information, experience, education, etc.
   - Customize the style in `style.cls` if needed

3. **Compile locally** (optional)
   ```bash
   pdflatex cv.tex
   ```

4. **Push changes to GitHub**
   ```bash
   git add .
   git commit -m "Update CV content"
   git push
   ```

5. **Download your compiled PDF**
   - After pushing changes, GitHub Actions will automatically compile your CV
   - Get the latest PDF from the [Releases page](https://github.com/khrichtchatyi/latex-cv-compiler/releases/tag/cv-latest)

## 📄 File Structure

```
latex-cv-compiler/
├── cv.tex               # Main CV content
├── style.cls            # LaTeX class file for styling
├── photo.jpeg           # Your profile photo (if used)
├── .github/workflows/   # GitHub Actions workflow configuration
├── LICENSE              # MIT License
└── README.md            # Project documentation
```

## 🔧 Customization

### Editing Your CV

The main content of your CV is in `cv.tex`. Here you can update:
- Personal information
- Work experience
- Education
- Skills and certifications
- Publications and projects

### Styling Options

The template uses a custom LaTeX class file (`style.cls`) that provides:
- Clean typography
- Customizable colors
- Professional layout with optional photo
- Hyperlinked contact information

### Workflow Configuration

The GitHub Actions workflow automatically:
1. Compiles your LaTeX document to PDF when changes are pushed
2. Creates a new release with the latest PDF
3. Makes it available for download

## 📱 Using Your CV

- **Download Link**: Share the direct download link to your latest CV
- **Embedding**: Embed the PDF link in your personal website or LinkedIn profile
- **Version History**: Access previous versions through GitHub release history

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Submit pull requests with improvements
- Create issues for bugs or feature requests
- Share your customizations and enhancements

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
