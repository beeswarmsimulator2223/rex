-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChatPrompt.Helpers.getMicDeeplinkDirections
-- Decompile time: 1.11 ms

local CorePackages = game:GetService("CorePackages")
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local u13 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.AndroidWithDeeplink")
local u17 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.WindowsWithDeeplink")
local u21 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.AndroidWithoutDeeplink")
local u25 = RobloxTranslator:FormatByKey("Feature.SettingsHub.Prompt.WindowsWithoutDeeplink")

return function(a1, a2)
    -- Line: 12
    -- upvalues: u13 (val), u21 (val), u17 (val), u25 (val)
    -- types: a1: boolean, a2: table
    local Platform = a2:GetPlatform()

    if Platform == Enum.Platform.Android then
        if a1 then
            return u13
        end

        return u21
    end

    if Platform ~= Enum.Platform.Windows then
        return nil
    end

    if a1 then
        return u17
    end

    return u25
end