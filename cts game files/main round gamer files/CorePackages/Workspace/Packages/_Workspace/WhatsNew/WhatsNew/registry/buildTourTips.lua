-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.registry.buildTourTips
-- Decompile time: 48.03 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Constants = require(WhatsNew.Constants)
local FFlagWhatsNewCompleteOnOpenAction = require(WhatsNew.Flags.FFlagWhatsNewCompleteOnOpenAction)

require(WhatsNew.Types)

local DeriveResolvedFields = require(script.Parent.DeriveResolvedFields)

local function appendWarning(a1, a2, a3) -- Line: 34; types: a1: table?, a2: string, a3: string
    if a1 == nil then
        return
    end

    table.insert(a1, (("%*:%*"):format(a2, a3)))
end

local function createBuildContext(a1, a2, a3, a4, a5) -- Line: 41; types: a3: string, a5: table?
    return {
        document = a1,
        deps = a2,
        screenScopeId = a3,
        tourType = a4,
        warnings = a5,
        constants = a1.constants,
        scopeTours = a1.scopeTours,
    }
end

local function filterEntriesInSubtree(a1, a2)
    -- Line: 60
    -- upvalues: DeriveResolvedFields (val)
    -- types: a1: table, a2: table
    local v1 = {}

    for i, j in a1 do
        if DeriveResolvedFields.isEntryInScopeSubtree(j, a2.screenScopeId, a2.scopeTours) then
            table.insert(v1, j)
        end
    end

    return v1
end

local function groupEntriesByScopeId(a1) -- Line: 70; types: a1: table
    local v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = v2[j.scopeId]

        if v1 == nil then
            v2[j.scopeId] = {}
        end

        table.insert(v1, j)
    end

    return v2
end

local function collectRelevantScopeIds(a1, a2, a3) -- Line: 83; types: a1: string, a2: table, a3: table
    local u3 = {[a1] = true}

    local function addAncestorChain(a1_2) -- Line: 92; upvalues: u3 (val), a1 (val), a3 (val); types: a1_2: string
        local v1
        local parentScopeId = a1_2

        while parentScopeId ~= nil do
            if u3[parentScopeId] then
                break
            end

            u3[parentScopeId] = true

            if parentScopeId == a1 then
                break
            end

            v1 = a3[parentScopeId]
            parentScopeId = if not v1 then nil else v1.parentScopeId
        end
    end

    for i in a2 do
        addAncestorChain(i)
    end

    local v1 = {}

    for j in u3 do
        table.insert(v1, j)
    end

    return v1
end

local function buildEmptyScopeTree(a1, a2) -- Line: 119; types: a1: table, a2: table
    local v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in a1, v4, v5 do
        v1 = a2[j]
        v2 = {id = j, parentScopeId = if not v1 then nil else v1.parentScopeId, tourTips = {}}
        v3[j] = v2
    end

    return v3
end

local function tryConsumeSteps(a1, a2) -- Line: 135; types: a1: table, a2: number
    if a1.globalRemaining < a2 then
        return false
    end

    a1.globalRemaining = a1.globalRemaining - a2

    return true
end

local function markTruncated(a1, a2, a3)
    -- Line: 143
    -- upvalues: Constants (val)
    -- types: a1: table, a2: table?, a3: string
    if a1.truncated then
        return
    end

    a1.truncated = true
    local TOUR_TIPS_TRUNCATED = Constants.WarningCodes.TOUR_TIPS_TRUNCATED

    if a2 == nil then
        return
    end

    table.insert(a2, (("%*:%*"):format(TOUR_TIPS_TRUNCATED, a3)))
end

local function getScopePathFromScreen(a1, a2, a3) -- Line: 151; types: a1: string, a2: string, a3: table
    local v1
    local v2 = {}
    local parentScopeId = a1
    local v3, v4 = a2, a3

    while parentScopeId ~= nil do
        table.insert(v2, 1, parentScopeId)

        if parentScopeId == v3 then
            break
        end

        v1 = v4[parentScopeId]
        parentScopeId = if not v1 then nil else v1.parentScopeId
    end

    return v2
