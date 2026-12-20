-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Prompts.CartUnavailableItemsPrompt
-- Decompile time: 2.11 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local withMappedNavigationParams = (require(Parent.AvatarExperienceNavigation)).withMappedNavigationParams
local AXPartialPageModal = require(Parent.AvatarExperienceCommon).Components.AXPartialPageModal
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize

return (withMappedNavigationParams(function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), React (val), RoactNavigation (val), View (val), Text (val)
    -- upvalues: AXPartialPageModal (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local u3 = useLocalization({
        confirmButtonText = "Feature.Catalog.Action.Checkout.UnavailableItems",
        titleText = "Feature.Catalog.Title.Checkout.UnavailableItems",
        bodyText = "Feature.Catalog.Message.Checkout.UnavailableItems",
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

            if a1.onConfirm then
                a1.onConfirm()
            end
        end,
        v2
    )

    return React.createElement(
        AXPartialPageModal,
        {
            onBackgroundPress = v3,
            buttonStackProps = {
                rowLayout = false,
                buttons = {
                    {
                        props = {
                            onActivated = v3,
                            text = u3.confirmButtonText,
                            variant = ButtonVariant.Standard,
                            size = InputSize.Medium,
                        },
                    },
                },
            },
        },
        ((function() -- Line: 39; upvalues: React (upval), View (upval), Text (upval), u3 (val)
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
                    }
                ),
            }
        end)())
    )
end))