-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.useSettledRailCollapse
-- Decompile time: 1.79 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local useNavigationRailVariants = require(script.Parent.useNavigationRailVariants)
local useTokens = require(Foundation.Providers.Style.useTokens)

return function(a1)
    -- Line: 14
    -- upvalues: useTokens (val), useNavigationRailVariants (val), React (val)
    -- types: a1: boolean
    local widths = useNavigationRailVariants(useTokens(), a1).widths
    local collapsed = if not a1 then widths.expanded else widths.collapsed
    local v1 = {collapsed}
    local v2 = React.useMemo(
        function() -- Line: 19; upvalues: React (upval), collapsed (val)
            return React.createBinding(collapsed)
        end,
        v1
    )
    local v3 = {a1}

    return {
        collapseProgress = React.useMemo(
            function() -- Line: 22; upvalues: React (upval), a1 (val)
                return React.createBinding(if not a1 then 0 else 1)
            end,
            v3
        ),
        railWidth = v2,
    }
end