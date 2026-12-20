-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Sdui.SduiCustomForm
-- Decompile time: 6.99 ms

local v1
local CustomForms = script:FindFirstAncestor("CustomForms")
local Parent = CustomForms.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local CustomFormContainer = require(CustomForms.Form.CustomFormContainer)
local CustomFormSelection = require(CustomForms.Form.CustomFormSelection)
local SduiCustomFormData = require(script.Parent.SduiCustomFormData)

require(script.Parent.getSduiCustomFormVerticalRegistry)

local function getViewerUserId() -- Line: 42; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer
    local UserId = if not LocalPlayer then nil else LocalPlayer.UserId

    if UserId and UserId > 0 then
        return UserId
    end

    return nil
end

local function useResultsRefresh(a1, a2, a3, a4)
    -- Line: 51
    -- upvalues: React (val), SduiCoreSystem (val)
    -- types: a1: string?
    local u7 = React.useRef(a2)
    u7.current = a2
    local u11 = React.useRef(a4)
    u11.current = a4
    local u16 = type(a2) == "function"
    local v1 = {a1, u16, a3}

    React.useEffect(
        function() -- Line: 63; upvalues: a1 (val), u16 (val), a3 (val), u11 (val), SduiCoreSystem (upval), u7 (val)
            if a1 ~= nil and u16 and type(a3) == "number" and not (a3 <= 0) then
                local schedule
                local u7_2 = true
                local u8 = nil
                local u9 = false

                local function reportFailure(a1) -- Line: 71; upvalues: u11 (upval), u9 (ref), SduiCoreSystem (upval)
                    local current = u11.current

                    if not u9 and current then
                        u9 = true
                        current.dependencies.logger.reportError(
                            SduiCoreSystem.SduiErrors.SduiErrorType.FailedToExecuteAction,
                            {
                                propName = "onRefreshResults",
                                componentType = SduiCoreSystem.SduiComponentType.CustomForm,
                                message = tostring(a1),
                            },
                            current.appPage
                        )
                    end
                end

                function schedule()
                    -- Line: 83
                    -- upvalues: u8 (ref), a3 (upval), u7_2 (ref), u7 (upval), schedule (val), reportFailure (val)
                    u8 = task.delay(
                        a3,
                        function()
                            -- Line: 84
                            -- upvalues: u8 (upval), u7_2 (upval), u7 (upval), schedule (upval), reportFailure (upval)
                            u8 = nil

                            if not u7_2 then
                                return
                            end

                            local success, err = pcall(u7.current, nil, nil, nil)

                            if success
                                and type(err) == "table"
                                and type(err.andThen) == "function" then
                                err:andThen(
                                    function() -- Line: 91; upvalues: u7_2 (upval), schedule (upval)
                                        if u7_2 then
                                            schedule()
                                        end
                                    end,
                                    function(a1)
                                        -- Line: 95
                                        -- upvalues: u7_2 (upval), reportFailure (upval), schedule (upval)
                                        if u7_2 then
                                            reportFailure(a1)
                                            schedule()
                                        end
                                    end
                                )
                                return
                            end

                            if not success then
                                reportFailure(err)
                            end

                            schedule()
                        end
                    )
                end

                u8 = task.delay(
                    a3,
                    function()
                        -- Line: 84
                        -- upvalues: u8 (ref), u7_2 (ref), u7 (upval), schedule (val), reportFailure (val)
                        u8 = nil

                        if not u7_2 then
                            return
                        end

                        local success, err = pcall(u7.current, nil, nil, nil)

                        if success and type(err) == "table" and type(err.andThen) == "function" then
                            err:andThen(
                                function() -- Line: 91; upvalues: u7_2 (upval), schedule (upval)
                                    if u7_2 then
                                        schedule()
                                    end
                                end,
                                function(a1)
                                    -- Line: 95
                                    -- upvalues: u7_2 (upval), reportFailure (upval), schedule (upval)
                                    if u7_2 then
                                        reportFailure(a1)
                                        schedule()
                                    end
                                end
                            )
                            return
                        end

                        if not success then
                            reportFailure(err)
                        end

                        schedule()
                    end
                )

                return function() -- Line: 110; upvalues: u7_2 (ref), u8 (ref)
                    u7_2 = false

                    if u8 then
                        task.cancel(u8)
                    end
                end
            end

            return nil
        end,
        v1
    )
end

