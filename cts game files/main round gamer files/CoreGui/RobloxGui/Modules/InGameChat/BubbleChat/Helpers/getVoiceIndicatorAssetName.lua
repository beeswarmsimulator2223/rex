-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Helpers.getVoiceIndicatorAssetName
-- Decompile time: 0.90 ms

local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local getFFlagEnableShimmeringIconLegacyChatService = require(Modules.Flags.getFFlagEnableShimmeringIconLegacyChatService)

return function(a1, a2, a3)
    -- Line: 5
    -- upvalues: getFFlagEnableShimmeringIconLegacyChatService (val)
    -- types: a2: number, a3: string
    if getFFlagEnableShimmeringIconLegacyChatService() and a1 == "Connecting" then
        return "icons/controls/voice/" .. a3 .. "_0_dark"
    end

    if a1 ~= "Muted" and a1 ~= "LOCAL_MUTED" then
        if a1 ~= "Inactive" and a1 ~= "Connecting" then
            if a1 == "Talking" then
                return "icons/controls/voice/"
                    .. a3 .. "_" .. (tostring(math.floor(a2 * 5 + 0.5) * 20)) .. "_light"
            end

            return "icons/controls/voice/" .. a3 .. "_error_light"
        end

        return "icons/controls/voice/" .. a3 .. "_0_light"
    end

    return "icons/controls/voice/" .. a3 .. "_off_light"
end