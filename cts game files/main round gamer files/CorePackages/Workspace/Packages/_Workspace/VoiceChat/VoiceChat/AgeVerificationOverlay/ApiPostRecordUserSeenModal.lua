-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.AgeVerificationOverlay.ApiPostRecordUserSeenModal
-- Decompile time: 3.61 ms

local VoiceChat = script:FindFirstAncestor("VoiceChat")
local PostRecordUserSeenModal = require(VoiceChat.AgeVerificationOverlay.PostRecordUserSeenModal)
local Parent = VoiceChat.Parent
local Promise = require(Parent.Promise)
local PerformFetch = require(Parent.Http).PerformFetch

return {
    KeyMapper = "luaapp.recorduserseenmodalupsell",
    Fetch = function(a1) -- Line: 13; upvalues: PerformFetch (val), PostRecordUserSeenModal (val), Promise (val)
        return PerformFetch.Single(
            "luaapp.recorduserseenmodalupsell",
            function(a1_2) -- Line: 14; upvalues: PostRecordUserSeenModal (upval), a1 (val), Promise (upval)
                return (PostRecordUserSeenModal(a1)):andThen(function(a1) -- Line: 15; upvalues: Promise (upval)
                    if a1.responseBody ~= nil and a1.responseCode == 200 then
                        return (Promise.resolve())
                    end

                    return (Promise.reject())
                end)
            end
        )
    end,
    GetFetchingStatus = function(a1) -- Line: 22; upvalues: PerformFetch (val)
        return PerformFetch.GetStatus(a1, "luaapp.recorduserseenmodalupsell")
    end,
}