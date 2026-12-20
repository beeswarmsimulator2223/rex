-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.ArrayDataSource
-- Decompile time: 0.89 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
require(ViewRecycler.Core.Types)

local KeyUtils = require(script.Parent.KeyUtils)

local function u14() -- Line: 18
end

return function(a1, a2) -- Line: 20; upvalues: KeyUtils (val), u14 (val); types: a1: table, a2: function?
    local u4 = table.clone(a1)
    local u9 = KeyUtils.keysFor(u4, a2)

    return {
        getItemCount = function() -- Line: 24; upvalues: u4 (val)
            return #u4
        end,
        getItem = function(a1) -- Line: 27; upvalues: u4 (val)
            return u4[a1]
        end,
        getItemKey = function(a1) -- Line: 30; upvalues: u9 (val)
            return u9[a1]
        end,
        getItems = function(a1, a2) -- Line: 33; upvalues: u4 (val)
            return table.move(
                u4,
                a1,
                a2,
                1,
                {}
            )
        end,
        subscribe = function(a1) -- Line: 36; upvalues: u14 (upval)
            return u14
        end,
    }
end