end

local function entryToTourTip(a1, a2) -- Line: 170; upvalues: FFlagWhatsNewCompleteOnOpenAction (val)
    return {
        stepCount = 1,
        id = a1.id,
        scopeId = a1.scopeId,
        title = a1.title,
        text = a1.text,
        icon = a1.icon,
        enabled = a1.enabled,
        publishedTime = a1.publishedTime,
        disabledTime = a1.disabledTime,
        expired = a1.expired,
        seen = a1.seen,
        optOutCount = a1.optOutCount,
        adopted = a1.adopted,
        toShow = a1.toShow,
        anchorId = a2.anchorId,
        completeOnOpenActionKey = if not FFlagWhatsNewCompleteOnOpenAction then nil else a2.completeOnOpenActionKey,
        side = a2.side,
        align = a2.align,
    }
end

local function buildNestedGatewayTip(a1, a2, a3) -- Line: 193
    local v1 = a1.openActionKey or ""
    local v2 = a1.closeActionKey or ""
    local v3 = a1.anchorId or ""
    local v4 = {
        enabled = true,
        expired = false,
        optOutCount = 0,
        adopted = false,
        toShow = true,
        stepCount = 1,
        id = ("gateway:%*"):format(a1.id),
    }
    local parentScopeId = a1.parentScopeId or a1.id
    v4.scopeId = parentScopeId
    v4.title = a3.title
    v4.text = a3.text
    v4.anchorId = v3
    v4.side = a1.side
    v4.align = a1.align
    v4.gateway = {openActionKey = v1, closeActionKey = v2, scope = a2}

    return v4
end

local function addPlainTipToScope(a1, a2, a3, a4, a5, a6)
    -- Line: 228
    -- upvalues: Constants (val)
    -- types: a1: string, a3: table, a4: table, a5: table, a6: table
    local v1

    if not (a5.globalRemaining < 1) then
        a5.globalRemaining = a5.globalRemaining - 1
        v1 = true
    else
        v1 = false
    end

    if v1 then
        table.insert(a3[a1].tourTips, a2)
        return true
    end

    local warnings = a6.warnings
    local screenScopeId = a6.screenScopeId

    if not a5.truncated then
        a5.truncated = true
        local TOUR_TIPS_TRUNCATED = Constants.WarningCodes.TOUR_TIPS_TRUNCATED

        if warnings ~= nil then
            table.insert(warnings, (("%*:%*"):format(TOUR_TIPS_TRUNCATED, screenScopeId)))
        end
    end

    return false
end

local function ensureNestedGateway(a1, a2, a3, a4, a5, a6)
    -- Line: 245
    -- upvalues: Constants (val), DeriveResolvedFields (val), buildNestedGatewayTip (val)
    -- types: a1: string, a2: string, a3: table, a4: table, a5: table, a6: table
    local v1

    if a4[a2] ~= nil then
        return true
    end

    local v2 = a6.scopeTours[a2]

    if v2 == nil then
        return false
    end

    if not (a5.globalRemaining < 1) then
        a5.globalRemaining = a5.globalRemaining - 1
        v1 = true
    else
        v1 = false
    end

    if not v1 then
        local warnings = a6.warnings
        local screenScopeId = a6.screenScopeId

        if not a5.truncated then
            a5.truncated = true
            local TOUR_TIPS_TRUNCATED = Constants.WarningCodes.TOUR_TIPS_TRUNCATED

            if warnings ~= nil then
                table.insert(warnings, (("%*:%*"):format(TOUR_TIPS_TRUNCATED, screenScopeId)))
            end
        end

        return false
    end

    v1 = DeriveResolvedFields.getLabels(v2, a6.tourType)

    if not DeriveResolvedFields.hasLabels(v1) then
        local warnings_2 = a6.warnings
        local GATEWAY_COPY_FALLBACK = Constants.WarningCodes.GATEWAY_COPY_FALLBACK

        if warnings_2 ~= nil then
            table.insert(warnings_2, (("%*:%*"):format(GATEWAY_COPY_FALLBACK, a2)))
        end
    end

    local v3 = buildNestedGatewayTip(v2, a3[a2], v1)
    table.insert(a3[a1].tourTips, v3)

    a4[a2] = {parentScopeId = a1, tip = v3}

    return true