local function errorText(a1) -- Line: 119; upvalues: React (val), Foundation (val); types: a1: table
    local submissionErrorMessage = a1.submissionErrorMessage

    if submissionErrorMessage and submissionErrorMessage ~= "" then
        return (React.createElement(
            Foundation.Text,
            {
                tag = "size-full-0 auto-y text-body-medium text-align-x-left content-alert",
                Text = submissionErrorMessage,
                LayoutOrder = a1.layoutOrder or 0,
                testId = ("%*--error"):format(a1.testId or "--sdui-custom-form"),
            }
        ))
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 133
    -- upvalues: SduiCustomFormData (val), useResultsRefresh (val), CustomFormSelection (val), errorText (val)
    -- upvalues: SduiCoreSystem (val), React (val), CustomFormContainer (val), Players (val)
    -- types: a1: table
    local u4, v1 = SduiCustomFormData.readDefinition(a1.formDefinition)
    local v2 = a1.viewerResponse ~= nil
    local v3 = useResultsRefresh

    v3(if not u4 then nil else if not v2 then nil else CustomFormSelection.draftKey(u4), a1.onRefreshResults, a1.resultsRefreshIntervalSeconds, a1.sduiContext)

    if a1.formDefinition ~= nil and not v1 then
        local v4

        if not u4 then
            return (errorText(a1))
        end

        v3 = if not v2 then nil else SduiCustomFormData.readResponse(a1.viewerResponse, u4)
        local v5 = if a1.results == nil then
            nil
        else
            SduiCustomFormData.readResults(a1.results, u4)

        if not v2 then
            v4 = false

            if a1.results ~= nil then
                v4 = v5 == nil
            end
        else
            v4 = true

            if v3 ~= nil then
                v4 = false

                if a1.results ~= nil then
                    v4 = v5 == nil
                end
            end
        end

        local onSubmit = a1.onSubmit
        local sduiContext = a1.sduiContext
        local v6 = if type(onSubmit) ~= "function" then
            nil
        else
            function(a1, a2)
                -- Line: 157
                -- upvalues: u4 (val), onSubmit (val), sduiContext (val), SduiCoreSystem (upval)
                -- types: a2: userdata?
                local v1 = {}
                local v2 = nil
                local v3 = nil

                for i, j in u4.sections, v2, v3 do
                    for k, n in j.fields do
                        v1[n.fieldId] = n.fieldType
                    end
                end

                local v4 = {}

                for m, i5 in a1.answers do
                    table.insert(
                        v4,
                        {
                            fieldId = i5.fieldId,
                            fieldType = v1[i5.fieldId],
                            optionIds = i5.optionIds,
                        }
                    )
                end

                local success, err = pcall(
                    onSubmit,
                    nil,
                    v5,
                    {response = {answers = v4}}
                )

                if not success then
                    if sduiContext then
                        sduiContext.dependencies.logger.reportError(
                            SduiCoreSystem.SduiErrors.SduiErrorType.FailedToExecuteAction,
                            {
                                propName = "onSubmit",
                                message = "CustomForm submit callback failed",
                                componentType = SduiCoreSystem.SduiComponentType.CustomForm,
                            },
                            sduiContext.appPage
                        )
                    end

                    error(err, 0)
                end

                return err
            end
        local createElement = React.createElement
        local v7 = {definition = u4}
        v7.response = if not v2 then nil else v3 or {}
        v7.results = v5
        v7.hasInvalidData = v4
        v7.isEditable = a1.isDisabled == false
        v7.disabledMessage = a1.disabledMessage
        v7.isSubmitting = a1.isSubmitting
        v7.errors = SduiCustomFormData.readErrors(a1.validationErrors, u4, a1.submissionErrorMessage or "")
        v7.submitLabel = a1.submitLabel
        v7.resultsSummary = a1.resultsSummary
        v7.requiredErrorMessage = a1.requiredErrorMessage
        v7.submissionErrorMessage = a1.submissionErrorMessage
        local LocalPlayer = Players.LocalPlayer
        local UserId = if not LocalPlayer then nil else LocalPlayer.UserId
        v7.viewerUserId = if not UserId then nil else if not (UserId > 0) then nil else UserId
        v7.onSubmit = v6
        v7.layoutOrder = a1.layoutOrder
        v7.testId = a1.testId or "--sdui-custom-form"

        return createElement(CustomFormContainer, v7)
    end

    return nil
end)