#Requires AutoHotkey v1.1.0+
;==============================================================
; fileTimeToLocalDateTime — Converts a FILETIME value to a local datetime (YYYYMMDDHH24MISS)
;
; GitHub: https://github.com/SevenKeyboard/file-time-to-local-date-time
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_fileTimeToLocalDate
{
    static _ := VersionManager_fileTimeToLocalDate._init()
    _init()    {
        global
        FILETIMETOLOCALDATE_VERSION := "1.0.0"
    }
}
fileTimeToLocalDateTime(fileTime)    {
    dllCall("Kernel32.dll\FileTimeToLocalFileTime", "Int64*",fileTime, "Int64*",localFileTime)
    localDateTime := 16010101000000
    localDateTime += localFileTime//10000000, S
    return localDateTime
}