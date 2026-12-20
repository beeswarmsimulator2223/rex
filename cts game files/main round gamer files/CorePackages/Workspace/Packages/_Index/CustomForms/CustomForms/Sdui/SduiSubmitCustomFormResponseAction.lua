-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Sdui.SduiSubmitCustomFormResponseAction
-- Decompile time: 6.98 ms

local CustomForms = script:FindFirstAncestor("CustomForms")
local Parent = CustomForms.Parent
local Promise = require(Parent.Promise)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local customFormEntry = require(CustomForms.Sdui.customFormEntry)
local getSduiCustomFormVerticalRegistry = require(CustomForms.Sdui.getSduiCustomFormVerticalRegistry)

local function isId(a1) -- Line: 19
    local v1 = false

    if type(a1) == "string" then
        v1 = a1 ~= ""
    end

    return v1
end

local function readAnswers(a1) -- Line: 23
    if type(a1) == "table" and type(a1.answers) == "table" then
        local fieldId, v1, v2, v3, v4
        local v5 = {}
        local v6 = nil
        local v7 = nil

        for i, j in a1.answers, v6, v7 do
            if type(j) == "table" then
                fieldId = j.fieldId
                v3 = false

                if type(fieldId) == "string" then
                    v3 = fieldId ~= ""
                end

                if v3 and type(j.optionIds) == "table" then
                    if j.fieldType ~= "Radio" and j.fieldType ~= "Checkbox" then
                        return nil
                    end

                    v3 = {}
                    v4 = nil
                    v1 = nil

                    for k, n in j.optionIds, v4, v1 do
                        v2 = false

                        if type(n) == "string" then
                            v2 = n ~= ""
                        end

                        if not v2 then
                            return nil
                        end

                        table.insert(v3, n)
                    end

                    table.insert(
                        v5,
                        {fieldId = j.fieldId, fieldType = j.fieldType, optionIds = v3}
                    )
                    continue
                end
            end

            return nil
        end

        return v5
    end

    return nil
end

local function reportInvalid(a1, a2)
    -- Line: 47
    -- upvalues: SduiErrorType (val), SduiActionType (val), Promise (val)
    -- types: a2: string
    a1.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {name = SduiActionType.SubmitCustomFormResponse, message = a2},
        a1.appPage
    )
    return Promise.reject(a2)
end

return function(a1, a2, a3)
    -- Line: 58
    -- upvalues: readAnswers (val), reportInvalid (val), getSduiCustomFormVerticalRegistry (val), customFormEntry (val)
    -- upvalues: Promise (val), SduiErrorType (val), SduiActionType (val)
    local actionParams
    local u9 = readAnswers(
        (if not a1 then {} else if not a1.actionParams then {} else a1.actionParams).response
    )
    local configKey = a3.configKey
    local entityId = actionParams.entityId
    local v1 = false

    if type(entityId) == "string" then
        v1 = entityId ~= ""
    end

    if v1 then
        local formId = actionParams.formId
        v1 = false

        if type(formId) == "string" then
            v1 = formId ~= ""
        end

        if v1 then
            local cfVertical = actionParams.cfVertical
            v1 = false

            if type(cfVertical) == "string" then
                v1 = cfVertical ~= ""
            end

            if v1 and u9 then
                v1 = false

                if type(configKey) == "string" then
                    v1 = configKey ~= ""
                end

                if v1 then
                    assert(u9 and configKey, "checked above")

                    v1 = getSduiCustomFormVerticalRegistry().getVertical(actionParams.cfVertical)

                    if not v1 then
                        return reportInvalid(a3, (("No CustomForm adapter for cfVertical: %*"):format(actionParams.cfVertical)))
                    end

                    local u77 = {
                        entityId = actionParams.entityId,
                        formId = actionParams.formId,
                        cfVertical = actionParams.cfVertical,
                        answers = u9,
                    }
                    u77.current = customFormEntry.findForm(configKey, actionParams.formId)
                    local fetchResults = v1.fetchResults

                    return (((Promise.try(v1.submit, u77)):catch(function(a1)
                        -- Line: 96
                        -- upvalues: a3 (val), SduiErrorType (upval), SduiActionType (upval), Promise (upval)
                        a3.dependencies.logger.reportError(
                            SduiErrorType.FailedToExecuteAction,
                            {
                                name = SduiActionType.SubmitCustomFormResponse,
                                message = tostring(a1),
                            },
                            a3.appPage
                        )
                        return Promise.reject(a1)
                    end)):andThen(function()
                        -- Line: 104
                        -- upvalues: fetchResults (val), Promise (upval), u77 (val), a3 (val), SduiErrorType (upval)
                        -- upvalues: SduiActionType (upval)
                        if not fetchResults then
                            return nil
                        end

                        return (Promise.try(fetchResults, u77)):catch(function(a1)
                            -- Line: 109
                            -- upvalues: a3 (upval), SduiErrorType (upval), SduiActionType (upval)
                            a3.dependencies.logger.reportError(
                                SduiErrorType.FailedToExecuteAction,
                                {
                                    name = SduiActionType.SubmitCustomFormResponse,
                                    message = ("Results after submit failed: %*"):format((tostring(a1))),
                                },
                                a3.appPage
                            )
                            return nil
                        end)
                    end)):andThen(function(a1)
                        -- Line: 117
                        -- upvalues: customFormEntry (upval), u77 (val), a3 (val), SduiErrorType (upval)
                        -- upvalues: SduiActionType (upval), configKey (val), u9 (val)
                        if a1 ~= nil and not customFormEntry.isFormData(a1, u77.formId) then
                            a3.dependencies.logger.reportError(
                                SduiErrorType.FailedToUpdateDataStores,
                                {
                                    name = SduiActionType.SubmitCustomFormResponse,
                                    message = ("Fresh data for form %* is for another form"):format(u77.formId),
                                },
                                a3.appPage
                            )

                            a1 = nil
                        end

                        if not customFormEntry.updateForm(
                            configKey,
                            u77.formId,
                            function(a1_2) -- Line: 125; upvalues: a1 (ref), u9 (upval)
                                if a1 == nil then
                                    local v1 = {}

                                    for i, j in u9 do
                                        table.insert(
                                            v1,
                                            {
                                                field_id = j.fieldId,
                                                option_ids = j.optionIds,
                                            }
                                        )
                                    end

                                    local v2 = table.clone(a1_2)
                                    v2.viewer_response = {answers = v1}
                                    v2.results = nil

                                    return v2
                                else
                                    return a1
                                end
                            end
                        ) then
                            a3.dependencies.logger.reportError(
                                SduiErrorType.FailedToUpdateDataStores,
                                {
                                    name = SduiActionType.SubmitCustomFormResponse,
                                    message = ("No form %* under %* to show the response"):format(u77.formId, configKey),
                                },
                                a3.appPage
                            )
                        end
                    end)
                end
            end
        end
    end

    return reportInvalid(a3, "Missing entityId, formId, cfVertical, response answers, or configKey")
end