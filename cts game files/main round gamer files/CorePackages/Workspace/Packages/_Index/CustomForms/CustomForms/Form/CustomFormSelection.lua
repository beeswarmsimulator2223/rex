-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Form.CustomFormSelection
-- Decompile time: 2.66 ms

return {
    selectOption = function(a1, a2, a3) -- Line: 17; types: a1: table, a2: table, a3: string
        local v1 = table.clone(a1)
        local v2 = if a2.fieldType ~= "Radio" then
            table.clone(
                a1[a2.fieldId] or {}
            )
        else
            {}
        v2[a3] = if a2.fieldType ~= "Radio" then not v2[a3] else true
        v1[a2.fieldId] = v2

        return v1
    end,
    buildResponse = function(a1, a2) -- Line: 27; types: a1: table, a2: table
        local v1, v2, v3, v4, v5, v6
        local v7 = {}
        local v8 = {}
        local v9 = nil
        local v10 = nil

        for i, j in a1.sections, v9, v10 do
            v1 = nil
            v2 = nil

            for k, n in j.fields, v1, v2 do
                v3 = {}
                v4 = nil
                v5 = nil

                for m, i5 in n.options, v4, v5 do
                    v6 = a2[n.fieldId] or {}

                    if v6[i5.optionId] then
                        table.insert(v3, i5.optionId)
                    end
                end

                if #v3 == 0 or n.fieldType == "Radio" and #v3 ~= 1 then
                    table.insert(v8, n.fieldId)
                end

                table.insert(
                    v7,
                    {fieldId = n.fieldId, optionIds = v3}
                )
            end
        end

        return if #v8 ~= 0 then nil else {answers = v7}, v8
    end,
    draftKey = function(a1) -- Line: 49; types: a1: table
        local fieldId, fieldType, id, optionId, v1, v2, v3, v4
        local u121 = {}

        local function append(a1) -- Line: 51; upvalues: u121 (val); types: a1: string
            table.insert(u121, (("%*:%*"):format(#a1, a1)))
        end

        local formId = a1.formId

        table.insert(u121, (("%*:%*"):format(#formId, formId)))

        local v5 = tostring(#a1.sections)
        table.insert(u121, (("%*:%*"):format(#v5, v5)))

        local v6 = nil
        local v7 = nil

        for i, j in a1.sections, v6, v7 do
            id = j.id
            table.insert(u121, (("%*:%*"):format(#id, id)))

            v3 = tostring(#j.fields)
            table.insert(u121, (("%*:%*"):format(#v3, v3)))

            v4 = nil
            v1 = nil

            for k, n in j.fields, v4, v1 do
                fieldId = n.fieldId
                table.insert(u121, (("%*:%*"):format(#fieldId, fieldId)))

                fieldType = n.fieldType
                table.insert(u121, (("%*:%*"):format(#fieldType, fieldType)))

                v2 = tostring(#n.options)
                table.insert(u121, (("%*:%*"):format(#v2, v2)))

                for m, i5 in n.options do
                    optionId = i5.optionId
                    table.insert(u121, (("%*:%*"):format(#optionId, optionId)))
                end
            end
        end

        return table.concat(u121, ":")
    end,
}