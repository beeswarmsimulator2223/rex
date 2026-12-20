-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Definitions.pools
-- Decompile time: 2.34 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
require(RecycledInlineLayout.Types)

local u8 = {}

return {
    register = function(a1) -- Line: 20; upvalues: u8 (val)
        local v1, v2
        local pool = a1.pool
        local v3 = u8[pool]

        if v3 == nil then
            u8[pool] = {atomic = false, view = a1.view, specs = {}, names = {}}
        end

        assert(v3.view == a1.view, (("%*: Leaves in one pool must share a view"):format(a1.name)))

        local v4 = nil
        local v5 = nil
        local v6 = a1

        for i, j in a1.props, v4, v5 do
            v2 = v3.specs[i]
            v1 = true

            if v2 ~= nil then
                v1 = v2.delivery == j.delivery
            end

            assert(v1, (("%*.%*: Leaves in one pool must deliver a prop the same way"):format(v6.name, i)))

            v3.specs[i] = v2 or j
        end

        table.insert(v3.names, v6.name)
        table.sort(v3.names)

        local atomic = v3.atomic or v6.split == nil
        v3.atomic = atomic
    end,
    get = function(a1) -- Line: 41; upvalues: u8 (val)
        return u8[a1]
    end,
}