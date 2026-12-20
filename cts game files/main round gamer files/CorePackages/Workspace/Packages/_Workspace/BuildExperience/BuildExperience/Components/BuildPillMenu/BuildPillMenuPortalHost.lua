-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.BuildPillMenuPortalHost
-- Decompile time: 1.64 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local GetBuildPillMenuPortalStore = require(BuildExperience.Stores.GetBuildPillMenuPortalStore)
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 18
    -- upvalues: GetBuildPillMenuPortalStore (val), React (val), View (val)
    -- types: a1: table
    local u2 = GetBuildPillMenuPortalStore()
    local v1 = {u2}
    local v2 = React.useCallback(
        function(a1) -- Line: 21; upvalues: u2 (val); types: a1: userdata?
            u2.setPortalTarget(a1)
        end,
        v1
    )
    local v3 = {u2}

    React.useEffect(
        function() -- Line: 25; upvalues: u2 (val)
            return function() -- Line: 26; upvalues: u2 (upval)
                u2.setPortalTarget(nil)
            end
        end,
        v3
    )

    return React.createElement(
        View,
        {
            tag = "auto-xy",
            AnchorPoint = a1.anchorPoint,
            LayoutOrder = a1.layoutOrder,
            Position = a1.position,
            ref = v2,
            testId = a1.testId or "build-pill-menu-portal-host",
        }
    )
end)