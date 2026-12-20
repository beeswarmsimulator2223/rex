-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Sdui.SduiCustomFormData
-- Decompile time: 16.18 ms

local CustomForms = script:FindFirstAncestor("CustomForms")
require(CustomForms.Form.CustomFormSelection)

local function isId(a1) -- Line: 19
    local v1 = false

    if type(a1) == "string" then
        v1 = #a1 > 0
    end

    return v1
end

local function isOptionalText(a1) -- Line: 23
    local v1 = true

    if a1 ~= nil then
        v1 = type(a1) == "string"
    end

    return v1
end

local function isArray(a1) -- Line: 27
    if type(a1) ~= "table" then
        return false
    end

    local v1 = 0

    for i in a1 do
        if type(i) == "number" and not (i < 1) and i % 1 == 0 then
            v1 = v1 + 1
            continue
        end

        return false
    end

    for j = 1, v1 do
        if a1[j] == nil then
            return false
        end
    end

    return true
end

local function listOrEmpty(a1) -- Line: 47
    if a1 == nil then
        return {}
    end

    return a1
end

local function fieldType(a1) -- Line: 51
    if a1 ~= 1 and a1 ~= "CUSTOM_FORM_FIELD_TYPE_RADIO" then
        if a1 ~= 2 and a1 ~= "CUSTOM_FORM_FIELD_TYPE_CHECKBOX" then
            return nil
        end

        return "Checkbox"
    end

    return "Radio"
end

local function indexFields(a1) -- Line: 118
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1.sections, v2, v3 do
        for k, n in j.fields do
            v1[n.fieldId] = n
        end
    end

    return v1
end

local function hasOption(a1, a2) -- Line: 128; types: a2: string
    for i, j in a1.options do
        if j.optionId == a2 then
            return true
        end
    end

    return false
end

local function readCount(a1) -- Line: 170
    if type(a1) == "number" then
        if not (a1 < 0) and not (a1 > 9007199254740991) and a1 % 1 == 0 then
            return string.format("%.0f", a1)
        end

        return nil
    end

    if type(a1) == "string" and string.match(a1, "^%d+$") then
        local v1 = string.gsub(a1, "^0+", "")

        if v1 == "" then
            v1 = "0"
        end

        if #v1 < 19 then
            return v1
        end

        if #v1 == 19 and v1 <= "9223372036854775807" then
            return v1
        end

        return nil
    end

    return nil
end

