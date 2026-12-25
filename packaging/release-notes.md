# 充电上限 3.3.3

- 新增「恢复系统控制」：停止自动充电、放电和应用接管，保留设置及记录。
- 正常退出前接回电源、释放帮手的充电限制，并在能确认软件曾修改时恢复之前的系统上限；不覆盖后来由用户或系统修改的值。
- 重新启用充电管理可恢复原计划。主动交还控制的选择跨重启保留。
- 恢复失败时明确提示并允许重试，不假装成功。旧版本未记录的原始系统上限无法追溯，交还后可在系统设置中手动选择。
- 更新或重新打开不再强制终止恢复尚未完成的旧进程，复位时核对全部帮手控制状态。

安装包文件名统一为 MacFullBar（arm64/Intel，DMG/PKG），应用内标识、安装位置和数据目录不变。覆盖安装即可。PKG 会更新已安装的帮手；DMG 用户如有旧帮手请按提示更新。

## 繁體中文

安裝包檔名統一為 MacFullBar，原有應用程式識別及資料目錄不變。新增「恢復系統控制」，結束時釋放放電幫手並恢復可確認的先前系統充電上限。不覆蓋使用者後來的變更，保留設定及記錄，失敗時提示重試。 更新或重新開啟不再強制終止尚未完成恢復的舊程序，並核對全部幫手控制狀態。

## English

- Restore system control from the app or menu bar.
- On normal quit, release the helper's charging and discharge controls and restore a known previous native limit without overwriting later external changes.
- Preserve settings and allow resuming charge management. Explicitly paused control remains paused across launches.
- Report restoration failures. A previous native limit not recorded by an old version cannot be reconstructed.
- Relaunch only after normal termination, without force-killing an app that has not completed restoration; check all helper control states.

Installer filenames now use MacFullBar for both architectures; the bundle identity and data path are unchanged. Install over the existing app; update the installed helper when prompted.
