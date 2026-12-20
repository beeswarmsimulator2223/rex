-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AdLabel.AdLabel.AdDisclosureTelemetry
-- Decompile time: 1.06 ms

local TelemetryService = game:GetService("TelemetryService")
local u5 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u8 = {
    eventName = "AdDisclosureMenuToggledCounter",
    description = "\t\tCounts the number of times the ad disclosure menu is toggled. \n\t\tCustom field \"isOpened\" indicates whether the menu was opened (true) or closed (false).\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 1, 13},
}
local u15 = {
    eventName = "AdDisclosureWhyThisAdToggledCounter",
    description = "\t\tCounts the number of times the \"Why This Ad\" modal is toggled. \n\t\tCustom field \"isOpened\" indicates whether the modal was opened (true) or closed (false).\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 1, 13},
}
local u22 = {
    eventName = "AdPreferencesLinkClickedCounter",
    description = "\t\tCounts the number of times the ad preferences link is clicked.\n\t",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {26, 1, 13},
}

return {
    logAdDisclosureMenuToggled = function(a1) -- Line: 45; upvalues: TelemetryService (val), u8 (val), u5 (val); types: a1: boolean
        TelemetryService:LogCounter(
            u8,
            {standardizedFields = u5, customFields = {isOpened = a1}},
            1
        )
    end,
    logAdDisclosureWhyThisAdToggled = function(a1) -- Line: 53; upvalues: TelemetryService (val), u15 (val), u5 (val); types: a1: boolean
        TelemetryService:LogCounter(
            u15,
            {standardizedFields = u5, customFields = {isOpened = a1}},
            1
        )
    end,
    logAdPreferencesLinkClicked = function() -- Line: 61; upvalues: TelemetryService (val), u22 (val), u5 (val)
        TelemetryService:LogCounter(
            u22,
            {standardizedFields = u5, customFields = {}},
            1
        )
    end,
}