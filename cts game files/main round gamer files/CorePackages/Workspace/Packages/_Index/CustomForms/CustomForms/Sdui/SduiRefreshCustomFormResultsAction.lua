-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Sdui.SduiRefreshCustomFormResultsAction
-- Decompile time: 2.99 ms

local CustomForms = script:FindFirstAncestor("CustomForms")
local Parent = CustomForms.Parent
local Promise = require(Parent.Promise)

require(Parent.SduiCoreSystem)

local customFormEntry = require(CustomForms.Sdui.customFormEntry)
local getSduiCustomFormVerticalRegistry = require(CustomForms.Sdui.getSduiCustomFormVerticalRegistry)

local function isId(a1) -- Line: 14
    local v1 = false

    if type(a1) == "string" then
        v1 = a1 ~= ""
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: Promise (val), getSduiCustomFormVerticalRegistry (val), customFormEntry (val)
    local actionParams = if not a1 then nil else a1.actionParams
    local entityId = if not actionParams then nil else actionParams.entityId
    local formId = if not actionParams then nil else actionParams.formId
    local cfVertical = if not actionParams then nil else actionParams.cfVertical
    local configKey = a3.configKey
    local v1 = false

    if type(entityId) == "string" then
        v1 = entityId ~= ""
    end

    if v1 then
        v1 = false

        if type(formId) == "string" then
            v1 = formId ~= ""
        end

        if v1 then
            v1 = false

            if type(cfVertical) == "string" then
                v1 = cfVertical ~= ""
            end

            if v1 then
                v1 = false

                if type(configKey) == "string" then
                    v1 = configKey ~= ""
                end

                if v1 then
                    local fetchResults
                    assert(configKey, "checked above")

                    v1 = getSduiCustomFormVerticalRegistry().getVertical(cfVertical)

                    if not (if not v1 then nil else v1.fetchResults) then
                        return Promise.resolve(nil)
                    end

                    local v2 = customFormEntry.findForm(configKey, formId)

                    if v2 == nil then
                        return Promise.resolve(nil)
                    end

                    return (Promise.try(
                        fetchResults,
                        {
                            entityId = entityId,
                            formId = formId,
                            cfVertical = cfVertical,
                            current = v2,
                        }
                    )):andThen(function(a1)
                        -- Line: 56
                        -- upvalues: customFormEntry (upval), configKey (val), formId (val), Promise (upval)
                        -- types: a1: table?
                        if a1 == nil then
                            return nil
                        end

                        if not customFormEntry.updateForm(
                            configKey,
                            formId,
                            function() -- Line: 60; upvalues: a1 (val)
                                return a1
                            end
                        ) then
                            return Promise.reject((("Fresh data for form %* doesn't match its entry under %*"):format(formId, configKey)))
                        end

                        return nil
                    end)
                end
            end
        end
    end

    return Promise.resolve(nil)
end