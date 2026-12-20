-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutLeftHeader
-- Decompile time: 4.08 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigationRodux = require(Parent.NavigationRodux)
local useAppPolicy = (require(Parent.UniversalAppPolicy)).useAppPolicy
local AppNavBar = require(Parent.AppNavBar)
local useNavBarPlacement = AppNavBar.useNavBarPlacement
local Placement = AppNavBar.Placement
local FlyoutHamburgerButton = require(script.Parent.FlyoutHamburgerButton)
local Constants = require(script.Parent.Parent.Constants)
local u46 = game:DefineFastFlag("EnableHomeBetaBadge", false)
local FFlagAppIaHomeSubTab = (require(Parent.SharedFlags)).FFlagAppIaHomeSubTab

return function(a1)
    -- Line: 32
    -- upvalues: useTokens (val), Constants (val), useNavBarPlacement (val), Placement (val), useAppPolicy (val)
    -- upvalues: AppPage (val), FFlagAppIaHomeSubTab (val), NavigationRodux (val), React (val), Foundation (val)
    -- upvalues: u46 (val), FlyoutHamburgerButton (val)
    -- types: a1: table
    local v1 = useTokens()
    local Size_500 = v1.Size.Size_500
    local v2 = Vector2.new(Size_500 * Constants.ROBLOX_LOGO_ASPECT_RATIO, Size_500)
    local v3 = useNavBarPlacement() == Placement.Bottom
    local v4 = useAppPolicy(function(a1) -- Line: 40
        return a1.getCoreContentBadgeText()
    end)
    local v5 = v4 and v4 ~= ""
    local alwaysShowLogo = a1.alwaysShowLogo

    if not alwaysShowLogo then
        alwaysShowLogo = true

        if a1.routeName ~= AppPage.Home then
            alwaysShowLogo = FFlagAppIaHomeSubTab
                and a1.routeName == NavigationRodux.Constants.HomeContainerName
        end
    end

    return React.createElement(
        Foundation.View,
        {tag = "auto-xy row align-x-left align-y-center"},
        {
            FlyoutHamburgerButton = if not (a1.isFlyoutEntrypointEnabled and v3) then
                nil
            else
                React.createElement(
                    FlyoutHamburgerButton,
                    {
                        LayoutOrder = 1,
                        titleText = a1.titleText,
                        isAlternateEntryPointEnabled = a1.isAlternateEntryPointEnabled,
                    }
                ),
            TitleOrRobloxLogoFrame = if not alwaysShowLogo then
                if not a1.titleText then
                    nil
                else
                    React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-heading-large content-emphasis",
                            LayoutOrder = 2,
                            Text = a1.titleText,
                        }
                    )
            else
                if not a1.useHeaderLogo then
                    React.createElement(
                        Foundation.Image,
                        {
                            LayoutOrder = 2,
                            tag = "size-full-full",
                            Image = "icons/logo/letterform",
                            imageStyle = v1.Color.Content.Emphasis,
                            Size = UDim2.fromOffset(v2.X, v2.Y),
                        }
                    )
                else
                    React.createElement(require(script.Parent.HeaderLogo)),
            Badges = React.createElement(
                Foundation.View,
                {tag = "row align-y-center gap-xsmall auto-xy padding-left-xsmall", LayoutOrder = 3},
                {
                    CoreContentBadge = if not alwaysShowLogo or not v5 then
                        nil
                    else
                        React.createElement(
                            Foundation.View,
                            {
                                tag = "auto-xy padding-x-xsmall padding-y-xxsmall radius-small bg-system-contrast",
                                LayoutOrder = 3,
                            },
                            {
                                Text = React.createElement(
                                    Foundation.Text,
                                    {
                                        tag = "auto-xy text-title-small",
                                        Text = v4,
                                        textStyle = v1.Color.Surface.Surface_0,
                                    }
                                ),
                            }
                        ),
                    BetaBadge = if not u46 or not a1.isRobloxLogoEnabled or not alwaysShowLogo then
                        nil
                    else
                        React.createElement(
                            Foundation.View,
                            {
                                LayoutOrder = 4,
                                tag = "auto-xy padding-xxsmall stroke-standard stroke-emphasis radius-small",
                            },
                            {
                                Text = React.createElement(
                                    Foundation.Text,
                                    {Text = "Beta", tag = "auto-xy text-body-small content-emphasis"}
                                ),
                            }
                        ),
                }
            ),
        }
    )
end