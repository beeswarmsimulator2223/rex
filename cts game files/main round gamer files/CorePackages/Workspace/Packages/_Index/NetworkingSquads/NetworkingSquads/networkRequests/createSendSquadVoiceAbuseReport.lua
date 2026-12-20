-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingSquads.NetworkingSquads.networkRequests.createSendSquadVoiceAbuseReport
-- Decompile time: 1.79 ms

local Parent = script:FindFirstAncestor("NetworkingSquads").Parent
local Cryo = require(Parent.Cryo)
local Url = require(Parent.Http).Url

require(script.Parent.Parent.networkingSquadTypes)

return function(a1) -- Line: 9; upvalues: Cryo (val), Url (val)
    return (a1.roduxNetworking.POST(
        "SendSquadVoiceAbuseReport",
        function(a1, a2) -- Line: 14; upvalues: Cryo (upval), Url (upval)
            assert(a2.voiceChannelId, "Missing voiceChannelId")

            local v1 = Cryo.List.map(
                a2.voiceUserIds,
                function(a1) -- Line: 17
                    return {data = tostring(a1)}
                end
            )
            local v2 = {
                ENTRY_POINT = {valueList = {{data = "party"}}},
                SUBMITTER_USER_ID = {valueList = {{data = a2.submitterUserId}}},
                REPORT_TARGET_USER_ID = {valueList = {{data = a2.abuserUserId}}},
                REPORTED_ABUSE_CATEGORY = {valueList = {{data = a2.abuseReason}}},
                REPORTER_COMMENT = {valueList = {{data = a2.abuseComment}}},
                IS_PLACE_VOICE_ENABLED = {valueList = {{data = "true"}}},
                VOICE_USER_IDS_FROM_CLIENT = {valueList = v1},
                IN_EXP_MENU_OPENED_UNIX_MILLI = {
                    valueList = {{data = tostring((math.floor(a2.reportBeginTimestampMs)))}},
                },
                VOICE_CHANNEL_ID = {valueList = {{data = a2.voiceChannelId}}},
                VOICE_USER_COUNT = {valueList = {{data = tostring(a2.voiceUserCount)}}},
                VOICE_IMPACTED_USER_COUNT = {valueList = {{data = "0"}}},
                REPORTED_ABUSE_VECTOR = {valueList = {{data = "voice"}}},
            }

            return (((a1(Url.APIS_URL):path("abuse-reporting")):path("v2")):path("abuse-report")):body({tags = v2})
        end
    ))
end