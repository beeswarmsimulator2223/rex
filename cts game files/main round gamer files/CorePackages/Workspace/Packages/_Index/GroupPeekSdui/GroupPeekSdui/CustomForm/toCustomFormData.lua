-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.CustomForm.toCustomFormData
-- Decompile time: 4.75 ms

local u0 = {Radio = "CUSTOM_FORM_FIELD_TYPE_RADIO", Checkbox = "CUSTOM_FORM_FIELD_TYPE_CHECKBOX"}

local function list(a1) -- Line: 10
    if type(a1) == "table" then
        return a1
    end

    return {}
end

local function toDefinition(a1, a2) -- Line: 14; upvalues: u0 (val); types: a1: string
    local fieldSpecs, options, v1, v2, v3, v4, v5, v6
    local v7 = {}
    local v8 = {}
    local formSpecs = if type(a2) ~= "table" then nil else a2.formSpecs
    local sections = if type(formSpecs) ~= "table" then nil else formSpecs.sections
    local v9 = if type(sections) ~= "table" then {} else sections
    local v10 = nil
    local v11 = nil
    local v12, v13 = a1, a2

    for i, j in v9, v10, v11 do
        v1 = {}
        fieldSpecs = j.fieldSpecs
        v2 = if type(fieldSpecs) ~= "table" then {} else fieldSpecs
        v3 = nil
        v4 = nil

        for k, n in v2, v3, v4 do
            v5 = {}
            options = n.options

            for m, i5 in if type(options) ~= "table" then {} else options do
                table.insert(
                    v5,
                    {option_id = i5.optionId, label = i5.label}
                )
            end

            v6 = {
                field_id = n.fieldId,
                field_type = u0[n.type],
                label = n.label,
                options = v5,
            }
            table.insert(v1, v6)
            table.insert(v8, v6)
        end

        table.insert(
            v7,
            {id = j.id, header = j.header, fields = v1}
        )
    end

    return {
        form_id = v12,
        title = if type(v13) ~= "table" then nil else v13.title,
        description = if type(v13) ~= "table" then nil else v13.description,
        sections = v7,
    }, v8
end

local function toResults(a1) -- Line: 45
    local optionResults, v1

    if type(a1) ~= "table" then
        return nil
    end

    local v2 = {}
    local fieldResults = a1.fieldResults
    local v3 = if type(fieldResults) ~= "table" then {} else fieldResults
    local v4 = nil
    local v5 = nil

    for i, j in v3, v4, v5 do
        v1 = {}
        optionResults = j.optionResults

        for k, n in if type(optionResults) ~= "table" then {} else optionResults do
            table.insert(
                v1,
                {
                    option_id = n.optionId,
                    vote_count = n.voteCount,
                    percentage = n.percentage,
                }
            )
        end

        table.insert(
            v2,
            {field_id = j.fieldId, option_results = v1}
        )
    end

    return {total_responses = a1.totalResponses, field_results = v2}
end

local function toViewerResponse(a1, a2) -- Line: 65; types: a2: table
    local multiChoiceOptionIds, v1, v2, v3, values

    if type(if type(a1) ~= "table" then nil else a1.values) ~= "table" then
        return nil
    end

    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a2, v5, v6 do
        v3 = values[j.field_id]

        if type(v3) == "table" then
            v1 = {}

            if type(v3.choiceOptionId) == "string" then
                v1[v3.choiceOptionId] = true
            end

            multiChoiceOptionIds = v3.multiChoiceOptionIds

            for k, n in if type(multiChoiceOptionIds) ~= "table" then {} else multiChoiceOptionIds do
                v1[n] = true
            end

            v2 = {}

            for m, i5 in j.options do
                if v1[i5.option_id] then
                    table.insert(v2, i5.option_id)
                end
            end

            if #v2 > 0 then
                table.insert(
                    v4,
                    {field_id = j.field_id, option_ids = v2}
                )
            end
        end
    end

    return {answers = v4}
end

return function(a1, a2, a3)
    -- Line: 95
    -- upvalues: toDefinition (val), toViewerResponse (val), toResults (val)
    -- types: a1: string, a3: table?
    local v1, v2 = toDefinition(a1, if type(a2) ~= "table" then nil else a2.form)
    return {
        form_definition = v1,
        viewer_response = toViewerResponse(if type(a2) ~= "table" then nil else a2.userResponse, v2),
        results = toResults(if type(a2) ~= "table" then nil else a2.results),
        is_editable = if not a3 then nil else a3.is_editable,
        disabled_message = if not a3 then nil else a3.disabled_message,
    }
end