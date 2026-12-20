-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.reportHelper
-- Decompile time: 19.46 ms

local v1
local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local GetHumanoidDescription = require(Parent.GetHumanoidDescription)
local Promise = require(Parent.Promise)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local appendReportAnythingTags_2 = require(GenericAbuseReporting.BeduiV2.Utils.appendReportAnythingTags)
local FFlagEnableChatReportingTextChannelTag = require(Parent.SharedFlags).FFlagEnableChatReportingTextChannelTag
local GetFFlagGetHumanoidDescriptionUpdatesV2E = require(Parent.SharedFlags).GetFFlagGetHumanoidDescriptionUpdatesV2E
local FFlagAbuseReportForwardCustomTagFields = require(GenericAbuseReporting.Flags.FFlagAbuseReportForwardCustomTagFields)
local FFlagGenericAbuseReportingAvatarHumanoidDescription = require(GenericAbuseReporting.Flags.FFlagGenericAbuseReportingAvatarHumanoidDescription)
local appendReportAnythingTags = appendReportAnythingTags_2.appendReportAnythingTags
local getHumanoidDescription = GetHumanoidDescription.getHumanoidDescription

local function tag(a1) -- Line: 55; types: a1: string?
    if not a1 then
        return nil
    end

    return {valueList = {{data = a1}}}
end

local function isAllCapsKey(a1) -- Line: 62; types: a1: string
    local v1 = false

    if typeof(a1) == "string" then
        v1 = string.match(a1, "^[A-Z_][A-Z0-9_]*$") ~= nil
    end

    return v1
end

local function appendCustomTagFields(a1, a2) -- Line: 66; upvalues: tag (val); types: a1: table
    local v1
    local custom = a2.data.custom

    if not custom then
        return
    end

    for k, v in pairs(custom) do
        v1 = false

        if typeof(k) == "string" then
            v1 = string.match(k, "^[A-Z_][A-Z0-9_]*$") ~= nil
        end

        if v1 then
            v1 = typeof(v)

            if v1 == "string" or v1 == "number" or v1 == "boolean" then
                v2[k] = (tag((tostring(v))))
            end
        end
    end
end

local function buildVoiceReport(a1, a2)
    -- Line: 83
    -- upvalues: Players (val), tag (val), FFlagAbuseReportForwardCustomTagFields (val), appendCustomTagFields (val)
    -- upvalues: HttpService (val)
    -- types: a2: table?
    local v1 = {}

    if a2 then
        for i, v in ipairs(a2.sortedPlayerListUserIds) do
            table.insert(
                v1,
                {data = tostring(v)}
            )
        end
    end

    local LocalPlayer = Players.LocalPlayer
    local v2 = {ENTRY_POINT = tag("in-experience")}
    v2.SUBMITTER_USER_ID = tag((tostring(LocalPlayer and LocalPlayer.UserId or 0)))
    v2.REPORT_TARGET_USER_ID = tag(a1.data.targetIdStr)
    v2.REPORTED_ABUSE_CATEGORY = tag(a1.data.category)
    v2.REPORTER_COMMENT = tag(a1.data.comment or "")
    v2.IS_PLACE_VOICE_ENABLED = tag("true")
    v2.VOICE_USER_IDS_FROM_CLIENT = {valueList = v1}
    v2.IN_EXP_MENU_OPENED_UNIX_MILLI = tag((tostring(a2 and a2.menuOpenedUnixMilli or 0)))
    v2.VOICE_CHANNEL_ID = tag(a2 and a2.channelId or "")
    v2.VOICE_USER_COUNT = tag((tostring(a2 and a2.voiceUserCount or 0)))
    v2.VOICE_IMPACTED_USER_COUNT = tag((tostring(a2 and a2.voiceImpactedUserCount or 0)))
    v2.REPORTED_ABUSE_VECTOR = tag(a1.data.abuseVector)

    if FFlagAbuseReportForwardCustomTagFields then
        appendCustomTagFields(v2, a1)
    end

    return HttpService:JSONEncode({tags = v2})
end

