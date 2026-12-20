-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getVoiceIndicatorAssetName
-- Decompile time: 2.00 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local GetFFlagExpChatEnableVoiceReverseNudge = require(ExpChat.Flags.GetFFlagExpChatEnableVoiceReverseNudge)

return function(a1, a2, a3, a4)
    -- Line: 4
    -- upvalues: GetFFlagExpChatEnableVoiceReverseNudge (val)
    -- types: a2: number, a3: string, a4: boolean
    if a1 == "Connecting" then
        return "icons/controls/voice/" .. a3 .. "_0_dark"
    end

    if a1 ~= "Muted" and a1 ~= "LOCAL_MUTED" then
        if a1 ~= "Inactive" and a1 ~= "Connecting" then
            if a1 ~= "Talking" then
                return "icons/controls/voice/" .. a3 .. "_error_light"
            end

            local v1 = math.floor(a2 * 5 + 0.5) * 20
            local v2 = "icons/controls/voice/" .. a3 .. "_" .. (tostring(v1)) .. "_light"

            if GetFFlagExpChatEnableVoiceReverseNudge() then
                return "icons/controls/voice/"
                    .. (if not a4 then "" else "red_") .. a3 .. "_" .. (tostring(v1)) .. "_light"
            end

            return v2
        end

        return "icons/controls/voice/" .. a3 .. "_0_light"
    end

    return "icons/controls/voice/" .. a3 .. "_off_light"
end