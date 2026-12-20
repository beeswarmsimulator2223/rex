-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Components.RecyclingScope
-- Decompile time: 2.12 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local React = require(Parent.React)
local ViewRecyclerReact = require(Parent.ViewRecyclerReact)
local ViewTypes = require(RecycledInlineLayout.Adapter.ViewTypes)

local function usePoolDiagnostics(a1) -- Line: 23; upvalues: React (val), ViewTypes (val)
    return React.useMemo(
        function() -- Line: 25; upvalues: a1 (val), ViewTypes (upval)
            if a1 == nil then
                return nil
            end

            return function(a1_2) -- Line: 29; upvalues: a1 (upval), ViewTypes (upval)
                if a1_2.kind == "poolChanged" then
                    a1({
                        type = "pool",
                        action = a1_2.action,
                        kind = ViewTypes.getName(a1_2.itemViewType) or "row",
                    })
                end
            end
        end,
        {a1}
    )
end

return {
    RecyclingScope = function(a1) -- Line: 45; upvalues: React (val), ViewRecyclerReact (val), ViewTypes (val); types: a1: table
        local createElement = React.createElement
        local RecyclingScope = ViewRecyclerReact.RecyclingScope
        local v1 = {maxPoolSize = a1.maxPoolSize or 32}
        local __diagnostics = a1.__diagnostics
        local v2 = {__diagnostics}
        v1.diagnostics = React.useMemo(
            function() -- Line: 25; upvalues: __diagnostics (val), ViewTypes (upval)
                if __diagnostics == nil then
                    return nil
                end

                return function(a1) -- Line: 29; upvalues: __diagnostics (upval), ViewTypes (upval)
                    if a1.kind == "poolChanged" then
                        __diagnostics({
                            type = "pool",
                            action = a1.action,
                            kind = ViewTypes.getName(a1.itemViewType) or "row",
                        })
                    end
                end
            end,
            v2
        )

        return createElement(RecyclingScope, v1, a1.children)
    end,
}