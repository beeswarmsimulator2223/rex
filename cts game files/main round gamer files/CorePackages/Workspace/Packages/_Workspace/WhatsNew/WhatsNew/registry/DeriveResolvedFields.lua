-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.registry.DeriveResolvedFields
-- Decompile time: 13.11 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Enums = require(WhatsNew.Enums)

require(WhatsNew.Types)

local u11 = {}

local function clientGatesPass(a1, a2) -- Line: 11; upvalues: Enums (val)
    if a1 == Enums.TourType.Onboarding then
        return a2.onboardingEligible
    end

    return true
end

local function isNonEmptyString(a1) -- Line: 18; types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = a1 ~= ""
    end

    return v1
end

local function isoDateToUnix(a1) -- Line: 22; types: a1: string
    local v1 = DateTime.fromIsoDate(a1)
    return v1 and v1.UnixTimestamp or nil
end

function u11.isEntryInScopeSubtree(a1, a2, a3) -- Line: 27; types: a2: string, a3: table
    local v1
    local scopeId = a1.scopeId

    while scopeId ~= nil do
        if scopeId == a2 then
            return true
        end

        v1 = a3[scopeId]

        if v1 == nil then
            return false
        end

        scopeId = v1.parentScopeId
    end

    return false
end

function u11.isEntryExpired(a1, a2, a3) -- Line: 46; upvalues: Enums (val)
    local UnixTimestamp

    if a1.publishedTime == nil then
        UnixTimestamp = nil
    else
        local publishedTime = a1.publishedTime
        local v1 = DateTime.fromIsoDate(publishedTime)
        UnixTimestamp = v1 and v1.UnixTimestamp or nil
    end

    if UnixTimestamp ~= nil and a3.currentTime < UnixTimestamp then
        return true
    end

    if a2 == Enums.TourType.Onboarding then
        return false
    end

    if a1.disabledTime ~= nil then
        local disabledTime = a1.disabledTime
        local v2 = DateTime.fromIsoDate(disabledTime)
        local UnixTimestamp_2 = v2 and v2.UnixTimestamp or nil

        if UnixTimestamp_2 ~= nil and UnixTimestamp_2 <= a3.currentTime then
            return true
        end
    end

    return false
end

function u11.deriveEntryDisplay(a1, a2, a3) -- Line: 74; upvalues: u11 (val), Enums (val)
    local v1 = u11.isEntryExpired(a1, a2, a3)
    local v2 = a3.storage[a1.id]
    local seen = if not v2 then nil else v2.seen
    local onboardingEligible = if a2 ~= Enums.TourType.Onboarding then
        true
    else
        a3.onboardingEligible
    local v3 = {
        id = a1.id,
        scopeId = a1.scopeId,
        title = a1.title,
        text = a1.text,
        icon = a1.icon,
        enabled = a1.enabled,
        publishedTime = a1.publishedTime,
        disabledTime = a1.disabledTime,
        expired = v1,
        seen = seen,
        optOutCount = if not v2 then 0 else v2.optOutCount,
        adopted = if not v2 then false else v2.adopted,
    }
    local enabled = a1.enabled

    if enabled then
        enabled = not v1

        if enabled then
            enabled = false

            if seen == nil then
                enabled = onboardingEligible
            end
        end
    end

    v3.toShow = enabled

    return v3
end

function u11.getLabels(a1, a2) -- Line: 102; upvalues: Enums (val)
    if a2 == Enums.TourType.Onboarding then
        return {title = a1.onboardingTitle or "", text = a1.onboardingText or ""}
    end

    return {title = a1.updatesTitle or "", text = a1.updatesText or ""}
end

function u11.hasLabels(a1) -- Line: 116
    local title = a1.title
    local v1 = false

    if title ~= nil then
        v1 = title ~= ""
    end

    if not v1 then
        local text = a1.text
        v1 = false

        if text ~= nil then
            v1 = text ~= ""
        end
    end

    return v1
end

function u11.countScopeSteps(a1) -- Line: 120
    local v1 = 0

    for i, j in a1.tourTips do
        v1 = v1 + j.stepCount
    end

    return v1
end

return u11