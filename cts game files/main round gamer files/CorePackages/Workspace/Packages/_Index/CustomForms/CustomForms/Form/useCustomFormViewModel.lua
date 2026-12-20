-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Form.useCustomFormViewModel
-- Decompile time: 10.39 ms

local Parent = (script:FindFirstAncestor("CustomForms")).Parent
local React = require(Parent.React)

require(script.Parent.CustomFormView)

local CustomFormSelection = require(script.Parent.CustomFormSelection)

local function isPromise(a1) -- Line: 40
    local v1 = false

    if type(a1) == "table" then
        v1 = type(a1.andThen) == "function"
    end

    return v1
end

return function(a1) -- Line: 44; upvalues: React (val), CustomFormSelection (val); types: a1: table
    local optionId_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14
    local definition = a1.definition
    local v15, u667 = React.useState({})
    local v16, u11 = React.useState(false)
    local v17, u699 = React.useState(false)
    local v18, u21 = React.useState(false)
    local u25 = React.useRef(0)

    React.useEffect(
        function() -- Line: 52; upvalues: u25 (val)
            return function() -- Line: 53; upvalues: u25 (upval)
                local v1 = u25
                v1.current = v1.current + 1
            end
        end,
        {}
    )

    local u707 = React.useRef(nil)
    local v19, u722 = React.useState(0)
    local response = a1.response
    local v20 = response ~= nil
    local v21 = a1.hasInvalidData == true
    local v22 = true

    if a1.isSubmitting ~= true then
        v22 = v18
    end

    local v23 = if response == nil then v15 else response
    local errors = a1.errors or {fields = {}, form = {}}
    local onSubmit = a1.onSubmit
    local u90 = false

    if a1.isEditable == true then
        u90 = not v22

        if u90 then
            u90 = not v20

            if u90 then
                u90 = not v21

                if u90 then
                    u90 = type(onSubmit) == "function"
                end
            end
        end
    end

    local u104, v24 = CustomFormSelection.buildResponse(definition, v23)
    local v25 = {}

    for i, j in v24 do
        v25[j] = true
    end

    local v26 = a1.testId or "--custom-form"

    local function change(a1, a2)
        -- Line: 82
        -- upvalues: u90 (val), u667 (val), CustomFormSelection (upval), u699 (val)
        -- types: a2: string
        if u90 then
            u667(function(a1_2) -- Line: 84; upvalues: CustomFormSelection (upval), a1 (val), a2 (val)
                return CustomFormSelection.selectOption(a1_2, a1, a2)
            end)

            u699(false)
        end
    end

    local function submit()
        -- Line: 91
        -- upvalues: u90 (val), u11 (val), u104 (val), onSubmit (val), u707 (val), u699 (val), u25 (val), u21 (val)
        if not u90 then
            return
        end

        u11(true)

        if u104 and onSubmit then
            local success, err = pcall(onSubmit, u104, u707.current)
            u699(not success)

            if success then
                local v1 = false

                if type(err) == "table" then
                    v1 = type(err.andThen) == "function"
                end

                if v1 then
                    v1 = u25
                    v1.current = v1.current + 1
                    local current = u25.current

                    u21(true)

                    local function settle() -- Line: 103; upvalues: u25 (upval), current (val), u21 (upval)
                        if u25.current == current then
                            u21(false)
                        end
                    end

                    local v2 = err:andThen(
                        settle,
                        function() -- Line: 108; upvalues: u25 (upval), current (val), u21 (upval), u699 (upval)
                            if u25.current == current then
                                u21(false)
                            end

                            if u25.current == current then
                                u699(true)
                            end
                        end
                    )

                    if type(v2) == "table" and type(v2.finally) == "function" then
                        v2:finally(settle)
                    end
                end
            end
        end
    end

    local results = a1.results
    local v27 = {}
    local v28 = nil
    local v29 = nil
    local v30 = a1

    for k, n in definition.sections, v28, v29 do
        v1 = {}
        v2 = nil
        v3 = nil

        for m, i5 in n.fields, v2, v3 do
            v4 = ("%*--field-%*"):format(v26, i5.fieldId)
            v5 = v23[i5.fieldId] or {}
            v6 = if not results then nil else results.fields[i5.fieldId]
            v7 = v20 and v6 ~= nil
            v8 = false

            if i5.fieldType == "Radio" then
                v8 = not v7 and v19 > 0
            end

            v9 = {}
            optionId_2 = ""
            v10 = nil
            v11 = nil

            for i6, i7 in i5.options, v10, v11 do
                if v5[i7.optionId] == true then
                    optionId_2 = i7.optionId
                end

                v14 = if not v7 then
                    nil
                else
                    if not v6 then nil else v6[i7.optionId] or {voteCount = "0", percentage = 0}
                table.insert(
                    v9,
                    {
                        optionId = i7.optionId,
                        label = i7.label,
                        isChosen = v13,
                        result = if not v14 then nil else {percentage = v14.percentage},
                        onActivated = function()
                            -- Line: 149
                            -- upvalues: i5 (val), i7 (val), u90 (val), u667 (val), CustomFormSelection (upval)
                            -- upvalues: u699 (val)
                            local u0 = i5
                            local optionId = i7.optionId

                            if u90 then
                                u667(function(a1)
                                    -- Line: 84
                                    -- upvalues: CustomFormSelection (upval), u0 (val), optionId (val)
                                    return CustomFormSelection.selectOption(a1, u0, optionId)
                                end)

                                u699(false)
                            end
                        end,
                        testId = ("%*--option-%*"):format(v4, i7.optionId),
                    }
                )
            end

            v11 = {fieldId = i5.fieldId, fieldType = i5.fieldType}
            v11.label = if i5.label == definition.title then nil else i5.label
            v11.options = v9
            v11.showResults = v7
            v11.rowWidth = if not v8 then nil else v19
            v11.selectedRadio = optionId_2

            function v11.onRadioChanged(a1)
                -- Line: 163
                -- upvalues: i5 (val), u90 (val), u667 (val), CustomFormSelection (upval), u699 (val)
                -- types: a1: string
                local u1 = i5

                if u90 then
                    u667(function(a1_2) -- Line: 84; upvalues: CustomFormSelection (upval), u1 (val), a1 (val)
                        return CustomFormSelection.selectOption(a1_2, u1, a1)
                    end)

                    u699(false)
                end
            end

            v12 = errors.fields[i5.fieldId] or {}
            v11.errors = v12
            v11.requiredMessage = if not v16 then
                nil
            else
                if not v25[i5.fieldId] then
                    nil
                else
                    if v20 then nil else v30.requiredErrorMessage
            v11.testId = v4

            table.insert(v1, v11)
        end

        table.insert(
            v27,
            {
                id = n.id,
                header = n.header,
                fields = v1,
                testId = ("%*--section-%*"):format(v26, n.id),
            }
        )
    end

    local resultsSummary = v30.resultsSummary
    v28 = {title = definition.title}
    v28.description = if definition.description == definition.title then
        nil
    else
        definition.description
    v28.sections = v27
    v28.isEditable = u90
    v28.isSubmitting = v22
    v28.summary = if not v20 then
        nil
    else
        if not results then
            nil
        else
            if type(resultsSummary) ~= "string" then
                nil
            else
                if resultsSummary == "" then nil else resultsSummary
    v28.disabledMessage = if v30.isEditable == true then
        nil
    else
        if v20 then nil else v30.disabledMessage
    v28.formErrors = errors.form
    v28.failureMessage = if v21 then
        v30.submissionErrorMessage
    else
        if not v17 then nil else v30.submissionErrorMessage
    v28.submitLabel = if v20 then nil else v30.submitLabel
    v28.submitRef = u707
    v28.onSubmit = submit

    function v28.onSectionsSizeChanged(a1) -- Line: 198; upvalues: u722 (val); types: a1: userdata
        u722(a1.AbsoluteSize.X)
    end

    v28.viewerUserId = v30.viewerUserId
    v28.layoutOrder = v30.layoutOrder
    v28.testId = v26

    return v28
end