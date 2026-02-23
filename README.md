# NCGSI Beamer theme

Тема Beamer, вынесенная из презентации `qazgrf_en.tex` в отдельный подключаемый стиль.

## Быстрое подключение

1) Положите файл `beamerthemeqazgrf.sty` рядом с вашим `.tex` (или добавьте папку с ним в `TEXINPUTS`).

2) В преамбуле:

```tex
\documentclass[aspectratio=169]{beamer}
\usetheme{ncgsi}

% (опционально) где лежат логотип и фон
\ncgsisetup{
  logo=common/logo.png,
  background=common/background.png
}

\title{My Title}
\author{My Name}
\date{\today}
```

3) Титульный и финальный слайд:

```tex
\begin{document}
\ncgsiTitleFrame

% ... ваши фреймы ...

\ncgsiClosingFrame
\end{document}
```

## Настройки

- `\ncgsisetup{logo=...}` — путь к `logo.png` (если файла нет, логотип просто не рисуется).
- `\ncgsisetup{background=...}` — путь к фоновому изображению (если файла нет, фон отключается).
- `\ncgsisetup{mainrgb=R,G,B}` — основной цвет (по умолчанию `5,54,109`).
- `\ncgsisetup{addrgb=R,G,B}` — дополнительный цвет (по умолчанию `211,149,53`).
- `\ncgsisetup{inter=true|false}` — включить/выключить попытку настроить шрифт Inter.

## Компиляция

- Если вы используете Inter через `fontspec`, компилируйте `xelatex` или `lualatex`.
- Если компилируете `pdflatex`, тема работает, но Inter автоматически не включается.

## Установка (скриптом)

Установка в личное дерево TeX (TeX Live обычно ищет там автоматически):

```bash
chmod +x scripts/install.sh
./scripts/install.sh
```

Опционально установить ассеты из директории `common/` в TEXMF (тогда пути в `\ncgsisetup{...}` надо указывать явно):

```bash
./scripts/install.sh --with-assets
```

Удаление:

```bash
chmod +x scripts/uninstall.sh
./scripts/uninstall.sh
```
