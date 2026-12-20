-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.Components.FriendsLandingHeaderBar.FriendsLandingHeaderBarPresentational
-- Decompile time: 1.47 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local HeaderBar = dependencies.UIBlox.App.Bar.HeaderBar
local useDesignTokens = require(Parent.Style).useDesignTokens
local GetFFlagFixConnectTabSearchBarHeight = dependencies.GetFFlagFixConnectTabSearchBarHeight
local React = require(Parent.React)
local useThemeBackground = (require(Parent.ThemeBackground)).useThemeBackground

return function(a1)
    -- Line: 14
    -- upvalues: useDesignTokens (val), useThemeBackground (val), React (val), HeaderBar (val)
    -- upvalues: GetFFlagFixConnectTabSearchBarHeight (val)
    local Size_2400 = useDesignTokens().Size.Size_2400
    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = -1,
            ZIndex = 2,
            Size = UDim2.new(1, 0, 0, Size_2400),
        },
        {
            headerBar = React.createElement(
                HeaderBar,
                {
                    title = a1.title,
                    barHeight = Size_2400,
                    renderLeft = a1.renderLeft,
                    renderCenter = a1.renderCenter,
                    renderRight = a1.renderRight,
                    isSecondary = a1.isSecondary,
                    shouldHideSecondaryLeftItem = a1.shouldHideSecondaryLeftItem,
                    paddingTop = if not GetFFlagFixConnectTabSearchBarHeight() then nil else UDim.new(0, 0),
                    paddingBottom = if not GetFFlagFixConnectTabSearchBarHeight() then nil else UDim.new(0, 0),
                    backgroundTransparency = if not (useThemeBackground() ~= nil) then nil else 1,
                }
            ),
        }
    )
end