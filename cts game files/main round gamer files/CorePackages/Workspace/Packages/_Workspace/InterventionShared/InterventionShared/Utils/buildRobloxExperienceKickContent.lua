-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InterventionShared.InterventionShared.Utils.buildRobloxExperienceKickContent
-- Decompile time: 3.27 ms

local Parent = (script:FindFirstAncestor("InterventionShared")).Parent
local AbuseVector = require(Parent.UniversalFeatureRestrictions.AbuseVector)
local u10 = {
    {
        unitInSeconds = 86400,
        singularKey = "Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogTitle.Suspended.Day",
        pluralKey = "Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogTitle.Suspended.Days",
    },
    {
        unitInSeconds = 3600,
        singularKey = "Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogTitle.Suspended.Hour",
        pluralKey = "Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogTitle.Suspended.Hours",
    },
    {
        unitInSeconds = 60,
        singularKey = "Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogTitle.Suspended.Minute",
        pluralKey = "Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogTitle.Suspended.Minutes",
    },
}

local function parseErrorDetails(a1) -- Line: 37; types: a1: table?
    if a1 == nil then
        return {beginTimestamp = "", endTimestamp = "", labelTranslationKey = ""}
    end

    return {
        beginTimestamp = a1.beginTimestamp or "",
        endTimestamp = a1.endTimestamp or "",
        labelTranslationKey = a1.labelTranslationKey or "",
        durationSeconds = tonumber(a1.durationSeconds),
    }
end

local function buildModerationDetail(a1, a2) -- Line: 55; types: a1: string, a2: table
    return {
        interventionId = "",
        punishedUserId = 0,
        punishmentId = 0,
        punishmentTypeDescription = "",
        verificationCategory = "",
        consequenceTransparencyMessage = "",
        showAppealsProcessLink = false,
        isForeshadowingConsequenceEnabled = false,
        acknowledgeable = false,
        showUGCAvatarGuidelinesLink = false,
        messageToUser = a1,
        beginDate = a2.beginTimestamp,
        endDate = a2.endTimestamp,
        duration = a2.durationSeconds,
        labelTranslationKey = a2.labelTranslationKey,
        badUtterances = {},
        context = {},
    }
end

local function pickTitleAndBody(a1, a2) -- Line: 79; upvalues: u10 (val); types: a1: function, a2: number?
    if a2 ~= nil and not (a2 <= 0) then
        local singularKey, v1

        for i, j in u10 do
            if j.unitInSeconds <= a2 then
                v1 = math.ceil(a2 / j.unitInSeconds)
                singularKey = if v1 ~= 1 then j.pluralKey else j.singularKey

                return {
                    title = a1(
                        singularKey,
                        {number = v1}
                    ),
                    body = a1("Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogBody.Suspended"),
                }
            end
        end

        return {
            title = a1(
                u10[3].singularKey,
                {number = 1}
            ),
            body = a1("Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogBody.Suspended"),
        }
    end

    return {
        title = a1("Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogTitle.Banned"),
        body = a1("Feature.UniversalFeatureRestrictions.AbuseVector.RobloxKick.DialogBody.Banned"),
    }
end

return function(a1, a2, a3)
    -- Line: 119
    -- upvalues: parseErrorDetails (val), buildModerationDetail (val), pickTitleAndBody (val), AbuseVector (val)
    -- types: a1: string, a2: table?, a3: function
    local v1 = parseErrorDetails(a2)
    local v2 = buildModerationDetail(a1, v1)
    local v3 = pickTitleAndBody(a3, v1.durationSeconds)

    return {
        abuseVector = AbuseVector.RobloxExperienceKick,
        moderationDetail = v2,
        options = {titleOverride = v3.title, bodyOverride = v3.body},
    }
end