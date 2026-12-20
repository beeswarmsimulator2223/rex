-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Helpers.VoiceNudgeUseNewDACopy
-- Decompile time: 2.09 ms

local IXPService = game:GetService("IXPService")
local CorePackages = game:GetService("CorePackages")
local u20 = (require(CorePackages.Workspace.Packages.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local GetFFlagVoiceChatDisruptiveVoiceNudgeForceUseNewDACopy = require(script.Parent.Parent.Flags.GetFFlagVoiceChatDisruptiveVoiceNudgeForceUseNewDACopy)
local u33 = game:DefineFastString("DisruptiveVoiceNudgeVariantIXPLayerName", "Voice.CivilityAndSafety")
local u39 = game:DefineFastString("DisruptiveVoiceNudgeVariantIXPVariableName", "UseNewDACopy")

return function()
    -- Line: 11
    -- upvalues: GetFFlagVoiceChatDisruptiveVoiceNudgeForceUseNewDACopy (val), IXPService (val), u33 (val), u39 (val)
    -- upvalues: u20 (val)
    if GetFFlagVoiceChatDisruptiveVoiceNudgeForceUseNewDACopy() then
        return true
    end

    local success, err = pcall(function() -- Line: 15; upvalues: IXPService (upval), u33 (upval)
        return IXPService:GetUserLayerVariables(u33)
    end)

    if success and err and err[u39] ~= nil then
        IXPService:LogUserLayerExposure(u33)
        u20:debug("Experiment variant for " .. u39 .. ": " .. (tostring(err[u39])))

        return err[u39]
    end

    u20:debug("Failed to get IXP data for layer: " .. u33 .. " with variable: " .. u39)

    return false
end