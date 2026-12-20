-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CustomForms.CustomForms.Sdui.customFormEntry
-- Decompile time: 5.77 ms

local v1
local Parent = script:FindFirstAncestor("CustomForms").Parent
local SduiInputDataUpdates = require(Parent.SduiSharedUtilities).SduiInputDataUpdates
local tutils = require(Parent.tutils)
local FFlagCustomFormFindFeedEntryForms = require(Parent.SharedFlags).FFlagCustomFormFindFeedEntryForms

local function isForm(a1, a2) -- Line: 17; types: a1: table, a2: string
    local custom_form = a1.custom_form
    local form_definition = if type(custom_form) ~= "table" then nil else custom_form.form_definition
    local v1 = false

    if type(form_definition) == "table" then
        v1 = form_definition.form_id == a2
    end

    return v1
end

local function asTable(a1) -- Line: 21
    if type(a1) == "table" then
        return a1
    end

    return nil
end

local function feedEntryInputData(a1) -- Line: 28
    local v1 = if type(a1) ~= "table" then nil else a1
    local input_data = v1 and v1.input_data
    local v2 = if type(input_data) ~= "table" then nil else input_data
    local kind = v2 and v2.kind
    local v3 = if type(kind) ~= "table" then nil else kind
    local value = v3 and v3.value

    if type(value) == "table" then
        return value
    end

    return nil
end

local function findFeedForm(a1, a2) -- Line: 35; types: a2: string
    local custom_form, form_definition, input_data, kind, v1, v2, v3, v4, v5, value

    if (if type(a1) ~= "table" then nil else a1) == nil then
        return nil, nil
    end

    local v6 = nil
    local v7 = nil

    for i, j in v3, v6, v7 do
        v5 = if type(j) ~= "table" then nil else j
        input_data = v5 and v5.input_data
        v1 = if type(input_data) ~= "table" then nil else input_data
        kind = v1 and v1.kind
        v2 = if type(kind) ~= "table" then nil else kind
        value = v2 and v2.value
        v4 = if type(value) ~= "table" then nil else value

        if v4 then
            custom_form = v4.custom_form
            form_definition = if type(custom_form) ~= "table" then nil else custom_form.form_definition
            v5 = false

            if type(form_definition) == "table" then
                v5 = form_definition.form_id == v8
            end

            if v5 then
                return i, v4.custom_form
            end
        end
    end

    return nil, nil
end

local function replaceFeedForm(a1, a2, a3)
    -- Line: 51
    -- upvalues: findFeedForm (val)
    -- types: a1: table, a2: string, a3: function
    local v1, v2 = findFeedForm(a1, a2)

    if v1 ~= nil and v2 ~= nil then
        local v3 = a3(v2)
        local form_definition = if type(v3) ~= "table" then nil else v3.form_definition
        local v4 = false

        if type(form_definition) == "table" then
            v4 = form_definition.form_id == a2
        end

        if not v4 then
            return nil
        end

        local clone = table.clone
        local v5 = a1[v1]
        v4 = clone(if type(v5) ~= "table" then nil else v5)
        local clone_2 = table.clone
        local input_data = v4.input_data
        local v6 = clone_2(if type(input_data) ~= "table" then nil else input_data)
        local clone_3 = table.clone
        local kind = v6.kind
        v5 = clone_3(if type(kind) ~= "table" then nil else kind)
        local clone_4 = table.clone
        local value = v5.value
        local v7 = clone_4(if type(value) ~= "table" then nil else value)
        v7.custom_form = v3
        v5.value = v7
        v6.kind = v5
        v4.input_data = v6
        local v8 = table.clone(a1)
        v8[v1] = v4

        return v8
    end

    return nil
end

local function findForm(a1, a2)
    -- Line: 77
    -- upvalues: SduiInputDataUpdates (val), FFlagCustomFormFindFeedEntryForms (val), findFeedForm (val)
    -- types: a1: string, a2: string
    local v1 = SduiInputDataUpdates.findInputData(
        a1,
        function(a1) -- Line: 78; upvalues: a2 (val)
            local custom_form = a1.custom_form
            local form_definition = if type(custom_form) ~= "table" then
                nil
            else
                custom_form.form_definition
            local v1 = false

            if type(form_definition) == "table" then
                v1 = form_definition.form_id == a2
            end

            return v1
        end
    )

    if v1 then
        return v1.custom_form
    end

    if FFlagCustomFormFindFeedEntryForms then
        local v2 = SduiInputDataUpdates.findInputData(
            a1,
            function(a1) -- Line: 85; upvalues: findFeedForm (upval), a2 (val)
                return findFeedForm(a1.entry_map, a2) ~= nil
            end
        )

        if v2 then
            local v3
            _, v3 = findFeedForm(v2.entry_map, a2)

            return v3
        end
    end

    return nil
end

return {
    isFormData = function(a1, a2) -- Line: 11; types: a2: string
        local form_definition = if type(a1) ~= "table" then nil else a1.form_definition
        local v1 = false

        if type(form_definition) == "table" then
            v1 = form_definition.form_id == a2
        end

        return v1
    end,
    findForm = findForm,
    updateForm = function(a1, a2, a3)
        -- Line: 101
        -- upvalues: FFlagCustomFormFindFeedEntryForms (val), findForm (val), tutils (val), SduiInputDataUpdates (val)
        -- upvalues: findFeedForm (val), replaceFeedForm (val)
        -- types: a1: string, a2: string, a3: function
        local v1

        if FFlagCustomFormFindFeedEntryForms then
            v1 = findForm(a1, a2)

            if v1 == nil then
                return false
            end

            local u11 = a3(v1)
            local form_definition = if type(u11) ~= "table" then nil else u11.form_definition
            local v2 = false

            if type(form_definition) == "table" then
                v2 = form_definition.form_id == a2
            end

            if not v2 then
                return false
            end

            if tutils.deepEqual(u11, v1) then
                return true
            end

            function a3(a1) -- Line: 116; upvalues: u11 (val)
                return u11
            end
        end

        v1 = SduiInputDataUpdates.updateInputDataField(
            a1,
            function(a1) -- Line: 122; upvalues: a2 (val)
                local custom_form = a1.custom_form
                local form_definition = if type(custom_form) ~= "table" then
                    nil
                else
                    custom_form.form_definition
                local v1 = false

                if type(form_definition) == "table" then
                    v1 = form_definition.form_id == a2
                end

                return v1
            end,
            "custom_form",
            function(a1) -- Line: 126; upvalues: a3 (ref), a2 (val)
                local v1 = a3(a1)
                local form_definition = if type(v1) ~= "table" then nil else v1.form_definition
                local v2 = false

                if type(form_definition) == "table" then
                    v2 = form_definition.form_id == a2
                end

                if v2 then
                    return v1
                end

                return nil
            end
        )

        if not v1 and FFlagCustomFormFindFeedEntryForms then
            return (SduiInputDataUpdates.updateInputDataField(
                a1,
                function(a1) -- Line: 135; upvalues: findFeedForm (upval), a2 (val)
                    return findFeedForm(a1.entry_map, a2) ~= nil
                end,
                "entry_map",
                function(a1) -- Line: 139; upvalues: replaceFeedForm (upval), a2 (val), a3 (ref)
                    return (replaceFeedForm(a1, a2, a3))
                end
            ))
        end

        return v1
    end,
}