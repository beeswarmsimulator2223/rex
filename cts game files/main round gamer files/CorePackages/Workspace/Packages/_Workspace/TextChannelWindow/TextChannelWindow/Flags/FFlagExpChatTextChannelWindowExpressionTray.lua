-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.Flags.FFlagExpChatTextChannelWindowExpressionTray
-- Decompile time: 1.34 ms

local UserInputService = game:GetService("UserInputService")
local FFlagDebugExpChatTextChannelWindowStaticExpressions = require(script.Parent.FFlagDebugExpChatTextChannelWindowStaticExpressions)
local u15 = game:DefineFastFlag("ExpChatPresetChatVREnabled", false)
local v1 = game:DefineFastFlag("ExpChatTextChannelWindowExpressionTray", false)

local function isSupportedPlatform() -- Line: 9; upvalues: UserInputService (val), u15 (val)
    if UserInputService.VREnabled then
        return u15
    end

    return true
end

local v2 = v1

if v2 then
    if not game:GetEngineFeature("TextChatPresetsEnabled") then
        v2 = FFlagDebugExpChatTextChannelWindowStaticExpressions

        if not v2 then
            return v2
        end
    end

    if UserInputService.VREnabled then
        return u15
    end

    v2 = true
end

return v2