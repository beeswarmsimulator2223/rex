-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UniversalFeatureRestrictions.UniversalFeatureRestrictions.Utils.showFeatureRestrictionFromRealtime
-- Decompile time: 4.93 ms

local UniversalFeatureRestrictions = script:FindFirstAncestor("UniversalFeatureRestrictions")
local Parent = UniversalFeatureRestrictions.Parent

require(UniversalFeatureRestrictions.Common.AbuseVector)
require(Parent.ModerationCommon.Types)

local showFeatureRestriction = require(UniversalFeatureRestrictions.Utils.showFeatureRestriction)
local showFeatureRestrictionDirect = require(UniversalFeatureRestrictions.Utils.showFeatureRestrictionDirect)

local function hasContent(a1) -- Line: 30
    local v1 = false

    if type(a1) == "string" then
        v1 = a1 ~= ""
    end

    return v1
end

local function buildEndDate(a1) -- Line: 38; types: a1: table
    if a1.type == "nudge" then
        return "", 0
    end

    local timeoutStartTime = a1.timeoutStartTime
    local timeoutDurationSeconds = a1.timeoutDurationSeconds

    if timeoutStartTime
        and timeoutStartTime ~= ""
        and timeoutDurationSeconds
        and not (timeoutDurationSeconds < 0) then
        if timeoutDurationSeconds == 0 then
            return "", timeoutDurationSeconds
        end

        local v1 = DateTime.fromIsoDate(timeoutStartTime)

        if not v1 then
            return nil, nil
        end

        return (DateTime.fromUnixTimestamp(v1.UnixTimestamp + timeoutDurationSeconds):ToIsoDate()),
            timeoutDurationSeconds
    end

    return nil, nil
end

local function buildModerationDetail(a1, a2, a3) -- Line: 66; types: a1: table, a2: string, a3: number
    return {
        punishedUserId = 0,
        interventionId = "",
        punishmentId = 0,
        messageToUser = "",
        verificationCategory = "",
        consequenceTransparencyMessage = "",
        showAppealsProcessLink = false,
        isForeshadowingConsequenceEnabled = false,
        acknowledgeable = false,
        showUGCAvatarGuidelinesLink = false,
        labelTranslationKey = "",
        title = a1.title,
        body = a1.body,
        punishmentTypeDescription = a1.type,
        beginDate = a1.timeoutStartTime or "",
        endDate = a2,
        badUtterances = {},
        context = {},
        duration = a3,
    }
end

return function(a1, a2, a3)
    -- Line: 99
    -- upvalues: showFeatureRestriction (val), buildEndDate (val), showFeatureRestrictionDirect (val)
    -- upvalues: buildModerationDetail (val)
    -- types: a2: table
    if not a2.acknowledgeable then
        if a2.type ~= "nudge" and a2.type ~= "timeout" then
            showFeatureRestriction(a1, a3)
            return
        end

        local decisionEventId = a2.decisionEventId
        local v1 = false

        if type(decisionEventId) == "string" then
            v1 = decisionEventId ~= ""
        end

        if v1 then
            local title = a2.title
            v1 = false

            if type(title) == "string" then
                v1 = title ~= ""
            end

            if v1 then
                local body = a2.body
                v1 = false

                if type(body) == "string" then
                    v1 = body ~= ""
                end

                if v1 then
                    local v2
                    v1, v2 = buildEndDate(a2)

                    if v1 ~= nil and v2 ~= nil then
                        local v3 = table.clone(
                            a3 or {}
                        )
                        v3.analyticsEventId = a2.decisionEventId

                        showFeatureRestrictionDirect(a1, buildModerationDetail(a2, v1, v2), v3)

                        return
                    end

                    showFeatureRestriction(a1, a3)

                    return
                end
            end
        end
    end

    showFeatureRestriction(a1, a3)
end