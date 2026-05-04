# DCM в JPG на Windows

Это Windows-версия конвертера DICOM/DCM в JPG.

По умолчанию скрипт применяет DICOM-окно яркости/контраста (`WindowCenter` / `WindowWidth`) через DCMTK `dcm2img +Wi 1`. Для КТ это дает нормальный черно-белый контраст вместо плоской серой картинки. Если в файле нет окна, скрипт автоматически пробует авто-контраст `+Wn`.

## Установка DCMTK

```powershell
cd "C:\Users\court\Documents\New project 4\dicom-to-jpeg-converter"
.\install-dcmtk-windows.ps1
```

DCMTK будет скачан локально в папку `tools`. Системный `PATH` менять не нужно.

## Как запустить

Самый простой вариант: перетащите папку с DCM-файлами на файл `convert-dcm-to-jpg.bat`.

Или запустите через PowerShell:

Откройте PowerShell и выполните:

```powershell
cd "C:\Users\court\Documents\New project 4\dicom-to-jpeg-converter"
.\convert-dcm-to-jpg.ps1 "C:\путь\к\папке\с\dcm"
```

JPG-файлы появятся в подпапке `jpg` внутри папки с DICOM-файлами.

Можно указать отдельную папку вывода:

```powershell
.\convert-dcm-to-jpg.ps1 "C:\путь\к\папке\с\dcm" "C:\путь\для\jpg"
```

Если PowerShell запретит запуск скриптов, используйте одноразовый запуск:

```powershell
powershell -ExecutionPolicy Bypass -File ".\convert-dcm-to-jpg.ps1" "C:\путь\к\папке\с\dcm"
```

Для файлов без корректного DICOM-окна можно принудительно включить авто-контраст:

```powershell
.\convert-dcm-to-jpg.ps1 "C:\путь\к\папке\с\dcm" -WindowMode AutoMinMax
```
