-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChatPrompt.Helpers.getPrimingText
-- Decompile time: 0.87 ms

local CorePackages = game:GetService("CorePackages")
local u13 = require(CorePackages.Workspace.Packages.RobloxTranslator):FormatByKey("Feature.SettingsHub.Prompt.RestartOnMicAccessChange")

return function(a1) -- Line: 14; upvalues: u13 (val); types: a1: table
    if a1:GetPlatform() == Enum.Platform.Android then
        return "<b>" .. u13 .. "</b>"
    end

    return nil
end