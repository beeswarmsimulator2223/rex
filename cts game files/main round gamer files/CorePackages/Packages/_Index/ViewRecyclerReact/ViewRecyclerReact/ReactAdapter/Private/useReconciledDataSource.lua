-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.useReconciledDataSource
-- Decompile time: 2.10 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local DataSource = (require(ViewRecyclerReact.Parent.ViewRecycler)).DataSource
local React = require(ViewRecyclerReact.Parent.React)

return function(a1, a2)
    -- Line: 10
    -- upvalues: React (val), DataSource (val), FFlagViewRecyclerReact084 (val)
    -- types: a1: table?
    local u5 = React.useState(function()
        -- Line: 11
        -- upvalues: DataSource (upval), FFlagViewRecyclerReact084 (upval), a1 (val), a2 (val)
        return DataSource.sequence(
            if not FFlagViewRecyclerReact084 then a1 else a1 or {},
            a2
        )
    end)
    local u9 = React.useRef(nil)

    if u9.current == nil then
        u9.current = table.clone(
            if not FFlagViewRecyclerReact084 then a1 else a1 or {}
        )
    end

    local v1 = {u5, a1, a2}
    React.useLayoutEffect(
        function()
            -- Line: 19
            -- upvalues: FFlagViewRecyclerReact084 (upval), a1 (val), a2 (val), DataSource (upval), u5 (val), u9 (val)
            if not FFlagViewRecyclerReact084 then
                DataSource.reconcileSnapshot(u5, u9.current, a1, a2)

                u9.current = table.clone(a1)

                return
            end

            if a1 ~= nil and a2 ~= nil then
                DataSource.reconcileSnapshot(u5, u9.current, a1, a2)

                u9.current = table.clone(a1)
            end
        end,
        v1
    )

    return u5
end