local function buildChatReport(a1, a2)
    -- Line: 114
    -- upvalues: Players (val), tag (val), FFlagEnableChatReportingTextChannelTag (val)
    -- upvalues: FFlagAbuseReportForwardCustomTagFields (val), appendCustomTagFields (val)
    -- types: a2: table
    local LocalPlayer = Players.LocalPlayer
    local messageId = a2.targetMessages
        and a2.targetMessages[1] and a2.targetMessages[1].messageId
        or ""
    local presetId = a2.targetMessages
        and a2.targetMessages[1] and a2.targetMessages[1].presetId
        or nil
    local presetChatVersion = a2.targetMessages
        and a2.targetMessages[1] and a2.targetMessages[1].presetChatVersion
        or nil
    local v1 = {}
    local v2 = {ENTRY_POINT = tag("in-experience")}
    v2.SUBMITTER_USER_ID = tag((tostring(LocalPlayer and LocalPlayer.UserId or 0)))
    v2.REPORT_TARGET_USER_ID = tag(a1.data.targetIdStr)
    v2.REPORTED_ABUSE_CATEGORY = tag(a1.data.category)
    v2.REPORTER_COMMENT = tag(a1.data.comment or "")
    v2.REPORTED_ABUSE_VECTOR = tag(a1.data.abuseVector)
    v2.REPORT_TARGET_MESSAGE_ID = tag(messageId)
    v2.PRESET_ID = tag(presetId)
    v2.PRESET_CHAT_VERSION = tag(presetChatVersion)
    v2.VARIANT = tag("IGM_CLRv2")
    v1.tags = v2

    if FFlagEnableChatReportingTextChannelTag then
        local targetMessages = a2.targetMessages
            and a2.targetMessages[1] and a2.targetMessages[1].channel
        local Name = if not targetMessages then "RBXGlobal" else targetMessages.Name
        v1.tags.IN_GAME_CHAT_TEXT_CHANNEL = tag(Name)
    end

    if FFlagAbuseReportForwardCustomTagFields then
        appendCustomTagFields(v1.tags, a1)
    end

    return v1
end

local function getTargetHumanoidDescription(a1, a2)
    -- Line: 157
    -- upvalues: GetFFlagGetHumanoidDescriptionUpdatesV2E (val), getHumanoidDescription (val)
    -- types: a1: number
    if GetFFlagGetHumanoidDescriptionUpdatesV2E() and a2 then
        local v1 = a2.identificationResults.identifiedAvatars[a1]

        if v1 and v1.humanoidDescription and v1.humanoidDescriptionStatus == "OK" then
            return v1.humanoidDescription, v1.humanoidDescriptionStatus
        end
    end

    return getHumanoidDescription(a1)
end

local function buildAvatarReport(a1, a2)
    -- Line: 175
    -- upvalues: Players (val), tag (val), appendReportAnythingTags (val)
    -- upvalues: FFlagGenericAbuseReportingAvatarHumanoidDescription (val)
    -- upvalues: GetFFlagGetHumanoidDescriptionUpdatesV2E (val), getHumanoidDescription (val), HttpService (val)
    -- upvalues: FFlagAbuseReportForwardCustomTagFields (val), appendCustomTagFields (val)
    local LocalPlayer = Players.LocalPlayer
    local v1 = {ENTRY_POINT = tag("in-experience")}
    v1.SUBMITTER_USER_ID = tag((tostring(LocalPlayer and LocalPlayer.UserId or 0)))
    v1.REPORT_TARGET_USER_ID = tag(a1.data.targetIdStr)
    v1.REPORTED_ABUSE_CATEGORY = tag(a1.data.category)
    v1.REPORTER_COMMENT = tag(a1.data.comment or "")
    v1.REPORTED_ABUSE_VECTOR = tag(a1.data.abuseVector)

    appendReportAnythingTags(v1, a2)

    local v2 = tonumber(a1.data.targetIdStr)

    if FFlagGenericAbuseReportingAvatarHumanoidDescription and v2 then
        local humanoidDescription, humanoidDescriptionStatus, v3, v4

        if not GetFFlagGetHumanoidDescriptionUpdatesV2E() or not a2 then
            v3, v4 = getHumanoidDescription(v2)
            humanoidDescription = v3
            humanoidDescriptionStatus = v4
        else
            v4 = a2.identificationResults.identifiedAvatars[v2]

            if not v4 or not v4.humanoidDescription or v4.humanoidDescriptionStatus ~= "OK" then
                v3, v4 = getHumanoidDescription(v2)
                humanoidDescription = v3
                humanoidDescriptionStatus = v4
            else
                humanoidDescription = v4.humanoidDescription
                humanoidDescriptionStatus = v4.humanoidDescriptionStatus
            end
        end

        v1.REPORT_TARGET_HUMANOID_DESCRIPTION = tag(HttpService:JSONEncode(humanoidDescription))
        v1.REPORT_TARGET_HUMANOID_DESCRIPTION_STATUS = tag(humanoidDescriptionStatus)
    end

    if FFlagAbuseReportForwardCustomTagFields then
        appendCustomTagFields(v1, a1)
    end

    return {tags = v1}
