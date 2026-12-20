-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LinkingProtocol.LinkingProtocol.StartAttributionOrchestrator
-- Decompile time: 3.13 ms

local Parent = script.Parent
require(Parent.LinkingProtocolTypes)

local AttributionTelemetry = require(Parent.AttributionTelemetry)
local getFFlagAdConsentSkipOptOutAuthPublish = require(Parent.Flags.getFFlagAdConsentSkipOptOutAuthPublish)
local u12 = {}
local u13 = {
    AT = true,
    BE = true,
    BG = true,
    CY = true,
    CZ = true,
    DE = true,
    DK = true,
    EE = true,
    ES = true,
    FI = true,
    FR = true,
    GR = true,
    HR = true,
    HU = true,
    IE = true,
    IT = true,
    LT = true,
    LU = true,
    LV = true,
    MT = true,
    NL = true,
    PL = true,
    PT = true,
    RO = true,
    SE = true,
    SI = true,
    SK = true,
    IS = true,
    LI = true,
    NO = true,
    GB = true,
    CH = true,
}

local function isSubjectToGdpr(a1) -- Line: 87; upvalues: u13 (val); types: a1: string?
    if a1 == nil or string.match(a1, "^%a%a$") == nil then
        return true
    end

    return u13[string.upper(a1)] == true
end

local function toDmaConsent(a1, a2) -- Line: 100; upvalues: u13 (val); types: a1: boolean, a2: string?
    return {
        isSubjectToGdpr = if a2 ~= nil then
            if string.match(a2, "^%a%a$") ~= nil then
                u13[string.upper(a2)] == true
            else
                true
        else
            true,
        consented = a1,
    }
end

function u12.computeDecision(a1, a2) -- Line: 116; upvalues: u13 (val); types: a1: boolean?, a2: string?
    if a1 == nil then
        return {applySharingFilter = true}
    end

    return {
        applySharingFilter = not a1,
        dmaConsent = {
            isSubjectToGdpr = if a2 ~= nil then
                if string.match(a2, "^%a%a$") ~= nil then
                    u13[string.upper(a2)] == true
                else
                    true
            else
                true,
            consented = a1,
        },
    }
end

local function shouldPublish(a1, a2)
    -- Line: 129
    -- upvalues: getFFlagAdConsentSkipOptOutAuthPublish (val)
    -- types: a2: boolean?
    if getFFlagAdConsentSkipOptOutAuthPublish() and a1 == "Auth" and a2 == false then
        return false
    end

    return true
end

local function isAwaitingConsent(a1) -- Line: 139; types: a1: boolean?
    return a1 == nil
end

function u12.resolveAndPublish(a1, a2, a3, a4)
    -- Line: 155
    -- upvalues: getFFlagAdConsentSkipOptOutAuthPublish (val), u12 (val), AttributionTelemetry (val)
    -- types: a3: boolean?, a4: string?
    if not (if not getFFlagAdConsentSkipOptOutAuthPublish() then
        true
    else
        if a2 ~= "Auth" then true else a3 ~= false) then
        return
    end

    if a3 == nil then
        return
    end

    local v1 = u12.computeDecision(a3, a4)
    a1:adConsentResolved(v1)
    AttributionTelemetry.logDecisionPublished(a2, v1.applySharingFilter)
end

return u12