return {
    readDefinition = function(a1) -- Line: 63; upvalues: isArray (val)
        if type(a1) == "table" then
            local formId = a1.formId
            local v1 = false

            if type(formId) == "string" then
                v1 = #formId > 0
            end

            if v1 and isArray(a1.sections) then
                local title = a1.title
                v1 = true

                if title ~= nil then
                    v1 = type(title) == "string"
                end

                if v1 then
                    local description = a1.description
                    v1 = true

                    if description ~= nil then
                        v1 = type(description) == "string"
                    end

                    if v1 then
                        local fieldId, fieldType, header, id, label, optionId, v2, v3, v4, v5, v6, v7, v8, v9, v10
                        v1 = {}
                        local v11 = {}
                        local v12 = {}
                        local v13 = 0
                        local v14 = nil
                        local v15 = nil
                        local v16 = a1

                        for i, j in a1.sections, v14, v15 do
                            if type(j) == "table" then
                                id = j.id
                                v2 = false

                                if type(id) == "string" then
                                    v2 = #id > 0
                                end

                                if v2 and not v11[j.id] then
                                    header = j.header
                                    v2 = true

                                    if header ~= nil then
                                        v2 = type(header) == "string"
                                    end

                                    if v2 and isArray(j.fields) then
                                        v11[j.id] = true
                                        v2 = {}
                                        v3 = nil
                                        v4 = nil

                                        for k, n in j.fields, v3, v4 do
                                            if type(n) == "table" then
                                                fieldId = n.fieldId
                                                v5 = false

                                                if type(fieldId) == "string" then
                                                    v5 = #fieldId > 0
                                                end

                                                if v5 and not v12[n.fieldId] then
                                                    fieldType = n.fieldType

                                                    if not (if fieldType == 1 then
                                                        "Radio"
                                                    else
                                                        if fieldType ~= "CUSTOM_FORM_FIELD_TYPE_RADIO" then
                                                            if fieldType == 2 then
                                                                "Checkbox"
                                                            else
                                                                if fieldType
                                                                    ~= "CUSTOM_FORM_FIELD_TYPE_CHECKBOX" then
                                                                    nil
                                                                else
                                                                    "Checkbox"
                                                        else
                                                            "Radio") then
                                                        return nil, true
                                                    end

                                                    label = n.label
                                                    v6 = true

                                                    if label ~= nil then
                                                        v6 = type(label) == "string"
                                                    end

                                                    if v6
                                                        and isArray(n.options)
                                                        and #n.options ~= 0 then
                                                        v12[n.fieldId] = true
                                                        v13 = v13 + 1
                                                        v6 = {}
                                                        v7 = {}
                                                        v8 = nil
                                                        v9 = nil

                                                        for m, i5 in n.options, v8, v9 do
                                                            if type(i5) == "table" then
                                                                optionId = i5.optionId
                                                                v10 = false

                                                                if type(optionId) == "string" then
                                                                    v10 = #optionId > 0
                                                                end

                                                                if v10 and not v7[i5.optionId] then
                                                                    if type(i5.label) ~= "string" then
                                                                        return nil
                                                                    end

                                                                    v7[i5.optionId] = true
                                                                    table.insert(
                                                                        v6,
                                                                        {optionId = i5.optionId, label = i5.label}
                                                                    )
                                                                    continue
                                                                end
                                                            end

                                                            return nil
                                                        end

                                                        table.insert(
                                                            v2,
                                                            {fieldId = n.fieldId, fieldType = v5, label = n.label, options = v6}
                                                        )
                                                        continue
                                                    end

                                                    return nil
                                                end
                                            end

                                            return nil
                                        end

                                        table.insert(
                                            v1,
                                            {id = j.id, header = j.header, fields = v2}
                                        )
                                        continue
                                    end

                                    return nil
                                end
                            end

                            return nil
                        end

                        if v13 == 0 then
                            return nil
                        end

                        return {
                            formId = v16.formId,
                            title = v16.title,
                            description = v16.description,
                            sections = v1,
                        }
                    end
                end

                return nil
            end
        end

        return nil
    end,
    readResponse = function(a1, a2) -- Line: 137; upvalues: isArray (val), indexFields (val)
        local fieldId, v1, v2, v3, v4, v5, v6

        if type(a1) ~= "table" then
            return nil
        end

        local answers = a1.answers

        if not isArray(
            if answers ~= nil then answers else {}
        ) then
            return nil
        end

        local v7 = indexFields(a2)
        local v8 = {}
        local v9 = nil
        local v10 = nil

        for i, j in v6, v9, v10 do
            if type(j) == "table" then
                fieldId = j.fieldId
                v1 = false

                if type(fieldId) == "string" then
                    v1 = #fieldId > 0
                end

                if v1 and not v8[j.fieldId] then
                    v1 = v7[j.fieldId]

                    if v1 and isArray(j.optionIds) and #j.optionIds ~= 0 then
                        if v1.fieldType == "Radio" and #j.optionIds ~= 1 then
                            return nil
                        end

                        v2 = {}
                        v3 = nil
                        v4 = nil

                        for k, n in j.optionIds, v3, v4 do
                            v5 = false

                            if type(n) == "string" then
                                v5 = #n > 0
                            end

                            if v5 then
                                for m, i5 in v1.options do
                                    if i5.optionId == n then
                                        if not v2[n] then
                                            v2[n] = true
                                            break
                                        end

                                        return nil
                                    end
                                end

                                if false then
                                    v2[n] = true
                                    continue
                                end
                            end

                            return nil
                        end

                        v8[j.fieldId] = v2
                        continue
                    end

                    return nil
                end
            end

            return nil
        end

        return v8
    end,
    readResults = function(a1, a2) -- Line: 187; upvalues: isArray (val), readCount (val), indexFields (val)
        local fieldId, optionId, optionResults, percentage, v1, v2, v3, v4, v5, v6, v7

        if type(a1) ~= "table" then
            return nil
        end

        local fieldResults = a1.fieldResults

        if not isArray(
            if fieldResults ~= nil then fieldResults else {}
        ) then
            return nil
        end

        local v8 = readCount(if a1.totalResponses ~= nil then a1.totalResponses else 0)

        if not v8 then
            return nil
        end

        local v9 = indexFields(a2)
        local v10 = {totalResponses = v8}
        v10.fields = {}
        local v11 = nil
        local v12 = nil

        for i, j in v7, v11, v12 do
            if type(j) == "table" then
                fieldId = j.fieldId
                v1 = false

                if type(fieldId) == "string" then
                    v1 = #fieldId > 0
                end

                if v1 then
                    v1 = v9[j.fieldId]
                    optionResults = j.optionResults
                    v2 = if optionResults ~= nil then optionResults else {}

                    if v1 and not v10.fields[j.fieldId] and isArray(v2) then
                        v3 = {}
                        v4 = nil
                        v5 = nil

                        for k, n in v2, v4, v5 do
                            if type(n) == "table" then
                                optionId = n.optionId
                                v6 = false

                                if type(optionId) == "string" then
                                    v6 = #optionId > 0
                                end

                                if v6 then
                                    for m, i5 in v1.options do
                                        if i5.optionId == n.optionId then
                                            if false then
                                                return nil
                                            end

                                            v6 = readCount(if n.voteCount ~= nil then n.voteCount else 0)
                                            percentage = if n.percentage ~= nil then
                                                n.percentage
                                            else
                                                0

                                            if v6
                                                and not v3[n.optionId]
                                                and type(percentage) == "number" then
                                                if not (percentage < 0)
                                                    and not (percentage > 100)
                                                    and percentage % 1 == 0 then
                                                    v3[n.optionId] = {voteCount = v6, percentage = percentage}
                                                    break
                                                end

                                                return nil
                                            end

                                            return nil
                                        end
                                    end

                                    v6 = false

                                    if v6 then
                                        v6 = readCount(if n.voteCount ~= nil then n.voteCount else 0)
                                        percentage = if n.percentage ~= nil then n.percentage else 0

                                        if v6
                                            and not v3[n.optionId]
                                            and type(percentage) == "number" then
                                            if not (percentage < 0)
                                                and not (percentage > 100)
                                                and percentage % 1 == 0 then
                                                v3[n.optionId] = {voteCount = v6, percentage = percentage}
                                                continue
                                            end

                                            return nil
                                        end

                                        return nil
                                    end
                                end
                            end

                            return nil
                        end

                        for i6, i7 in v1.options do
                            if not v3[i7.optionId] then
                                v3[i7.optionId] = {voteCount = "0", percentage = 0}
                            end
                        end

                        v10.fields[j.fieldId] = v3
                        continue
                    end

                    return nil
                end
            end

            return nil
        end

        return v10
    end,
    readErrors = function(a1, a2, a3) -- Line: 235; upvalues: isArray (val), indexFields (val); types: a3: string
        local fieldId, message_2, v1, v2
        local v3 = {fields = {}, form = {}}

        if a1 == nil then
            return v3
        end

        if type(a1) ~= "table" then
            v2 = nil
        else
            local errors = a1.errors
            v2 = if errors ~= nil then errors else {}
        end

        if not isArray(v2) then
            table.insert(v3.form, a3)
            return v3
        end

        local v4 = indexFields(a2)
        local v5 = nil
        local v6 = nil
        local v7 = a3

        for i, j in v2, v5, v6 do
            message_2 = if type(j) ~= "table" then
                v7
            else
                if type(j.message) ~= "string" then
                    v7
                else
                    if j.message == "" then v7 else j.message
            fieldId = if type(j) ~= "table" then nil else j.fieldId

            if type(fieldId) ~= "string" or not v4[fieldId] then
                table.insert(v3.form, message_2)
            else
                v1 = v3.fields[fieldId] or {}
                table.insert(v1, message_2)

                v3.fields[fieldId] = v1
            end
        end

        return v3
    end,
}