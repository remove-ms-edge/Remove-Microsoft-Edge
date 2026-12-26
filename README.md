# Remove-Microsoft-Edge v2.3 — PowerShell Edge Hygiene Toolkit

**Remove-Microsoft-Edge** (`v2.3`) discovers native Chromium Edge installer binaries across Windows 10/11 24H2 builds, disables automatic `EdgeUpdate` re-installation tasks, and preserves the **WebView2** runtime required by desktop apps.

<img width="738" height="252" alt="images1" src="https://github.com/user-attachments/assets/b962e2fa-e4dd-4a32-a606-690424638d40" />

## Windows 24H2 Edge Removal and WebView2 Retention

Inspect installed Edge packages safely in `-DryRun` mode before applying changes to scheduled tasks or browser caches.

- **WebView2 Safe Default**: Keeps `MicrosoftEdgeWebView2` intact unless explicitly requested otherwise.
- **24H2 Installer Discovery**: Resolves current `setup.exe` version directories cleanly without hardcoded paths.
- **Scheduled Task Hygiene**: Lists `MicrosoftEdgeUpdateTaskMachine*` jobs for transparent auditing.

<img width="899" height="556" alt="images2" src="https://github.com/user-attachments/assets/3abe2813-293d-4ca5-b519-c497b1e1b241" />

## PowerShell Policy Hygiene and Dry-Run Inspector

Run `files/scripts/Invoke-EdgeAudit.ps1 -DryRun` on PowerShell 5.1 or 7+ to inspect Edge and WebView2 paths without mutating the system.

<img width="700" height="410" alt="images3" src="https://github.com/user-attachments/assets/8725e9eb-1166-42c7-a3fc-90519406074a" />

### Usage

```powershell
pwsh ./scripts/Invoke-EdgeAudit.ps1 -KeepWebView2 -DryRun
```
<img width="739" height="415" alt="images4" src="https://github.com/user-attachments/assets/9d3e526a-7d1c-4622-bd98-d3935f7ea92a" />
