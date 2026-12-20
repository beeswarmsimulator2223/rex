-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Prompts.GoToCustomizeToEditPrompt
-- Decompile time: 2.88 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AXPartialPageModal = require(Parent.AvatarExperienceCommon).Components.AXPartialPageModal
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 20
    -- upvalues: useLocalization (val), React (val), RoactNavigation (val), View (val), Text (val)
    -- upvalues: AXPartialPageModal (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local u3 = useLocalization({
        confirmButtonText = "Feature.Catalog.Action.Checkout.GoToCustomize",
        cancelButtonText = "Feature.Avatar.Action.Stay",
        titleText = "Feature.Catalog.Title.Checkout.GoToCustomizeTitle",
        bodyText = "Feature.Catalog.Label.Checkout.GoToCustomizeBody",
    })
    local useCallback = React.useCallback
    local v1 = {a1.navigation}
    local u9 = useCallback(
        function() -- Line: 28; upvalues: a1 (val), RoactNavigation (upval)
            a1.navigation.dispatch(RoactNavigation.Actions.back(nil))
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {a1.onConfirm, u9}
    local v3 = useCallback_2(
        function() -- Line: 32; upvalues: u9 (val), a1 (val)
            u9()
            a1.onConfirm()
        end,
        v2
    )
    local v4 = {u9}
    v1 = React.useCallback(
        function() -- Line: 37; upvalues: u9 (val)
            u9()
        end,
        v4
    )

    return React.createElement(
        AXPartialPageModal,
        {
            onBackgroundPress = v1,
            buttonStackProps = {
                rowLayout = false,
                buttons = {
                    {
                        props = {
                            onActivated = v3,
                            text = u3.confirmButtonText,
                            variant = ButtonVariant.Emphasis,
                            size = InputSize.Medium,
                        },
                    },
                    {
                        props = {
                            onActivated = v1,
                            text = u3.cancelButtonText,
                            variant = ButtonVariant.Standard,
                            size = InputSize.Medium,
                        },
                    },
                },
            },
        },
        ((function() -- Line: 41; upvalues: React (upval), View (upval), Text (upval), u3 (val)
            return {
                ViewFrame = React.createElement(
                    View,
                    {tag = "auto-y size-full-0 padding-bottom-xxlarge col align-x-left align-y-top"},
                    {
                        PromptBodyTitle = React.createElement(
                            Text,
                            {
                                tag = "auto-xy padding-bottom-small text-align-x-left text-heading-small text-wrap",
                                LayoutOrder = 2,
                                Text = u3.titleText,
                            }
                        ),
                        PromptBodyText = React.createElement(
                            Text,
                            {
                                tag = "auto-xy text-align-x-left text-truncate-end text-body-large text-wrap",
                                LayoutOrder = 3,
                                Text = u3.bodyText,
                            }
                        ),
                    }
                ),
            }
        end)())
    )
end