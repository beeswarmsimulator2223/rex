-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntrySorter
-- Decompile time: 7.02 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.Signals)

local buildDataBindingSourcesForTemplate = require(SduiCoreSystem.ClientBinding.buildDataBindingSourcesForTemplate)
require(SduiCoreSystem.SduiBuilderTypes)

local SduiClientBindingTypes = require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
local SduiClientBindingBuilder = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder)

require(SduiCoreSystem.ClientBinding.PropBuilder.SduiListEntryNormalizer)

local PropResultCategory = SduiClientBindingTypes.PropResultCategory
local u30 = {}

local function resolvePropToValue(a1, a2, a3, a4, a5, a6)
    -- Line: 39
    -- upvalues: SduiClientBindingBuilder (val), PropResultCategory (val)
    if a1 ~= nil and a1.kind ~= nil then
        local v1, v2 = SduiClientBindingBuilder.buildProp(a1, a2, a3, a4, a5)

        if v2 == PropResultCategory.PropSignal and v1 ~= nil then
            local v3 = v1(a6)
            return v3 and v3.data
        end

        return v1
    end

    return nil
end

local function resolveOrderedIdentifiers(a1, a2, a3, a4, a5, a6)
    -- Line: 67
    -- upvalues: SduiClientBindingBuilder (val), PropResultCategory (val)
    if a1 ~= nil and a1.kind ~= nil then
        local v1, v2 = SduiClientBindingBuilder.buildProp(a1, a3, a4, a5, a6)

        if v2 == PropResultCategory.PropSignal and v1 ~= nil then
            local v3 = v1(a2)
            local v4 = v3

            if v4 then
                return v3.data
            end

            return v4
        end

        return v1
    end

    return nil
end

local function resolveItemSortRank(a1, a2, a3, a4, a5, a6)
    -- Line: 99
    -- upvalues: u30 (val), buildDataBindingSourcesForTemplate (val), resolvePropToValue (val)
    if a1 ~= nil and a1.kind ~= nil then
        local kind = a3 and a3.kind
        local value = kind and kind.value
        local shared = value and value.shared and value.shared.data
        local u24 = if typeof(a2) ~= "table" then u30 else a2
        local u35 = buildDataBindingSourcesForTemplate(u24, shared or u30)
        local success, err = pcall(
            resolvePropToValue,
            a1,
            function() -- Line: 131; upvalues: u35 (val)
                return u35
            end,
            function() -- Line: 134; upvalues: u24 (val)
                return u24
            end,
            a4,
            a5,
            a6
        )

        if not success then
            return nil
        end

        return (tonumber(err))
    end

    return nil
end

local function compareEntryRank(a1, a2) -- Line: 152
    if a1.rank == a2.rank then
        return a1.originalIndex < a2.originalIndex
    end

    if a1.rank == nil then
        return false
    end

    if a2.rank == nil then
        return true
    end

    return a1.rank < a2.rank
end

return {
    applyOrder = function(a1, a2, a3, a4, a5, a6, a7)
        -- Line: 182
        -- upvalues: SduiClientBindingBuilder (val), PropResultCategory (val), resolveItemSortRank (val)
        -- upvalues: compareEntryRank (val)
        -- types: a1: table
        local data, v1, v2, v3

        if a2 == nil then
            data = nil
        elseif a2.kind ~= nil then
            v2, v3 = SduiClientBindingBuilder.buildProp(a2, a4, a5, a6, a7)

            if v3 ~= PropResultCategory.PropSignal or v2 == nil then
                data = v2
            else
                v1 = v2(a3)
                data = v1 and v1.data
            end
        else
            data = nil
        end

        if data then
            v2 = {}

            for i, j in a1 do
                if j.identifier then
                    v2[j.identifier] = j
                end
            end

            v3 = {}

            for k, n in data do
                if v2[n] then
                    table.insert(v3, v2[n])
                end
            end

            a1 = v3
        end

        v2 = false

        for m, i5 in a1 do
            if i5.sortRankProp ~= nil then
                v2 = true
                break
            end
        end

        if not v2 then
            return a1
        end

        v3 = {}

        for i6, i7 in a1 do
            if i7.template then
                v3[i6] = (resolveItemSortRank(i7.sortRankProp, i7.item, i7.template, a6, a7, a3))
            end
        end

        v1 = {}

        for i8, i9 in a1 do
            table.insert(
                v1,
                {entry = i9, rank = v3[i8], originalIndex = i8}
            )
        end

        table.sort(v1, compareEntryRank)

        local v4 = {}

        for i10, i11 in v1 do
            table.insert(v4, i11.entry)
        end

        return v4
    end,
}