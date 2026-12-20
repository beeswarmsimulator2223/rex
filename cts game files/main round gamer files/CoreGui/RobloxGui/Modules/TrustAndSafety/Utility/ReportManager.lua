-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TrustAndSafety.Utility.ReportManager
-- Decompile time: 5.41 ms

local CoreGui = game:GetService("CoreGui")
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")

require(CorePackages.Packages.Dash)

local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local createVoiceAbuseReportRequest = require(RobloxGui.Modules.VoiceChat.createVoiceAbuseReportRequest)
local Url = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Url
local Parent = script.Parent.Parent
local Constants = require(Parent.Resources.Constants)
local SendAnalytics = require(Parent.Utility.SendAnalytics)
local SessionUtility = require(Parent.Utility.SessionUtility)

function sendAnalytics(a1, a2, a3, a4)
    -- Line: 36
    -- upvalues: SendAnalytics (val), Constants (val)
    -- types: a1: string, a2: number, a3: string, a4: string?
    SendAnalytics(
        a1,
        Constants.Analytics.ReportSubmittedName,
        {
            reportType = a1,
            reportedEntityId = tostring(a2),
            reportSource = Constants.Analytics.ReportSourceInGame,
            reason = a3,
            abuseVector = a4,
        }
    )
end

function getAbuseVectorFromReportCategory(a1) -- Line: 50; upvalues: Constants (val); types: a1: string
    if a1 == Constants.Category.Voice then
        return "voice"
    end

    if a1 == Constants.Category.Text then
        return "chat"
    end

    return "other"
end

function submitUserAbuseReport(a1, a2)
    -- Line: 59
    -- upvalues: Constants (val), Players (val), createVoiceAbuseReportRequest (val), default (val), Url (val)
    -- upvalues: HttpRbxApiService (val), SessionUtility (val)
    -- types: a1: table
    local u7 = a1.reportCategory == Constants.Category.Voice
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer then
        pcall(function()
            -- Line: 63
            -- upvalues: a1 (val), u7 (val), createVoiceAbuseReportRequest (upval), Players (upval), default (upval)
            -- upvalues: LocalPlayer (val), Url (upval), HttpRbxApiService (upval), Constants (upval)
            -- upvalues: SessionUtility (upval), a2 (val)
            coroutine.wrap(function()
                -- Line: 64
                -- upvalues: a1 (upval), u7 (upval), createVoiceAbuseReportRequest (upval), Players (upval)
                -- upvalues: default (upval), LocalPlayer (upval), Url (upval), HttpRbxApiService (upval)
                -- upvalues: Constants (upval), SessionUtility (upval), a2 (upval)
                local v1 = getAbuseVectorFromReportCategory(a1.reportCategory)

                if not u7 then
                    Players:ReportAbuse(a1.abusingPlayer, a1.reason, a1.comment)
                else
                    local v2 = createVoiceAbuseReportRequest(
                        Players,
                        default,
                        {
                            localUserId = LocalPlayer.UserId,
                            abuserUserId = a1.abusingPlayer.UserId,
                            abuseComment = a1.comment,
                            abuseReason = a1.reason,
                            inExpMenuOpenedUnixMilli = math.floor(a1.beginningTimestamp * 1000),
                            sortedPlayerListUserIds = a1.sortedUserIds,
                            abuseVector = v1,
                        }
                    )

                    if not game:GetEngineFeature("AbuseReportV3") then
                        local v3 = Url.APIS_URL .. "/abuse-reporting/v2/abuse-report"
                        HttpRbxApiService:PostAsyncFullUrl(v3, v2)
                    else
                        Players:ReportAbuseV3(LocalPlayer, v2)
                    end
                end

                sendAnalytics(Constants.Analytics.ReportTypeUser, a1.abusingPlayer.UserId, a1.reason, v1)
                SessionUtility.endAbuseReportSession()

                if a2 then
                    a2()
                end
            end)()
        end)
    end
end

function submitPlaceAbuseReport(a1, a2)
    -- Line: 99
    -- upvalues: RunService (val), Players (val), Constants (val), SessionUtility (val)
    -- types: a1: table
    if a1.placeName ~= "" then
        coroutine.wrap(function()
            -- Line: 101
            -- upvalues: RunService (upval), a1 (val), Players (upval), Constants (upval), SessionUtility (upval)
            -- upvalues: a2 (val)
            if not RunService:IsStudio() then
                local v1 = string.format("User Report: \n    %s \nPlace Title: \n    %s \nPlaceId: \n    %s \nPlace Description: \n    %s \n", a1.comment, a1.placeName, tostring(a1.placeId), a1.placeDescription)
                Players:ReportAbuse(nil, a1.reason, v1)
            end

            sendAnalytics(Constants.Analytics.ReportTypeGame, a1.placeId, a1.reason)
            SessionUtility.endAbuseReportSession()

            if a2 then
                a2()
            end
        end)()
    end
end

return {submitUserAbuseReport = submitUserAbuseReport, submitPlaceAbuseReport = submitPlaceAbuseReport}