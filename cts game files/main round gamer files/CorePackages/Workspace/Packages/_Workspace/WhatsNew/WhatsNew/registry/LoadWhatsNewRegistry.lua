-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.registry.LoadWhatsNewRegistry
-- Decompile time: 7.63 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local Enums = require(WhatsNew.Enums)

require(WhatsNew.Types)

local Localization = require(Parent.InExperienceLocales).Localization
require(script.Parent.ScopeActions)

local validateRegistry = require(script.Parent.validateRegistry)
local buildTourTips = require(script.Parent.buildTourTips)
local LocalizationService = game:GetService("LocalizationService")

local function collectScreenScopeIds(a1) -- Line: 26; types: a1: table
    local v1 = {}

    for i, j in a1 do
        if j.parentScopeId == nil then
            table.insert(v1, i)
        end
    end

    table.sort(v1)

    return v1
end

local function getRegistryEntries(a1, a2) -- Line: 37; upvalues: Enums (val)
    if a2 == Enums.TourType.WhatsNew then
        return a1.whatsNew
    end

    return a1.onboarding
end

local function assertValidationPassed(a1, a2) -- Line: 44; upvalues: validateRegistry (val); types: a2: table?
    local v1 = validateRegistry(
        a1,
        {scopeActions = if not a2 then nil else a2.scopeActions}
    )
    assert(#v1.errors == 0, (("loadWhatsNewRegistry validation failed: %*"):format((table.concat(v1.errors, "; ")))))
end

local function localizeOptional(a1, a2) -- Line: 51; types: a2: string?
    if a2 ~= nil and a2 ~= "" then
        return a1:Format(a2)
    end

    return a2
end

local function localizeRegistry(a1) -- Line: 58; upvalues: Localization (val), LocalizationService (val)
    local onboardingText, onboardingTitle, updatesText, updatesTitle, v1
    local u113 = Localization.new(LocalizationService.RobloxLocaleId)
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a1.scopeTours, v3, v4 do
        v1 = table.clone(j)
        onboardingTitle = j.onboardingTitle
        v1.onboardingTitle = if onboardingTitle == nil then
            onboardingTitle
        else
            if onboardingTitle ~= "" then u113:Format(onboardingTitle) else onboardingTitle
        onboardingText = j.onboardingText
        v1.onboardingText = if onboardingText == nil then
            onboardingText
        else
            if onboardingText ~= "" then u113:Format(onboardingText) else onboardingText
        updatesTitle = j.updatesTitle
        v1.updatesTitle = if updatesTitle == nil then
            updatesTitle
        else
            if updatesTitle ~= "" then u113:Format(updatesTitle) else updatesTitle
        updatesText = j.updatesText
        v1.updatesText = if updatesText == nil then
            updatesText
        else
            if updatesText ~= "" then u113:Format(updatesText) else updatesText
        v2[i] = v1
    end

    local function localizeEntries(a1) -- Line: 71; upvalues: u113 (val); types: a1: table
        local v1
        local v2 = {}

        for i, j in a1 do
            v1 = table.clone(j)
            v1.title = u113:Format(j.title)
            v1.text = u113:Format(j.text)
            v2[i] = v1
        end

        return v2
    end

    return {
        constants = v5.constants,
        scopeTours = v2,
        whatsNew = localizeEntries(v5.whatsNew),
        onboarding = localizeEntries(v5.onboarding),
    }
end

local function loadWhatsNewRegistry(a1, a2, a3)
    -- Line: 90
    -- upvalues: assertValidationPassed (val), collectScreenScopeIds (val), Enums (val), buildTourTips (val)
    -- types: a3: table?
    local v1, v2, v3, v4, whatsNew
    assertValidationPassed(
        a1,
        a3 or {}
    )

    local v5 = {}
    local v6 = collectScreenScopeIds(a1.scopeTours)
    local v7 = nil
    local v8 = nil
    local v9, v10 = a1, a2

    for i, j in v6, v7, v8 do
        v1 = nil
        v2 = nil

        for k, n in Enums.TourTypeList, v1, v2 do
            whatsNew = if n ~= Enums.TourType.WhatsNew then
                v9.onboarding
            else
                v9.whatsNew
            v3 = buildTourTips(v9, v10, j, n, whatsNew, nil)
            v4 = ("%*:%*"):format(j, n)
            v5[v4] = {
                screenScopeId = j,
                tourType = n,
                scopeTree = v3.scope,
                globalTotalSteps = v3.globalTotalSteps,
                truncated = v3.truncated,
            }
        end
    end

    return v5
end

return {
    loadWhatsNewRegistry = loadWhatsNewRegistry,
    loadBundledRegistry = function(a1, a2) -- Line: 118; upvalues: loadWhatsNewRegistry (val), localizeRegistry (val); types: a2: table?
        return (loadWhatsNewRegistry(localizeRegistry((require(script.Parent.Updates))), a1, a2))
    end,
    makeRootTourKey = function(a1, a2) -- Line: 22; types: a1: string
        return (("%*:%*"):format(a1, a2))
    end,
}