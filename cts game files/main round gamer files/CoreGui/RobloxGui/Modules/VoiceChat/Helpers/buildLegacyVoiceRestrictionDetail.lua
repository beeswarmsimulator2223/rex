-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Helpers.buildLegacyVoiceRestrictionDetail
-- Decompile time: 4.06 ms

local CorePackages = game:GetService("CorePackages")
require(CorePackages.Workspace.Packages.ModerationCommon.Types)
require(CorePackages.Workspace.Packages.UniversalFeatureRestrictions)
require(CorePackages.Workspace.Packages.VoiceChat.createVoiceRestrictionController)

local Constants = require(script.Parent.Parent.Constants)
local FStringProactiveVoiceNudgeCopyVariant = require(script.Parent.Parent.Flags.FStringProactiveVoiceNudgeCopyVariant)
local FStringProactiveVoiceTimeoutCopyVariant = require(script.Parent.Parent.Flags.FStringProactiveVoiceTimeoutCopyVariant)

return function(a1)
    -- Line: 47
    -- upvalues: FStringProactiveVoiceNudgeCopyVariant (val), Constants (val)
    -- upvalues: FStringProactiveVoiceTimeoutCopyVariant (val)
    -- types: a1: table
    local v1, v2, v3
    local settings = a1.settings
    local format = a1.format
    local v4 = ""
    local v5 = nil

    if not settings then
        v3 = "nudge"

        if FStringProactiveVoiceNudgeCopyVariant == "VariantA" then
            v2 = format("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Nudge.Warning")
            v1 = format("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Nudge.Warning")
            v5 = "SendFeedback"
        elseif FStringProactiveVoiceNudgeCopyVariant ~= "VariantB" then
            v2 = format("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Nudge")
            v1 = format(
                "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Nudge",
                {
                    abuseVector = format("Feature.UniversalFeatureRestrictions.AbuseVector.Lowercase.LabelName.Voice"),
                }
            )
        else
            v2 = format("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Nudge.RememberRules")
            v1 = format("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Nudge.RememberRules")
            v5 = "SendFeedback"
        end
    elseif settings.bannedUntil then
        local v6 = math.max(1, (math.ceil((settings.bannedUntil.Seconds - a1.now) / 60)))
        v3 = "timeout"

        if settings.banReason ~= Constants.BAN_REASON.NUDGE_V3
            or FStringProactiveVoiceTimeoutCopyVariant ~= "VariantA" then
            v2 = format("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Suspended")
            local v7 = {
                abuseVector = format("Feature.UniversalFeatureRestrictions.AbuseVector.LabelName.Voice"),
                number = v6,
            }
            v1 = format(if v6 ~= 1 then "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minutes" else "Feature.UniversalFeatureRestrictions.Generic.DialogTitleV2.Suspended.Minute", v7)
        else
            v2 = format("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogBody.Suspended")
            v1 = if v6 ~= 1 then
                format(
                    "Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Suspended.Minutes",
                    {number = v6}
                )
            else
                format("Feature.UniversalFeatureRestrictions.AbuseVector.Voice.DialogTitle.Suspended.Minute")
            v5 = "SendFeedback"
        end

        v4 = DateTime.fromUnixTimestamp(settings.bannedUntil.Seconds):ToIsoDate()
    else
        v3 = "ban"
        v2 = format("Feature.UniversalFeatureRestrictions.Generic.DialogBody.Banned")
        v1 = format(
            "Feature.UniversalFeatureRestrictions.Generic.DialogTitle.Banned",
            {
                abuseVector = format("Feature.UniversalFeatureRestrictions.AbuseVector.Lowercase.LabelName.Voice"),
            }
        )
    end

    return {
        punishmentId = 0,
        interventionId = "",
        messageToUser = "",
        acknowledgeable = false,
        beginDate = "",
        verificationCategory = "",
        consequenceTransparencyMessage = "",
        showAppealsProcessLink = false,
        isForeshadowingConsequenceEnabled = false,
        showUGCAvatarGuidelinesLink = false,
        labelTranslationKey = "",
        punishedUserId = a1.userId,
        title = v1,
        body = v2,
        punishmentTypeDescription = v3,
        endDate = v4,
        badUtterances = {},
        context = {},
    }, v5
end