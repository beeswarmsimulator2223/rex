-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.logOpened
-- Decompile time: 1.62 ms

require(script.Parent.AccountSettingsPage)

local u5 = {
    eventName = "AccountSettingsEntryPointOpened",
    description = "An account settings page opened from AccountSettingsEntryPoints.openAccountSettings, by calling surface (surface_key), page and presentation (Webview, QrCode or ExternalBrowser).",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2026, 12, 10},
}

return function(a1, a2, a3, a4) -- Line: 28; upvalues: u5 (val); types: a2: string?, a3: string, a4: userdata?
    (a4 or game:GetService("TelemetryService")):LogCounter(
        u5,
        {
            customFields = {
                surface_key = if type(a2) ~= "string" then "None" else if a2 == "" then "None" else a2,
                page = a1,
                presentation = a3,
            },
        }
    )
end