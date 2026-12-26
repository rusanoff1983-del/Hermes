# Handy Dictation для Hermes Desktop

[English](README.md)

Неофициальный плагин добавляет кнопку микрофона Handy рядом с полем ввода. Речь распознаёт установленная Handy с её текущей моделью и настройками. Плагин не добавляет облачных API и не отправляет сообщение: текст вставляет сама Handy.

**Требования:** Windows, локальный Hermes Desktop с Hermes CLI и поддержкой Desktop Plugins. Этот мост не предназначен для macOS, Linux или удалённого Hermes. Сама Handy доступна на Windows, macOS и Linux.

## Установка

1. **Сначала установи [Handy для Windows](https://github.com/cjpais/Handy/releases/latest)** для текущего пользователя. Запусти Handy, выбери модель и проверь диктовку по её горячей клавише.
2. **Затем установи плагин.** Скачай [ZIP репозитория](https://github.com/rusanoff1983-del/Hermes/archive/refs/heads/main.zip), распакуй его и запусти `plugins/handy-dictation/install.bat`.
3. В Hermes Desktop нажми `Ctrl + K` и выбери **Reload desktop plugins**. Нажми кнопку Handy, скажи фразу и нажми кнопку снова. До отправки проверь текст в черновике.

Кнопка вызывает `handy.exe --toggle-transcription`. Установщик ищет Handy по пути `%LOCALAPPDATA%\Handy\handy.exe` и не перезаписывает отличающиеся файлы плагина.

Чтобы отключить интеграцию, выполни `hermes plugins disable handy-dictation`. Чтобы также убрать кнопку, убери папку `desktop-plugins/handy-dictation` из домашнего каталога Hermes и перезагрузи плагины. Сама Handy продолжит работать.

## Авторы

- **Handy:** [CJ Pais и участники проекта](https://github.com/cjpais/Handy), [лицензия MIT](https://github.com/cjpais/Handy/blob/main/LICENSE).
- **Интеграция для Hermes:** [rusanoff1983-del](https://github.com/rusanoff1983-del). Плагин не включает Handy или её модели.