end

local function ensureScopeChainForEntry(a1, a2, a3, a4, a5)
    -- Line: 282
    -- upvalues: getScopePathFromScreen (val), ensureNestedGateway (val)
    -- types: a1: string, a2: table, a3: table, a4: table, a5: table
    local v1 = getScopePathFromScreen(a1, a5.screenScopeId, a5.scopeTours)
    local v2 = #v1 - 1

    for i = 1, v2 do
        if not ensureNestedGateway(v1[i], v1[i + 1], a2, a3, a4, a5) then
            return false
        end
    end

    return true
end

local function buildScopeTourForScreen(a1, a2)
    -- Line: 300
    -- upvalues: filterEntriesInSubtree (val), groupEntriesByScopeId (val), collectRelevantScopeIds (val)
    -- upvalues: buildEmptyScopeTree (val), DeriveResolvedFields (val), ensureScopeChainForEntry (val)
    -- upvalues: entryToTourTip (val), Constants (val)
    -- types: a1: table, a2: table
    local TOUR_TIPS_TRUNCATED, scopeId, screenScopeId, v1, v2, v3, warnings
    local v4 = a1.scopeTours[a1.screenScopeId]
    local parentScopeId = if not v4 then nil else v4.parentScopeId
    local maxTourTips = a1.constants.maxTourTips
    local v5 = filterEntriesInSubtree(a2, a1)
    local v6 = buildEmptyScopeTree(collectRelevantScopeIds(a1.screenScopeId, groupEntriesByScopeId(v5), a1.scopeTours), a1.scopeTours)
    local v7 = {truncated = false, globalRemaining = maxTourTips}
    local v8 = {}
    local v9 = nil
    local v10 = nil
    local v11 = a1

    for i, j in v5, v9, v10 do
        v1 = DeriveResolvedFields.deriveEntryDisplay(j, v11.tourType, v11.deps)

        if v1.toShow and ensureScopeChainForEntry(j.scopeId, v6, v8, v7, v11) then
            v2 = entryToTourTip(v1, j)
            scopeId = j.scopeId

            if not (v7.globalRemaining < 1) then
                v7.globalRemaining = v7.globalRemaining - 1
                v3 = true
            else
                v3 = false
            end

            if v3 then
                table.insert(v6[scopeId].tourTips, v2)
            else
                warnings = v11.warnings
                screenScopeId = v11.screenScopeId

                if not v7.truncated then
                    v7.truncated = true
                    TOUR_TIPS_TRUNCATED = Constants.WarningCodes.TOUR_TIPS_TRUNCATED

                    if warnings ~= nil then
                        table.insert(warnings, (("%*:%*"):format(TOUR_TIPS_TRUNCATED, screenScopeId)))
                    end
                end
            end
        end
    end

    local v12 = v6[v11.screenScopeId]

    if v12 == nil then
        return {
            truncated = false,
            globalTotalSteps = 0,
            scope = {id = v11.screenScopeId, parentScopeId = parentScopeId, tourTips = {}},
        }
    end

    return {
        scope = v12,
        truncated = v7.truncated,
        globalTotalSteps = DeriveResolvedFields.countScopeSteps(v12),
    }
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 352
    -- upvalues: buildScopeTourForScreen (val)
    -- types: a3: string, a5: table, a6: table?
    return (buildScopeTourForScreen(
        {
            document = a1,
            deps = a2,
            screenScopeId = a3,
            tourType = a4,
            warnings = a6,
            constants = a1.constants,
            scopeTours = a1.scopeTours,
        },
        a5
    ))
end