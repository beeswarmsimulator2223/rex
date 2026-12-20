-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.VoiceStateContext
-- Decompile time: 3.60 ms

local Ended

if not game:GetEngineFeature("VoiceChatSupported") then
    Ended = nil
else
    Ended = Enum.VoiceChatState.Ended

    if not Ended then
        Ended = nil
    end
end

local u9 = {voiceEnabled = false, voiceState = Ended}
local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local React = require(CorePackages.Packages.React)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local u37 = React.createContext(u9)

return {
    Provider = function(a1) -- Line: 49; upvalues: React (val), u9 (val), default (val), Ended (val), u37 (val)
        local u4, u5 = React.useState(u9)

        local function updateVoiceState(a1, a2) -- Line: 52; upvalues: u4 (val), u5 (val)
            if a2 ~= u4.voiceState then
                u5({voiceEnabled = a2 ~= Enum.VoiceChatState.Ended, voiceState = a2})
            end
        end

        React.useEffect(
            function()
                -- Line: 62
                -- upvalues: default (upval), u4 (val), u5 (val), updateVoiceState (val), Ended (upval)
                local u0 = true
                local u1 = nil

                if game:GetEngineFeature("VoiceChatSupported") then
                    ((default:asyncInit()):andThen(function()
                        -- Line: 67
                        -- upvalues: u0 (ref), default (upval), u4 (upval), u5 (upval), u1 (ref)
                        -- upvalues: updateVoiceState (upval)
                        if u0 then
                            default:SetupParticipantListeners()

                            local v1 = default:getService()

                            if v1 then
                                local VoiceChatState = v1.VoiceChatState

                                if VoiceChatState ~= u4.voiceState then
                                    local v2 = VoiceChatState ~= Enum.VoiceChatState.Ended
                                    u5({voiceEnabled = v2, voiceState = VoiceChatState})
                                end

                                u1 = v1.StateChanged:Connect(updateVoiceState)
                            end
                        end
                    end)):catch(function() -- Line: 77; upvalues: Ended (upval), u4 (upval), u5 (upval)
                        local v1 = Ended

                        if v1 ~= u4.voiceState then
                            local v2 = v1 ~= Enum.VoiceChatState.Ended
                            u5({voiceEnabled = v2, voiceState = v1})
                        end
                    end)
                end

                return function() -- Line: 82; upvalues: u0 (ref), u1 (ref)
                    u0 = false

                    if u1 then
                        u1:Disconnect()

                        u1 = nil
                    end
                end
            end,
            {}
        )

        return React.createElement(
            u37.Provider,
            {value = u4},
            a1.children
        )
    end,
    Consumer = u37.Consumer,
    Context = u37,
    withVoiceState = function(a1) -- Line: 100; upvalues: React (val), u37 (val)
        return React.createElement(
            u37.Consumer,
            {render = a1}
        )
    end,
}