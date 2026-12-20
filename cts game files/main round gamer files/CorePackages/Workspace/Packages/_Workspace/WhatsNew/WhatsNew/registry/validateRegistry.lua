-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.registry.validateRegistry
-- Decompile time: 19.18 ms

local v1, v2
local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Constants = require(WhatsNew.Constants)
local Enums = require(WhatsNew.Enums)

require(WhatsNew.Types)

local FFlagWhatsNewSkipTextLengthValidation = require(WhatsNew.Flags.FFlagWhatsNewSkipTextLengthValidation)
local ScopeActions = require(script.Parent.ScopeActions)

local function appendError(a1, a2, a3) -- Line: 22; types: a1: table, a2: string, a3: string
    table.insert(a1, (("%*:%*"):format(a2, a3)))
end

local function isNonEmptyString(a1) -- Line: 26; types: a1: string?
    local v1 = false

    if a1 ~= nil then
        v1 = a1 ~= ""
    end

    return v1
end

local function isoDateToUnix(a1) -- Line: 30; types: a1: string
    local v1 = DateTime.fromIsoDate(a1)
    return v1 and v1.UnixTimestamp or nil
end

local function getRegistryEntries(a1, a2) -- Line: 35; upvalues: Enums (val)
    if a2 == Enums.TourType.WhatsNew then
        return a1.whatsNew
    end

    return a1.onboarding
end

local function validateConstants(a1, a2)
    -- Line: 42
    -- upvalues: FFlagWhatsNewSkipTextLengthValidation (val), Constants (val)
    -- types: a2: table
    local constants = a1.constants
    local v1 = {maxTourTips = constants.maxTourTips, maxOptOutCount = constants.maxOptOutCount}

    if not FFlagWhatsNewSkipTextLengthValidation then
        local textMaxLength = constants.textMaxLength

        if textMaxLength ~= nil then
            v1.textMaxLength = textMaxLength
        end
    end

    local v2 = nil
    local v3 = nil

    for i, j in v1, v2, v3 do
        if typeof(j) ~= "number" or j <= 0 then
            table.insert(a2, (("%*:%*"):format(Constants.ErrorCodes.INVALID_CONSTANTS, (("%*"):format(i)))))
        end
    end
end

local function validateScopeKeys(a1, a2) -- Line: 63; upvalues: Constants (val); types: a2: table
    local SCOPE_KEY_MISMATCH, id

    for i, j in a1.scopeTours do
        if j.id ~= i then
            SCOPE_KEY_MISMATCH = Constants.ErrorCodes.SCOPE_KEY_MISMATCH
            id = j.id

            table.insert(a2, (("%*:%*"):format(SCOPE_KEY_MISMATCH, (("%*->%*"):format(i, id)))))
        end
    end
end

local function validateEntrySchedule(a1, a2, a3)
    -- Line: 71
    -- upvalues: Constants (val), Enums (val)
    -- types: a3: table
    local v1
    local v2 = ("%* (%*)"):format(a1.id, a2)
    local UnixTimestamp = nil
    local UnixTimestamp_2 = nil
    local publishedTime = a1.publishedTime
    local v3 = false

    if publishedTime ~= nil then
        v3 = publishedTime ~= ""
    end

    if v3 then
        local publishedTime_2 = a1.publishedTime
        v1 = DateTime.fromIsoDate(publishedTime_2)

        if (v1 and v1.UnixTimestamp or nil) == nil then
            table.insert(a3, (("%*:%*"):format(Constants.ErrorCodes.INVALID_PUBLISHED_TIME, v2)))
        end
    else
        table.insert(a3, (("%*:%*"):format(Constants.ErrorCodes.MISSING_PUBLISHED_TIME, v2)))
    end

    if a2 ~= Enums.TourType.WhatsNew then
        local disabledTime_3 = a1.disabledTime
        v3 = false

        if disabledTime_3 ~= nil then
            v3 = disabledTime_3 ~= ""
        end

        if v3 then
            local disabledTime_4 = a1.disabledTime
            v1 = DateTime.fromIsoDate(disabledTime_4)

            if (v1 and v1.UnixTimestamp or nil) == nil then
                table.insert(a3, (("%*:%*"):format(Constants.ErrorCodes.INVALID_DISABLED_TIME, v2)))
            end
        end
    else
        local disabledTime = a1.disabledTime
        v3 = false

        if disabledTime ~= nil then
            v3 = disabledTime ~= ""
        end

        if v3 then
            local disabledTime_2 = a1.disabledTime
            v1 = DateTime.fromIsoDate(disabledTime_2)

            if (v1 and v1.UnixTimestamp or nil) == nil then
                table.insert(a3, (("%*:%*"):format(Constants.ErrorCodes.INVALID_DISABLED_TIME, v2)))
            end
        else
            table.insert(a3, (("%*:%*"):format(Constants.ErrorCodes.MISSING_DISABLED_TIME, v2)))
        end
    end

    if UnixTimestamp ~= nil and UnixTimestamp_2 ~= nil and UnixTimestamp_2 <= UnixTimestamp then
        table.insert(a3, (("%*:%*"):format(Constants.ErrorCodes.INVALID_SCHEDULE_WINDOW, v2)))
    end
end

