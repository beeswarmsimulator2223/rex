-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryNormalizer
-- Decompile time: 19.53 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local FFlagSduiErrorPaths = require(SduiCoreSystem.Parent.SharedFlags).FFlagSduiErrorPaths

require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local function tryResolveTemplatePair(a1, a2, a3)
    -- Line: 71
    -- upvalues: FFlagSduiErrorPaths (val)
    -- types: a1: string?
    if a2 ~= nil then
        return a2, true, nil
    end

    if a1 and a1 ~= "" then
        local v1 = a3.getTemplateForRobloxComponent(a1)

        if v1 then
            local v2 = v1
            local v3 = false

            if FFlagSduiErrorPaths then
                return v2, v3, a1
            end

            return v2, v3, nil
        end
    end

    return nil, false, nil
end

local function resolveItemOverrides(a1, a2) -- Line: 101; upvalues: FFlagSduiErrorPaths (val); types: a1: table?
    if a1 ~= nil and next(a1) ~= nil then
        local inline_component, roblox_component, v1, v2, v3, v4, v5
        local v6 = {}
        local v7 = nil
        local v8 = nil

        for i, j in a1, v7, v8 do
            roblox_component = j.roblox_component
            inline_component = j.inline_component

            if inline_component ~= nil then
                v4 = inline_component
                v5 = true
                v1 = nil
            elseif not roblox_component or roblox_component == "" then
                v4 = nil
                v5 = false
                v1 = nil
            else
                v3 = a2.getTemplateForRobloxComponent(roblox_component)

                if not v3 then
                    v4 = nil
                    v5 = false
                    v1 = nil
                else
                    v4 = v3
                    v5 = false
                    v1 = if not FFlagSduiErrorPaths then nil else roblox_component
                end
            end

            v2 = {
                template = v4,
                isInline = v5,
                robloxComponent = if not FFlagSduiErrorPaths then nil else v1,
                inputs = j.inputs,
                sortRankProp = j.sort_rank,
            }
            v6[i] = v2
        end

        return v6
    end

    return nil
end

local function pickTemplate(a1, a2, a3, a4, a5, a6)
    -- Line: 127
    -- upvalues: FFlagSduiErrorPaths (val)
    -- types: a2: table?, a4: boolean, a5: string?
    local v1, v2, v3, v4, v5
    local roblox_component = if typeof(a1) ~= "table" then nil else a1.roblox_component
    local inline_component = if typeof(a1) ~= "table" then nil else a1.inline_component

    if inline_component ~= nil then
        v4 = inline_component
        v5 = true
        v1 = nil
    elseif not roblox_component or roblox_component == "" then
        v4 = nil
        v5 = false
        v1 = nil
    else
        v2 = a6.getTemplateForRobloxComponent(roblox_component)

        if not v2 then
            v4 = nil
            v5 = false
            v1 = nil
        else
            v4 = v2
            v5 = false
            v1 = if not FFlagSduiErrorPaths then nil else roblox_component
        end
    end

    if v4 then
        v2 = v4
        v3 = v5

        if FFlagSduiErrorPaths then
            return v2, v3, v1
        end

        return v2, v3, nil
    end

    if a2 and a2.template then
        local template = a2.template
        local isInline = a2.isInline

        if FFlagSduiErrorPaths then
            return template, isInline, a2.robloxComponent
        end

        return template, isInline, nil
    end

    v2 = a3
    v3 = a4

    if FFlagSduiErrorPaths then
        return v2, v3, a5
    end

    return v2, v3, nil
end

local function resolveDefaultTemplate(a1, a2) -- Line: 156; upvalues: tryResolveTemplatePair (val)
    if a1 == nil then
        return nil, false, nil
    end

    return tryResolveTemplatePair(a1.roblox_component, a1.inline_component, a2)
end

