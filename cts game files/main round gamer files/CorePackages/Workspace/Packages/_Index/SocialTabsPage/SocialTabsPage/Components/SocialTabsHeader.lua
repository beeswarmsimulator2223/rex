-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Components.SocialTabsHeader
-- Decompile time: 2.87 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useNavigation = require(Parent.Navigation).useNavigation
local useSocialTabsContext = require(SocialTabsPage.Contexts.useSocialTabsContext)
local FFlagSocialTabsPageSplitPaneLayout = (require(Parent.SharedFlags)).FFlagSocialTabsPageSplitPaneLayout
local View = Foundation.View
local Text = Foundation.Text
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local ButtonVariant = Foundation.Enums.ButtonVariant

return function(a1)
    -- Line: 24
    -- upvalues: useSocialTabsContext (val), useNavigation (val), React (val), View (val)
    -- upvalues: FFlagSocialTabsPageSplitPaneLayout (val), IconButton (val), IconName (val), IconSize (val)
    -- upvalues: ButtonVariant (val), Text (val)
    -- types: a1: table
    local v1 = useSocialTabsContext()
    local u4 = useNavigation()
    local v2 = {u4}
    local v3 = React.useCallback(
        function() -- Line: 28; upvalues: u4 (val)
            u4.goBack()
        end,
        v2
    )
    local createElement = React.createElement
    local v4 = {
        tag = "row align-y-center gap-small size-full-0 auto-y padding-x-xlarge bg-surface-0",
        LayoutOrder = a1.layoutOrder,
    }
    local v5 = {}
    local v6 = if not FFlagSocialTabsPageSplitPaneLayout or not a1.hideBackButton then
        React.createElement(
            IconButton,
            {
                LayoutOrder = 1,
                icon = IconName.ChevronLargeLeft,
                size = IconSize.Medium,
                variant = ButtonVariant.Utility,
                onActivated = v3,
            }
        )
    else
        React.createElement(
            View,
            {LayoutOrder = 1, Size = UDim2.fromOffset(36, 36)}
        )
    v5.BackButton = v6
    v5.Title = React.createElement(
        Text,
        {
            tag = "fill auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
            LayoutOrder = 2,
            Text = v1.title or "",
        }
    )

    return createElement(View, v4, v5)
end