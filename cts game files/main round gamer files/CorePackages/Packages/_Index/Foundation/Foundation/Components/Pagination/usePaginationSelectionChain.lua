-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.usePaginationSelectionChain
-- Decompile time: 2.46 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local useRefCache = (require(Parent.ReactUtils)).useRefCache

require(Foundation.Components.Types)

return function(a1, a2, a3) -- Line: 22; upvalues: useRefCache (val), React (val); types: a1: table, a3: function?
    local u4 = useRefCache()
    local u5 = a1[1]
    local v1 = {u5, a3, u4}
    local u13 = React.useCallback(
        function(a1) -- Line: 30; upvalues: u4 (val), u5 (val), a3 (val); types: a1: string
            local u2 = u4[a1]

            if u5 == a1 and a3 ~= nil then
                return function(a1) -- Line: 36; upvalues: u2 (val), a3 (upval); types: a1: userdata?
                    u2.current = a1
                    a3(a1)
                end
            end

            return u2
        end,
        v1
    )
    local v2 = {a1, u4, a2}
    local u21 = React.useCallback(
        function(a1_2) -- Line: 42; upvalues: a1 (val), u4 (val), a2 (val); types: a1_2: string
            local v1 = table.find(a1, a1_2)

            if v1 == nil then
                return {Selectable = false, ref = u4[a1_2]}
            end

            return {
                Selectable = true,
                ref = u4[a1_2],
                NextSelectionLeft = if not (v1 > 1) then nil else u4[a1[v1 - 1]],
                NextSelectionRight = if not (v1 < #a1) then nil else u4[a1[v1 + 1]],
                NextSelectionUp = a2 and a2.NextSelectionUp,
                NextSelectionDown = a2 and a2.NextSelectionDown,
            }
        end,
        v2
    )

    return React.useMemo(
        function() -- Line: 61; upvalues: u5 (val), u21 (val), u13 (val)
            return {firstSlotId = u5, getSlotBindings = u21, getSlotRef = u13}
        end,
        {u5, u21, u13}
    )
end