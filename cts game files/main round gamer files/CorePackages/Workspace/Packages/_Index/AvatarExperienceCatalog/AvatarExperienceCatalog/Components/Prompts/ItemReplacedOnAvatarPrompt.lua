-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Prompts.ItemReplacedOnAvatarPrompt
-- Decompile time: 6.90 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local BuilderIcons = require(Parent.BuilderIcons)
local RoactNavigation = require(Parent.RoactNavigation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local withMappedNavigationParams = (require(Parent.AvatarExperienceNavigation)).withMappedNavigationParams
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AXPartialPageModal = AvatarExperienceCommon.Components.AXPartialPageModal
local CatalogItemCard = AvatarExperienceCommon.Components.CatalogItemCard.CatalogItemCard
local ItemCardThumbnail = require(Parent.AvatarExperienceUIKit).ItemCardComponents.ItemCardThumbnail
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local IconSize = Foundation.Enums.IconSize

local function v1(a1, a2) -- Line: 34
    return (("rbxthumb://type=%*&id=%*&w=150&h=150"):format(a2, a1))
end

return (withMappedNavigationParams(function(a1)
    -- Line: 38
    -- upvalues: useLocalization (val), React (val), RoactNavigation (val), View (val), CatalogItemCard (val)
    -- upvalues: ItemCardThumbnail (val), Foundation (val), BuilderIcons (val), IconSize (val), Text (val)
    -- upvalues: AXPartialPageModal (val), ButtonVariant (val), InputSize (val)
    -- types: a1: table
    local u3 = useLocalization({
        confirmButtonText = "CommonUI.Controls.Action.OK",
        titleText = "Feature.Catalog.Title.Checkout.ItemReplacedOnAvatarTitle",
        bodyText = "Feature.Catalog.Label.Checkout.ItemReplacedOnAvatarBody",
    })
    local useCallback = React.useCallback
    local v1 = {a1.navigation}
    local u9 = useCallback(
        function() -- Line: 45; upvalues: a1 (val), RoactNavigation (upval)
            a1.navigation.dispatch(RoactNavigation.Actions.back(nil))
        end,
        v1
    )
    local useCallback_2 = React.useCallback
    local v2 = {a1.onConfirm, u9}
    local v3 = useCallback_2(
        function() -- Line: 49; upvalues: u9 (val), a1 (val)
            u9()
            a1.onConfirm()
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
        ((function()
            -- Line: 54
            -- upvalues: React (upval), View (upval), CatalogItemCard (upval), ItemCardThumbnail (upval), a1 (val)
            -- upvalues: Foundation (upval), BuilderIcons (upval), IconSize (upval), Text (upval), u3 (val)
            return {
                ViewFrame = React.createElement(
                    View,
                    {tag = "auto-y size-full-0 padding-bottom-xxlarge col align-x-left align-y-top"},
                    {
                        GraphicContainer = React.createElement(
                            View,
                            {
                                tag = "row size-full-0 auto-y align-x-center padding-bottom-xxlarge",
                                LayoutOrder = 1,
                            },
                            {
                                BeforeItem = React.createElement(
                                    CatalogItemCard,
                                    {
                                        LayoutOrder = 1,
                                        Selectable = false,
                                        AutomaticSize = Enum.AutomaticSize.XY,
                                        presentationSlot = React.createElement(
                                            View,
                                            {Size = UDim2.fromOffset(80, 80)},
                                            React.createElement(
                                                ItemCardThumbnail,
                                                {url = ("rbxthumb://type=%*&id=%*&w=150&h=150"):format(a1.beforeItem.thumbType, a1.beforeItem.itemId)}
                                            )
                                        ),
                                    }
                                ),
                                ReplaceIcon = React.createElement(
                                    View,
                                    {
                                        LayoutOrder = 2,
                                        tag = "row auto-x auto-y align-x-center align-y-center",
                                        Size = UDim2.fromOffset(60, 80),
                                    },
                                    React.createElement(
                                        Foundation.Icon,
                                        {
                                            name = BuilderIcons.Icon.TwoArrowsSpinClockwise,
                                            size = IconSize.Large,
                                            variant = BuilderIcons.IconVariant.Regular,
                                        }
                                    )
                                ),
                                AfterItem = React.createElement(
                                    CatalogItemCard,
                                    {
                                        LayoutOrder = 3,
                                        Selectable = false,
                                        AutomaticSize = Enum.AutomaticSize.XY,
                                        presentationSlot = React.createElement(
                                            View,
                                            {Size = UDim2.fromOffset(80, 80)},
                                            React.createElement(
                                                ItemCardThumbnail,
                                                {url = ("rbxthumb://type=%*&id=%*&w=150&h=150"):format(a1.afterItem.thumbType, a1.afterItem.itemId)}
                                            )
                                        ),
                                    }
                                ),
                            }
                        ),
                        PromptBodyTitle = React.createElement(
                            Text,
                            {
                                tag = "auto-xy padding-bottom-small padding-top-large text-align-x-left text-heading-small text-wrap",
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
end))