end

local function buildPlaceReport(a1, a2)
    -- Line: 201
    -- upvalues: Players (val), tag (val), appendReportAnythingTags (val), FFlagAbuseReportForwardCustomTagFields (val)
    -- upvalues: appendCustomTagFields (val), HttpService (val)
    local LocalPlayer = Players.LocalPlayer
    local v1 = {ENTRY_POINT = tag("in-experience")}
    v1.SUBMITTER_USER_ID = tag((tostring(LocalPlayer and LocalPlayer.UserId or 0)))
    v1.PLACE_ID = tag((tostring(game.PlaceId)))
    v1.REPORTED_ABUSE_CATEGORY = tag(a1.data.category)
    v1.REPORTER_COMMENT = tag(a1.data.comment or "")
    v1.REPORTED_ABUSE_VECTOR = tag(a1.data.abuseVector)

    appendReportAnythingTags(v1, a2)

    if FFlagAbuseReportForwardCustomTagFields then
        appendCustomTagFields(v1, a1)
    end

    return HttpService:JSONEncode({tags = v1})
end

return {
    submitVoiceReport = function(a1, a2) -- Line: 230; upvalues: buildVoiceReport (val), Promise (val), Players (val); types: a2: table?
        local u5 = buildVoiceReport(a1, a2)
        return Promise.try(function() -- Line: 232; upvalues: Players (upval), u5 (val)
            Players:ReportAbuseV3(Players.LocalPlayer, u5)
            return {responseBody = {}}
        end)
    end,
    submitChatReport = function(a1, a2) -- Line: 238; upvalues: buildChatReport (val), Promise (val), Players (val); types: a2: table
        local u5 = buildChatReport(a1, a2)
        return Promise.try(function() -- Line: 240; upvalues: Players (upval), a2 (val), u5 (val)
            Players:ReportChatAbuse(a2.eligibleMessages, a2.targetMessages, u5)
            return {responseBody = {}}
        end)
    end,
    submitChatReportWithoutMessage = function(a1) -- Line: 246; upvalues: Promise (val), Players (val)
        return Promise.try(function() -- Line: 247; upvalues: a1 (val), Players (upval)
            local v1 = tonumber(a1.data.targetIdStr)
            local v2 = Players
            local category = a1.data.category
            local comment = a1.data.comment

            v2:ReportAbuse(v1 and Players:GetPlayerByUserId(v1), category, comment or "")

            return {responseBody = {}}
        end)
    end,
    submitAvatarReport = function(a1, a2)
        -- Line: 255
        -- upvalues: FFlagGenericAbuseReportingAvatarHumanoidDescription (val), Promise (val), buildAvatarReport (val)
        -- upvalues: Players (val)
        if FFlagGenericAbuseReportingAvatarHumanoidDescription then
            return Promise.try(function()
                -- Line: 257
                -- upvalues: buildAvatarReport (upval), a1 (val), a2 (val), Players (upval)
                local v1 = buildAvatarReport(a1, a2)
                Players:ReportAvatarAbuse(tonumber(a1.data.targetIdStr), v1)

                return {responseBody = {}}
            end)
        end

        local u10 = buildAvatarReport(a1, a2)

        return Promise.try(function() -- Line: 264; upvalues: Players (upval), a1 (val), u10 (val)
            Players:ReportAvatarAbuse(tonumber(a1.data.targetIdStr), u10)
            return {responseBody = {}}
        end)
    end,
    submitPlaceReport = function(a1, a2) -- Line: 270; upvalues: buildPlaceReport (val), Promise (val), Players (val)
        local u5 = buildPlaceReport(a1, a2)
        return Promise.try(function() -- Line: 272; upvalues: Players (upval), u5 (val)
            Players:ReportAbuseV3(Players.LocalPlayer, u5)
            return {responseBody = {}}
        end)
    end,
    buildVoiceReport = buildVoiceReport,
    buildChatReport = buildChatReport,
    buildAvatarReport = buildAvatarReport,
    buildPlaceReport = buildPlaceReport,
}