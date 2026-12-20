-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.TermsPrivacyFooter
-- Decompile time: 1.55 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FlyoutContentSettings = require(script.Parent.Parent.Config.FlyoutContentSettings)
local useFlyoutItemNavigation = require(script.Parent.Parent.Hooks.useFlyoutItemNavigation)

return function(a1)
    -- Line: 17
    -- upvalues: FlyoutContentSettings (val), useFlyoutItemNavigation (val), useLocalization (val), React (val)
    -- upvalues: View (val), Text (val)
    -- types: a1: table
    local v1 = FlyoutContentSettings.ItemInfo[FlyoutContentSettings.ItemType.Terms]
    local v2 = FlyoutContentSettings.ItemInfo[FlyoutContentSettings.ItemType.Privacy]
    local v3 = useFlyoutItemNavigation(v1, a1.closeDrawer)
    local v4 = useFlyoutItemNavigation(v2, a1.closeDrawer)
    local v5 = useLocalization({termsText = v1.textKey, privacyText = v2.textKey})

    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center gap-xxlarge size-full-500 padding-x-xlarge",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Terms = React.createElement(
                View,
                {
                    tag = "auto-xy",
                    testId = "--core-ui-flyout-terms",
                    LayoutOrder = 1,
                    onActivated = v3,
                },
                {
                    Label = React.createElement(
                        Text,
                        {tag = "auto-xy text-label-medium content-default", Text = v5.termsText}
                    ),
                }
            ),
            Privacy = React.createElement(
                View,
                {
                    tag = "auto-xy",
                    testId = "--core-ui-flyout-privacy",
                    LayoutOrder = 2,
                    onActivated = v4,
                },
                {
                    Label = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-label-medium content-default",
                            Text = v5.privacyText,
                        }
                    ),
                }
            ),
        }
    )
end