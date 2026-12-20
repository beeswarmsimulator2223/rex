-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Prompts.WearAvatarReplaceAllItemsPrompt
-- Decompile time: 3.31 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local withMappedNavigationParams = (require(Parent.AvatarExperienceNavigation)).withMappedNavigationParams
local AXPartialPageModal = require(Parent.AvatarExperienceCommon).Components.AXPartialPageModal
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Checkbox = Foundation.Checkbox
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local useMultiItemShoppingFtux = require(AvatarExperienceCatalog.Hooks.useMultiItemShoppingFtux)

return (withMappedNavigationParams(function(a1)
    -- Line: 23
    -- upvalues: useLocalization (val), useMultiItemShoppingFtux (val), React (val), RoactNavigation (val), View (val)
    -- upvalues: Text (val), Checkbox (val), InputSize (val), AXPartialPageModal (val), ButtonVariant (val)
    -- types: a1: table
    local u3 = useLocalization({
        confirmButtonText = "Feature.Catalog.Action.Checkout.Wear",
        cancelButtonText = "Feature.Avatar.Action.Cancel",
        titleText = "Feature.Catalog.Title.Checkout.WearAvatarReplaceAllItemsTitle",
        bodyText = "Feature.Catalog.Label.Checkout.WearAvatarReplaceAllItemsBody",
        checkboxText = "Feature.Catalog.Label.Checkout.DontWarnAgainText",
    })
    local u5 = useMultiItemShoppingFtux()
    local u9, u10 = React.useState(false)
    local useCallback = React.useCallback
    local v1 = {a1.navigation}
    local u16 = useCallback(
        function() -- Line: 36; upvalues: a1 (val), RoactNavigation (upval), u5 (val)
            a1.navigation.dispatch(RoactNavigation.Actions.back(nil))
            u5.incrementWearAvatarReplaceAllItemsPromptCount()
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {a1.onConfirm, u16, u9}
    local v3 = useCallback_2(
        function() -- Line: 42; upvalues: u16 (val), a1 (val), u9 (val)
            u16()
            a1.onConfirm(u9)
        end,
        v2
    )
    local v4 = {u16}
    v1 = React.useCallback(
        function() -- Line: 47; upvalues: u16 (val)
            u16()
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
        ((function()
            -- Line: 51
            -- upvalues: React (upval), View (upval), Text (upval), u3 (val), Checkbox (upval), u9 (val), u10 (val)
            -- upvalues: InputSize (upval)
            return {
                ViewFrame = React.createElement(
                    View,
                    {tag = "auto-y size-full-0 padding-bottom-xxlarge col align-x-left align-y-top"},
                    {
                        PromptBodyTitle = React.createElement(
                            Text,
                            {
                                tag = "auto-xy padding-bottom-small text-align-x-left text-heading-small text-wrap",
                                LayoutOrder = 1,
                                Text = u3.titleText,
                            }
                        ),
                        PromptBodyText = React.createElement(
                            Text,
                            {
                                tag = "auto-xy padding-bottom-xxlarge text-align-x-left text-truncate-end text-body-large text-wrap",
                                LayoutOrder = 2,
                                Text = u3.bodyText,
                            }
                        ),
                        DontWarnCheckbox = React.createElement(
                            Checkbox,
                            {
                                LayoutOrder = 3,
                                isChecked = u9,
                                onActivated = function() -- Line: 68; upvalues: u10 (upval), u9 (upval)
                                    u10(not u9)
                                end,
                                size = InputSize.Medium,
                                label = u3.checkboxText,
                            }
                        ),
                    }
                ),
            }
        end)())
    )
end))