-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatLanding.CustomConversationListRow.CustomConversationListRow
-- Decompile time: 8.62 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local FFlagDebugAppChatEnableDomLocators = require(AppChat.Flags.FFlagDebugAppChatEnableDomLocators)
local FFlagAppChatExtendConversationListRowDividers = require(AppChat.Flags.FFlagAppChatExtendConversationListRowDividers)
local FFlagAppChatRemoveConversationListDivider = require(AppChat.Flags.FFlagAppChatRemoveConversationListDivider)
local FFlagAppChatAlignCustomConversationListRowChevron = require(AppChat.Flags.FFlagAppChatAlignCustomConversationListRowChevron)
local useCustomConversationListRowPresentation = require(script.Parent.useCustomConversationListRowPresentation)

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: useCustomConversationListRowPresentation (val), Foundation (val), React (val)
    -- upvalues: FFlagDebugAppChatEnableDomLocators (val), FFlagAppChatExtendConversationListRowDividers (val)
    -- upvalues: FFlagAppChatAlignCustomConversationListRowChevron (val)
    -- upvalues: FFlagAppChatRemoveConversationListDivider (val)
    -- types: a1: table
    local v1 = useCustomConversationListRowPresentation({entryHeight = a1.entryHeight, onActivated = a1.onActivated})
    local v2 = Foundation.Hooks.useTokens()
    local showBackground = v1.showBackground
    local v3 = UDim.new(0, v1.pagePaddingLeft)
    local v4 = UDim.new(0, v1.pagePaddingRight)

    return React.createElement(
        Foundation.View,
        {
            BorderSizePixel = 0,
            backgroundStyle = v2.Color.None,
            Size = UDim2.new(1, 0, 0, v1.entryHeight),
            testId = if not FFlagDebugAppChatEnableDomLocators then nil else a1.testId,
        },
        {
            customCell = React.createElement(
                Foundation.View,
                {
                    Name = "customCell",
                    Size = if not FFlagAppChatExtendConversationListRowDividers then
                        UDim2.fromScale(1, 1)
                    else
                        nil,
                    tag = {["size-full"] = true, ["bg-surface-0"] = showBackground},
                    backgroundStyle = if not showBackground then v2.Color.None else nil,
                    selection = {Selectable = true},
                    onActivated = v1.onActivated,
                    stateLayer = if not showBackground then
                        nil
                    else
                        {affordance = Foundation.Enums.StateLayerAffordance.Background},
                },
                {
                    content = React.createElement(
                        Foundation.View,
                        {
                            tag = "row align-y-center gap-small size-full",
                            Size = if not FFlagAppChatExtendConversationListRowDividers then
                                UDim2.fromScale(1, 1)
                            else
                                nil,
                            padding = {
                                left = v3,
                                right = if not FFlagAppChatExtendConversationListRowDividers then v4 else nil,
                            },
                        },
                        {
                            icon = React.createElement(
                                Foundation.View,
                                {
                                    tag = "row align-x-center align-y-center size-1000-1000",
                                    LayoutOrder = 0,
                                },
                                {
                                    iconTile = React.createElement(
                                        Foundation.View,
                                        {
                                            tag = "row align-x-center align-y-center size-900-900 radius-medium bg-surface-100",
                                        },
                                        {
                                            icon = React.createElement(
                                                Foundation.Icon,
                                                {name = a1.entryIcon, size = Foundation.Enums.IconSize.Medium, style = v2.Color.Content.Emphasis}
                                            ),
                                        }
                                    ),
                                }
                            ),
                            body = React.createElement(
                                Foundation.View,
                                {tag = "col fill size-0-full clip", Name = "body", LayoutOrder = 1},
                                {
                                    mainContent = React.createElement(
                                        Foundation.View,
                                        {
                                            tag = "row align-y-center fill gap-small size-full-0 clip",
                                            Name = "mainContent",
                                            LayoutOrder = 1,
                                            padding = if not FFlagAppChatExtendConversationListRowDividers then
                                                nil
                                            else
                                                {right = v4},
                                        },
                                        {
                                            info = React.createElement(
                                                Foundation.View,
                                                {tag = "col align-y-center fill gap-xxsmall size-0-full clip", LayoutOrder = 1},
                                                {title = React.createElement(
                                                    Foundation.Text,
                                                    {tag = "size-full-0 auto-y text-title-large text-align-x-left text-truncate-end content-default", Name = "title", LayoutOrder = 1, Text = a1.titleText or ""}
                                                ), subtitle = React.createElement(
                                                    Foundation.Text,
                                                    {tag = "size-full-0 auto-y text-body-small text-align-x-left text-truncate-end content-default", Name = "subTitle", LayoutOrder = 2, Text = a1.subTitleText or ""}
                                                )}
                                            ),
                                            chevron = React.createElement(
                                                Foundation.View,
                                                {LayoutOrder = 2, tag = {["row align-y-center size-0-full auto-x"] = FFlagAppChatAlignCustomConversationListRowChevron, ["row align-x-center align-y-center size-1200-full"] = not FFlagAppChatAlignCustomConversationListRowChevron}},
                                                {icon = React.createElement(
                                                    Foundation.Icon,
                                                    {name = Foundation.Enums.IconName.ChevronLargeRight, size = Foundation.Enums.IconSize.Medium, style = v2.Color.Content.Emphasis}
                                                )}
                                            ),
                                        }
                                    ),
                                    divider = if FFlagAppChatRemoveConversationListDivider then
                                        nil
                                    else
                                        React.createElement(
                                            Foundation.View,
                                            {
                                                tag = "size-full-0 auto-y",
                                                Name = "divider",
                                                LayoutOrder = 2,
                                            },
                                            {
                                                line = React.createElement(Foundation.Divider),
                                            }
                                        ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)