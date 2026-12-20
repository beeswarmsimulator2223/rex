-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.Flags.FFlagExpChatPresetChatLoadTestEnabled
-- Decompile time: 1.84 ms

local UserInputService = game:GetService("UserInputService")
local FFlagExpChatPresetChatVREnabled = require(script.Parent.FFlagExpChatPresetChatVREnabled)

local function isSupportedPlatform()
    -- Line: 5
    -- upvalues: UserInputService (val), FFlagExpChatPresetChatVREnabled (val)
    if UserInputService.VREnabled then
        return FFlagExpChatPresetChatVREnabled
    end

    return true
end

local EngineFeature = game:DefineFastFlag("ExpChatPresetChatLoadTestEnabled", false)

if EngineFeature then
    EngineFeature = game:GetEngineFeature("TextChatPresetsEnabled")

    if EngineFeature then
        if UserInputService.VREnabled then
            return FFlagExpChatPresetChatVREnabled
        end

        EngineFeature = true
    end
end

return EngineFeature