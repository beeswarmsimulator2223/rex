-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.UserSearchBar.UserSearchBarButton
-- Decompile time: 2.79 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local useIsWideMode = require(SocialCommon.Hooks.useIsWideMode)
local UserSearchBar = require(SocialCommon.Components.UserSearchBar.UserSearchBar)

return function(a1)
    -- Line: 26
    -- upvalues: useIsWideMode (val), useLocalization (val), React (val), ImageSetButton (val), UserSearchBar (val)
    local v1 = useIsWideMode()
    local v2 = useLocalization({
        searchPlaceholderText = "Feature.AddFriends.Label.InputPlaceholder.SearchForPeopleAltCapitalization",
    })
    local createElement = React.createElement
    local v3 = {BackgroundTransparency = 1}
    local v4 = if not v1 then UDim2.new(1, 0, 0, 48) else UDim2.fromOffset(400, 48)
    v3.Size = v4
    v3.Position = UDim2.new(0, 0, 0, 0)
    v3[React.Event.Activated] = a1.onActivated

    return createElement(
        ImageSetButton,
        v3,
        {
            SearchBar = React.createElement(
                UserSearchBar,
                {isDisabled = true, searchPlaceholderText = v2.searchPlaceholderText}
            ),
        }
    )
end