-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Definitions.defineLeaf
-- Decompile time: 2.77 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local PropSpec = require(RecycledInlineLayout.Definitions.PropSpec)

require(RecycledInlineLayout.Types)

local Elements = require(RecycledInlineLayout.Definitions.Elements)
local pools = require(RecycledInlineLayout.Definitions.pools)

return function(a1) -- Line: 35; upvalues: PropSpec (val), pools (val), Elements (val); types: a1: table
    local v1
    local v2 = ("%*: measure is required"):format(a1.name)

    assert(type(a1.measure) == "function", v2)

    local v3 = PropSpec.normalize(a1.name, a1.props)
    v2 = nil
    local v4 = nil
    local v5 = a1

    for i, j in v3, v2, v4 do
        v1 = true

        if j.layout == "split" then
            v1 = v5.split ~= nil
        end

        assert(v1, (("%*.%*: a split prop needs split"):format(v5.name, i)))
    end

    local u49 = table.freeze({
        type = "LeafDefinition",
        name = v5.name,
        view = v5.view,
        props = v3,
        measure = v5.measure,
        split = v5.split,
        canForceSplit = v5.canForceSplit == true,
        trimStart = v5.trimStart,
        trimEnd = v5.trimEnd,
        merge = v5.merge,
        pool = v5.pool,
    })

    if v5.pool ~= nil then
        pools.register(u49)
    end

    return function(a1) -- Line: 59; upvalues: Elements (upval), u49 (val)
        return Elements.createLeafElement(u49, a1)
    end, u49
end