-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppNavigation.RobloxAppNavigation.withNavigationFocusIgnoringNavigation
-- Decompile time: 0.80 ms

local Parent = script:FindFirstAncestor("RobloxAppNavigation").Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local tutils = require(Parent.tutils)
local u18 = {navigation = true}

local function arePropsEqualIgnoringNavigation(a1, a2) -- Line: 11; upvalues: tutils (val), u18 (val)
    return tutils.shallowEqual(a1, a2, u18)
end

return function(a1)
    -- Line: 16
    -- upvalues: React (val), RoactNavigation (val), Cryo (val), arePropsEqualIgnoringNavigation (val)
    return React.memo(
        RoactNavigation.withNavigationFocus(
            React.memo(
                function(a1_2) -- Line: 17; upvalues: React (upval), a1 (val), Cryo (upval)
                    return React.createElement(
                        a1,
                        Cryo.Dictionary.join(
                            a1_2,
                            {navigation = Cryo.None}
                        )
                    )
                end,
                arePropsEqualIgnoringNavigation
            )
        )
    )
end