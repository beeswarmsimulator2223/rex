-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.useNavigationRailCollapse
-- Decompile time: 1.78 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local NavigationRailItemContext = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local getLabelTransparency = require(script.Parent.getLabelTransparency)
local useSettledRailCollapse = require(script.Parent.useSettledRailCollapse)

return function()
    -- Line: 21
    -- upvalues: React (val), NavigationRailItemContext (val), useSettledRailCollapse (val), getLabelTransparency (val)
    local v1 = React.useContext(NavigationRailItemContext)
    local v2 = useSettledRailCollapse(false)
    local collapseProgress = v1.collapseProgress

    if not collapseProgress then
        collapseProgress = v2.collapseProgress
    end

    local v3 = {collapseProgress}
    local v4 = React.useMemo(
        function() -- Line: 25; upvalues: collapseProgress (val), getLabelTransparency (upval)
            return collapseProgress:map(getLabelTransparency)
        end,
        v3
    )

    return {
        isAnimating = v1.isResizing == true,
        isCollapsed = v1.isTargetCollapsed == true,
        labelTransparency = v4,
        progress = collapseProgress,
    }
end