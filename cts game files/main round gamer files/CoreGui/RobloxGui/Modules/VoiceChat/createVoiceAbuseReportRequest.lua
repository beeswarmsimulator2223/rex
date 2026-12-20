-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.createVoiceAbuseReportRequest
-- Decompile time: 3.27 ms

local HttpService = game:GetService("HttpService")
local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)

require(script.Parent.VoiceChatServiceManager)

local getSortedPlayers = (require(script.Parent.VoiceUsersByProximity)).getSortedPlayers

return function(a1, a2, a3)
    -- Line: 21
    -- upvalues: Cryo (val), getSortedPlayers (val), HttpService (val)
    -- types: a1: userdata, a3: table
    local PlayerByUserId = a1:GetPlayerByUserId(a3.abuserUserId)
    local Position = nil

    if PlayerByUserId and PlayerByUserId.Character and PlayerByUserId.Character.PrimaryPart then
        Position = PlayerByUserId.Character.PrimaryPart.Position
    end

    local v1 = #Cryo.Dictionary.values(a2.participants)
    local v2 = 0

    if Position then
        v2 = #getSortedPlayers(a1, a2, Position, 160, nil, PlayerByUserId)
    end

    local v3 = Cryo.List.map(
        a3.sortedPlayerListUserIds,
        function(a1) -- Line: 47
            return {data = tostring(a1)}
        end
    )

    return HttpService:JSONEncode({
        tags = {
            ENTRY_POINT = {valueList = {{data = "in-experience"}}},
            SUBMITTER_USER_ID = {valueList = {{data = tostring(a3.localUserId)}}},
            REPORT_TARGET_USER_ID = {valueList = {{data = tostring(a3.abuserUserId)}}},
            REPORTED_ABUSE_CATEGORY = {valueList = {{data = a3.abuseReason}}},
            REPORTER_COMMENT = {valueList = {{data = a3.abuseComment}}},
            IS_PLACE_VOICE_ENABLED = {valueList = {{data = "true"}}},
            VOICE_USER_IDS_FROM_CLIENT = {valueList = v3},
            IN_EXP_MENU_OPENED_UNIX_MILLI = {valueList = {{data = tostring(a3.inExpMenuOpenedUnixMilli)}}},
            VOICE_CHANNEL_ID = {
                valueList = {
                    {
                        data = tostring(if not game:GetEngineFeature("VoiceChatServiceExposesChannelId") then a2.service:GetGroupId() else a2.service:GetChannelId()),
                    },
                },
            },
            VOICE_USER_COUNT = {valueList = {{data = tostring(v1)}}},
            VOICE_IMPACTED_USER_COUNT = {valueList = {{data = tostring(v2)}}},
            REPORTED_ABUSE_VECTOR = {valueList = {{data = a3.abuseVector}}},
        },
    })
end