local function validateEntryScopes(a1, a2)
    -- Line: 106
    -- upvalues: Constants (val), FFlagWhatsNewSkipTextLengthValidation (val), validateEntrySchedule (val), Enums (val)
    -- types: a2: table
    local function validateEntries(a1_2, a2_2)
        -- Line: 107
        -- upvalues: a1 (val), a2 (val), Constants (upval), FFlagWhatsNewSkipTextLengthValidation (upval)
        -- upvalues: validateEntrySchedule (upval)
        -- types: a1_2: table
        local text, textMaxLength, title, v1
        local v2 = nil
        local v3 = nil
        local v4 = a2_2

        for i, j in a1_2, v2, v3 do
            if a1.scopeTours[j.scopeId] == nil then
                table.insert(a2, (("%*:%*"):format(Constants.ErrorCodes.UNKNOWN_SCOPE, (("%* (%*)"):format(j.id, v4)))))
            end

            if not FFlagWhatsNewSkipTextLengthValidation then
                textMaxLength = a1.constants.textMaxLength

                if textMaxLength ~= nil and textMaxLength < #j.text then
                    table.insert(a2, (("%*:%*"):format(Constants.ErrorCodes.TEXT_TOO_LONG, (("%* (%*)"):format(j.id, v4)))))
                end
            end

            title = j.title
            v1 = false

            if title ~= nil then
                v1 = title ~= ""
            end

            if not v1 then
                text = j.text
                v1 = false

                if text ~= nil then
                    v1 = text ~= ""
                end

                if not v1 then
                    table.insert(a2, (("%*:%*"):format(Constants.ErrorCodes.EMPTY_ENTRY_LABELS, (("%* (%*)"):format(j.id, v4)))))
                end
            end

            validateEntrySchedule(j, v4, a2)
        end
    end

    local v1 = nil
    local v2 = nil

    for i, j in Enums.TourTypeList, v1, v2 do
        validateEntries(if j ~= Enums.TourType.WhatsNew then a1.onboarding else a1.whatsNew, j)
    end
end

local function validateUniqueEntryIds(a1, a2) -- Line: 133; upvalues: Enums (val), Constants (val); types: a2: table
    local v1, v2
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in Enums.TourTypeList, v3, v4 do
        v2 = {}

        for k, n in if j ~= Enums.TourType.WhatsNew then v5.onboarding else v5.whatsNew do
            if not v2[n.id] then
                v2[n.id] = true
            else
                v1 = ("%*:%*"):format(Constants.ErrorCodes.DUPLICATE_ENTRY_ID, (("%* (%*)"):format(n.id, j)))
                table.insert(v6, v1)
            end
        end
    end
end

local function scopeHasEntries(a1, a2) -- Line: 146; upvalues: Enums (val); types: a1: string
    local v1 = nil
    local v2 = nil
    local v3 = a2

    for i, j in Enums.TourTypeList, v1, v2 do
        for k, n in if j ~= Enums.TourType.WhatsNew then v3.onboarding else v3.whatsNew do
            if n.scopeId == v4 then
                return true
            end
        end
    end

    return false
end

local function validateNestedScopeActions(a1, a2)
    -- Line: 158
    -- upvalues: scopeHasEntries (val), Constants (val)
    -- types: a2: table
    local closeActionKey, openActionKey, v1
    local scopeTours = a1.scopeTours
    local v2 = nil
    local v3 = nil
    local v4, v5 = a1, a2

    for i, j in scopeTours, v2, v3 do
        if j.parentScopeId ~= nil and scopeHasEntries(i, v4) then
            openActionKey = j.openActionKey
            v1 = false

            if openActionKey ~= nil then
                v1 = openActionKey ~= ""
            end

            if not v1 then
                table.insert(v5, (("%*:%*"):format(Constants.ErrorCodes.NESTED_MISSING_ACTION, i)))
            else
                closeActionKey = j.closeActionKey
                v1 = false

                if closeActionKey ~= nil then
                    v1 = closeActionKey ~= ""
                end

                if not v1 then
                    table.insert(v5, (("%*:%*"):format(Constants.ErrorCodes.NESTED_MISSING_ACTION, i)))
                end
            end
        end
    end
end

local function validateKnownActionKeys(a1, a2, a3)
    -- Line: 174
    -- upvalues: ScopeActions (val), Constants (val)
    -- types: a3: table
    if a2 == nil then
        return
    end

    for i, j in ScopeActions.collectRegistryActionKeys(a1) do
        if not a2:has(j) then
            table.insert(a3, (("%*:%*"):format(Constants.ErrorCodes.UNKNOWN_ACTION_KEY, j)))
        end
    end
end

return function(a1, a2)
    -- Line: 190
    -- upvalues: validateConstants (val), validateScopeKeys (val), validateEntryScopes (val)
    -- upvalues: validateUniqueEntryIds (val), validateNestedScopeActions (val), validateKnownActionKeys (val)
    -- types: a2: table?
    local v1 = {}
    validateConstants(a1, v1)
    validateScopeKeys(a1, v1)
    validateEntryScopes(a1, v1)
    validateUniqueEntryIds(a1, v1)
    validateNestedScopeActions(a1, v1)

    validateKnownActionKeys(
        a1,
        (a2 or {}).scopeActions,
        v1
    )

    return {errors = v1, warnings = {}}
end