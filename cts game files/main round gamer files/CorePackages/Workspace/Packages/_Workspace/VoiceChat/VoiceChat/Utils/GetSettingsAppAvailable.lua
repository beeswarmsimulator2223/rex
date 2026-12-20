-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.Utils.GetSettingsAppAvailable
-- Decompile time: 4.47 ms

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local dependencies = require(VoiceChat.dependencies)
local SharedFlags = dependencies.SharedFlags
local default = dependencies.LinkingProtocol.LinkingProtocol.default
local SettingsRoute = dependencies.LinkingProtocol.Enums.SettingsRoute
local FFlagEnableRetryForLinkingProtocolFetch = SharedFlags.FFlagEnableRetryForLinkingProtocolFetch
local FIntLinkingProtocolFetchRetries = SharedFlags.FIntLinkingProtocolFetchRetries
local FIntLinkingProtocolFetchTimeoutMS = SharedFlags.FIntLinkingProtocolFetchTimeoutMS

return function()
    -- Line: 20
    -- upvalues: FFlagEnableRetryForLinkingProtocolFetch (val), FIntLinkingProtocolFetchRetries (val), default (val)
    -- upvalues: SettingsRoute (val), FIntLinkingProtocolFetchTimeoutMS (val)
    local u35 = false
    local u36 = false

    if not FFlagEnableRetryForLinkingProtocolFetch then
        local v1, v2 = default:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
        u35 = v1
        u36 = v2
    else
        local v3

        for i = 0, FIntLinkingProtocolFetchRetries do
            v3 = task.spawn(function()
                -- Line: 26
                -- upvalues: u35 (ref), u36 (ref), default (upval), SettingsRoute (upval)
                local v1, v2 = default:supportsSwitchToSettingsApp(SettingsRoute.Microphone):await()
                u35 = v1
                u36 = v2
            end)
            task.wait(FIntLinkingProtocolFetchTimeoutMS / 1000)
            task.cancel(v3)

            if u36 ~= nil then
                return u35 and u36 == true
            end
        end
    end

    return u35 and u36 == true
end