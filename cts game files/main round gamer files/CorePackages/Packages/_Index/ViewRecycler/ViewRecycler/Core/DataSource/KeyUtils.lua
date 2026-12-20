-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.KeyUtils
-- Decompile time: 1.31 ms

local ItemKeyRegistry = require(script.Parent.ItemKeyRegistry)

local function validateUnique(a1, a2) -- Line: 5; types: a1: table, a2: string
    local v1 = {}
    local v2 = ("%*: keys must be strings"):format(a2)
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        assert(type(j) == "string", v2)

        if v1[j] ~= nil then
            assert(false, (("%*: duplicate key \"%*\""):format(v5, j)))
        end

        v1[j] = true
    end

    return v1
end

return {
    validateUnique = validateUnique,
    keysFor = function(a1, a2)
        -- Line: 18
        -- upvalues: ItemKeyRegistry (val), validateUnique (val)
        -- types: a1: table, a2: function?
        local v1
        local v2 = table.create(#a1)
        local v3 = nil
        local v4 = nil
        local v5 = a2

        for i, j in a1, v3, v4 do
            v1 = if v5 == nil then ItemKeyRegistry.generatedKey() else v5(j, i)
            v2[i] = v1
        end

        return v2, (validateUnique(v2, "DataSource"))
    end,
}