local function buildBoundEntry(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 209
    -- upvalues: pickTemplate (val), FFlagSduiErrorPaths (val)
    -- types: a2: string?, a4: boolean, a5: string?, a6: table?, a8: table?
    local v1
    local v2 = if not FFlagSduiErrorPaths then nil else a5
    local v3, v4, v5 = pickTemplate(a1, if not a8 then nil else if not a2 then nil else a8[a2], a3, a4, v2, a9)
    local sort_rank = if typeof(a1) ~= "table" then nil else a1.sort_rank
    local v6 = {sourceMode = "data", item = a1, identifier = a2}
    v6.inputs = v1 and v1.inputs or a6
    v6.template = v3
    v6.isInline = v4
    v6.robloxComponent = if not FFlagSduiErrorPaths then nil else v5
    v6.sortRankProp = sort_rank or v1 and v1.sortRankProp or a7

    return v6
end

return {
    normalizeLiteralItems = function(a1, a2, a3) -- Line: 168; upvalues: FFlagSduiErrorPaths (val); types: a1: table
        local identifier, inline_component_2, roblox_component_2, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
        local inputs = if not a2 then nil else a2.inputs
        local sort_rank = if not a2 then nil else a2.sort_rank

        if a2 ~= nil then
            local roblox_component = a2.roblox_component
            local inline_component = a2.inline_component

            if inline_component ~= nil then
                v10 = inline_component
                v11 = true
                v12 = nil
            elseif not roblox_component or roblox_component == "" then
                v10 = nil
                v11 = false
                v12 = nil
            else
                v1 = a3.getTemplateForRobloxComponent(roblox_component)

                if not v1 then
                    v10 = nil
                    v11 = false
                    v12 = nil
                else
                    v10 = v1
                    v11 = false
                    v12 = if not FFlagSduiErrorPaths then nil else roblox_component
                end
            end
        else
            v10 = nil
            v11 = false
            v12 = nil
        end

        local v13 = {}
        v1 = nil
        local v14 = nil

        for i, j in a1, v1, v14 do
            identifier = j.identifier

            if identifier == "" then
                identifier = nil
            end

            v5 = if not FFlagSduiErrorPaths then nil else v12
            roblox_component_2 = if typeof(j) ~= "table" then nil else j.roblox_component
            inline_component_2 = if typeof(j) ~= "table" then nil else j.inline_component

            if inline_component_2 ~= nil then
                v6 = inline_component_2
                v7 = true
                v8 = nil
            elseif not roblox_component_2 or roblox_component_2 == "" then
                v6 = nil
                v7 = false
                v8 = nil
            else
                v9 = v15.getTemplateForRobloxComponent(roblox_component_2)

                if not v9 then
                    v6 = nil
                    v7 = false
                    v8 = nil
                else
                    v6 = v9
                    v7 = false
                    v8 = if not FFlagSduiErrorPaths then nil else roblox_component_2
                end
            end

            if not v6 then
                v2 = v10
                v3 = v11
                v4 = if not FFlagSduiErrorPaths then nil else v5
            else
                v2 = v6
                v3 = v7
                v4 = if not FFlagSduiErrorPaths then nil else v8
            end

            table.insert(
                v13,
                {
                    sourceMode = "literal",
                    item = j,
                    identifier = identifier,
                    inputs = j.inputs or inputs,
                    template = v2,
                    isInline = v3,
                    robloxComponent = if not FFlagSduiErrorPaths then nil else v4,
                    sortRankProp = j.sort_rank or sort_rank,
                }
            )
        end

        return v13
    end,
    normalizeBoundData = function(a1, a2, a3, a4)
        -- Line: 252
        -- upvalues: FFlagSduiErrorPaths (val), resolveItemOverrides (val), buildBoundEntry (val)
        -- types: a3: table?
        local identifier, v1, v2, v3, v4, v5, v6

        if typeof(a1) ~= "table" then
            return {}
        end

        local inputs = if not a2 then nil else a2.inputs
        local sort_rank = if not a2 then nil else a2.sort_rank

        if a2 ~= nil then
            local roblox_component = a2.roblox_component
            local inline_component = a2.inline_component

            if inline_component ~= nil then
                v4 = inline_component
                v5 = true
                v6 = nil
            elseif not roblox_component or roblox_component == "" then
                v4 = nil
                v5 = false
                v6 = nil
            else
                v1 = a4.getTemplateForRobloxComponent(roblox_component)

                if not v1 then
                    v4 = nil
                    v5 = false
                    v6 = nil
                else
                    v4 = v1
                    v5 = false
                    v6 = if not FFlagSduiErrorPaths then nil else roblox_component
                end
            end
        else
            v4 = nil
            v5 = false
            v6 = nil
        end

        local v7 = resolveItemOverrides(a3, a4)
        local v8 = {}
        v1 = true

        if a1[1] == nil then
            v1 = next(a1) == nil
        end

        if not v1 then
            local v9
            v2 = nil
            v3 = nil

            for i, j in a1, v2, v3 do
                v9 = tostring(i)
                table.insert(v8, (buildBoundEntry(j, v9, v4, v5, if not FFlagSduiErrorPaths then nil else v6, inputs, sort_rank, v7, v10)))
            end

            return v8
        end

        v2 = nil
        v3 = nil

        for k, n in a1, v2, v3 do
            identifier = if typeof(n) ~= "table" then nil else n.identifier

            if identifier == "" then
                identifier = nil
            end

            table.insert(v8, (buildBoundEntry(n, identifier, v4, v5, if not FFlagSduiErrorPaths then nil else v6, inputs, sort_rank, v7, v10)))
        end

        return v8
    end,
}