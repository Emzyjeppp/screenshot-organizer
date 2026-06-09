# 📸 Screenshot Organizer

![Windows](https://img.shields.io/badge/Platform-Windows-blue)
![Batch](https://img.shields.io/badge/Language-Batch-green)
![License](https://img.shields.io/badge/License-MIT-yellow)

> Automatically organize screenshots into folders based on file creation date.

A lightweight Windows Batch Script that helps users organize screenshots and image files automatically into folders sorted by their creation date.

---

# ✨ Features

* Organize screenshots automatically
* Sort files by creation date
* Automatically create date folders
* Prevent duplicate overwrite
* Lightweight and fast
* No installation required

---

# 🖼️ Supported Formats

* `.png`
* `.jpg`
* `.jpeg`
* `.webp`

---

# 📁 Example Structure

## Before

```text id="r8z4pc"
Desktop/
├── Screenshot1.png
├── Screenshot2.png
├── image.jpg
└── wallpaper.webp
```

## After

```text id="h3w7nm"
Screenshots/
├── 2026-06-01/
│   ├── Screenshot1.png
│   └── image.jpg
│
├── 2026-06-02/
│   └── Screenshot2.png
│
└── 2026-06-08/
    └── wallpaper.webp
```

---

# 🚀 Usage

1. Download or copy `organizer.bat`
2. Place the script inside your screenshot folder
3. Run the batch file
4. Screenshots will be organized automatically

---

# ⚙️ How It Works

The script:

1. Scans image files in the current folder
2. Reads each file's creation date
3. Creates folders automatically using:

```text id="t6m5yo"
YYYY-MM-DD
```

4. Moves files into their matching date folders

---

# 🛡️ Safety Features

* Prevents file overwrite
* Skips duplicate filenames automatically
* Keeps original filenames unchanged

---

# 🛠️ Built With

* Windows Batch Script (`.bat`)
* PowerShell date handling
* Native Windows CMD commands

---

# ⚠️ Notes

* Uses file creation date (`Date Created`)
* Works only on Windows
* Some folders may require Administrator permission

---

# 📌 Future Plans

* [ ] Support videos
* [ ] Sort by month/year
* [ ] Drag & drop support
* [ ] GUI version
* [ ] Custom output folder

---

# 🤝 Contributing

Pull requests are welcome.

Feel free to fork this project and improve the script.

---

# 📜 License

This project is licensed under the MIT License.
