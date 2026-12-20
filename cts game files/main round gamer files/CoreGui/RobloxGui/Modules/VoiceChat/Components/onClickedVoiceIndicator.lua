-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Components.onClickedVoiceIndicator
-- Decompile time: 1.73 ms

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Constants = require(CorePackages.Workspace.Packages.VoiceChat).Constants
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local u37 = (require(RobloxGui.Modules.SelfView.Analytics)).new()

return function(a1, a2, a3)
    -- Line: 11
    -- upvalues: Players (val), Constants (val), default (val), u37 (val)
    -- types: a3: string?
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        if a1 == tostring(LocalPlayer.UserId) then
            if a2 == Constants.VOICE_STATE.ERROR then
                default:RejoinPreviousChannel()
                return
            end

            if a2 == Constants.VOICE_STATE.CONNECTING then
                default:ShowVoiceChatLoadingMessage()
                return
            end

            u37:setLastCtx("bubbleChatToggle")
            default:ToggleMic(a3)

            return
        end

        default:ToggleMutePlayer(tonumber(a1), a3)
    end
end