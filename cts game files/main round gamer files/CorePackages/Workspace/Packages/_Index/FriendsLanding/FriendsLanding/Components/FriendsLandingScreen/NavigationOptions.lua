-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingScreen.NavigationOptions
-- Decompile time: 0.86 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Roact = (require(FriendsLanding.dependencies)).Roact
local LocalizedKeys = require(FriendsLanding.Enums.LocalizedKeys)
local HeaderBarRightView = require(FriendsLanding.Components.HeaderBarRightView)

return function(a1) -- Line: 9; upvalues: LocalizedKeys (val), Roact (val), HeaderBarRightView (val)
    return {
        useSecondaryHeader = true,
        shouldExitNavigation = false,
        tabBarVisible = false,
        transparent = true,
        absorbInputSelectable = false,
        headerText = {shouldLocalize = true, raw = LocalizedKeys.FriendsHeader.rawValue()},
        renderRight = function() -- Line: 18; upvalues: Roact (upval), HeaderBarRightView (upval), a1 (val)
            return Roact.createElement(HeaderBarRightView, a1)
        end,
    }
end