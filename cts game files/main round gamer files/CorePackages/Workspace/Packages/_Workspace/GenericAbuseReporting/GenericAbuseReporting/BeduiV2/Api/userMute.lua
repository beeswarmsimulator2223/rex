-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Api.userMute
-- Decompile time: 3.99 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local ChatMute = require(Parent.ChatMute)
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local FFlagExpChatUseChatMuteStore = SharedFlags.FFlagExpChatUseChatMuteStore
local FFlagAbuseReportVoiceMute = SharedFlags.FFlagAbuseReportVoiceMute

local function voiceMutePlayer(a1, a2) -- Line: 14; upvalues: FFlagAbuseReportVoiceMute (val); types: a1: number
    if FFlagAbuseReportVoiceMute and a2 then
        local participants = a2.participants

        if not participants then
            return
        end

        local v1 = participants[tostring(a1)]

        if v1 and not v1.isMutedLocally then
            a2:ToggleMutePlayer(a1, "igm-report-v2")
        end
    end
end

function muteUser(a1, a2, a3)
    -- Line: 29
    -- upvalues: FFlagExpChatUseChatMuteStore (val), ChatMute (val), FFlagAbuseReportVoiceMute (val)
    -- upvalues: ExpChatShared (val)
    -- types: a1: number, a2: userdata
    if a1 and a2 then
        if a1 == a2.UserId then
            return false
        end

        if FFlagExpChatUseChatMuteStore then
            local mutePlayer = ChatMute.mutePlayer
            local v1 = {userId = tostring(a1)}

            mutePlayer(v1)

            if FFlagAbuseReportVoiceMute and FFlagAbuseReportVoiceMute and a3 then
                local participants = a3.participants

                if participants then
                    v1 = participants[tostring(a1)]

                    if v1 and not v1.isMutedLocally then
                        a3:ToggleMutePlayer(a1, "igm-report-v2")
                    end
                end
            end

            return true
        end

        local context = ExpChatShared.context

        if not context.store or not context.messagesStore then
            return false
        end

        context.messagesStore.muteUser(a1)

        if FFlagAbuseReportVoiceMute and FFlagAbuseReportVoiceMute and a3 then
            local participants_2 = a3.participants

            if participants_2 then
                local v2 = participants_2[tostring(a1)]

                if v2 and not v2.isMutedLocally then
                    a3:ToggleMutePlayer(a1, "igm-report-v2")
                end
            end
        end

        return true
    end

    return false
end

function isUserMuted(a1)
    -- Line: 60
    -- upvalues: FFlagExpChatUseChatMuteStore (val), ChatMute (val), ExpChatShared (val)
    -- types: a1: number
    if not a1 then
        return false
    end

    if FFlagExpChatUseChatMuteStore then
        return ChatMute.isUserIdMuted((tostring(a1)))
    end

    local context = ExpChatShared.context

    if not context.store then
        return false
    end

    if context.messagesStore then
        return context.messagesStore.getMutedUserIds(false)[tostring(a1)] == true
    end

    return false
end

return {isUserMuted = isUserMuted, muteUser = muteUser}