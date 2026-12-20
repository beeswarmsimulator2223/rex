-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.OptInStatus.ApiFetchVoiceChatOptInStatus
-- Decompile time: 5.59 ms

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local GetVoiceChatOptInStatus = require(VoiceChat.OptInStatus.GetVoiceChatOptInStatus)
local SetVoiceChatOptInStatus = require(VoiceChat.OptInStatus.SetVoiceChatOptInStatus)
local Parent = VoiceChat.Parent
local Promise = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch
local Logging = (require(Parent.AppCommonLib)).Logging

return {
    KeyMapper = "luaapp.voicechatoptinstatus",
    Fetch = function(a1)
        -- Line: 16
        -- upvalues: PerformFetch (val), GetVoiceChatOptInStatus (val), SetVoiceChatOptInStatus (val), Promise (val)
        -- upvalues: Logging (val)
        return PerformFetch.Single(
            "luaapp.voicechatoptinstatus",
            function(a1_2)
                -- Line: 17
                -- upvalues: GetVoiceChatOptInStatus (upval), a1 (val), SetVoiceChatOptInStatus (upval), Promise (upval)
                -- upvalues: Logging (upval)
                return (GetVoiceChatOptInStatus(a1)):andThen(function(a1)
                    -- Line: 18
                    -- upvalues: a1_2 (val), SetVoiceChatOptInStatus (upval), Promise (upval), Logging (upval)
                    local responseBody = a1.responseBody

                    if responseBody ~= nil and responseBody.isUserOptIn ~= nil then
                        a1_2:dispatch((SetVoiceChatOptInStatus(responseBody.isUserOptIn)))
                        return Promise.resolve(a1)
                    end

                    Logging.warn("Response from GetVoiceChatOptInStatus is malformed!")

                    return Promise.reject({HttpError = Enum.HttpError.OK})
                end)
            end
        )
    end,
    GetFetchingStatus = function(a1) -- Line: 31; upvalues: PerformFetch (val)
        return PerformFetch.GetStatus(a1, "luaapp.voicechatoptinstatus")
    end,
}