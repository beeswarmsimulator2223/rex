-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageInteraction.Options
-- Decompile time: 12.58 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local BuilderIcons = require(Parent.BuilderIcons)
local Cryo = require(Parent.Cryo)
local OptionsEnum = require(script.Parent.OptionsEnum)
local FFlagAppChatEnableMessageContextMenu = require(AppChat.Flags.FFlagAppChatEnableMessageContextMenu)
local FFlagAppChatEnableReactions = require(Parent.SharedFlags).FFlagAppChatEnableReactions
local SignalsMigrationConfig = require(AppChat.Flags.SignalsMigrationConfig)
local u35 = {LayoutOrder = 1, isIncoming = false}

function u35.handleEvent(a1, a2, a3) -- Line: 25
end

function u35.emitImpressionTelemetryEvent() -- Line: 26
end

function Options(a1)
    -- Line: 38
    -- upvalues: Cryo (val), u35 (val), Foundation (val), React (val), OptionsEnum (val)
    -- upvalues: FFlagAppChatEnableReactions (val), BuilderIcons (val), FFlagAppChatEnableMessageContextMenu (val)
    -- upvalues: SignalsMigrationConfig (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u35, a1)
    local v1 = Foundation.Hooks.useTokens()

    React.useEffect(
        function() -- Line: 42; upvalues: u6 (val)
            u6.emitImpressionTelemetryEvent()
        end,
        {}
    )

    local useCallback = React.useCallback
    local v2 = {u6.handleEvent}
    local v3 = useCallback(
        function() -- Line: 46; upvalues: u6 (val), React (upval), OptionsEnum (upval)
            u6.handleEvent(React.Event.Activated, nil, OptionsEnum.Reply)
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v4 = {u6.handleEvent}
    local v5 = useCallback_2(
        function() -- Line: 50; upvalues: u6 (val), React (upval), OptionsEnum (upval)
            u6.handleEvent(React.Event.Activated, nil, OptionsEnum.MessageContextMenu)
        end,
        v4
    )

    if not FFlagAppChatEnableReactions then
        v2 = nil
    else
        local useCallback_3 = React.useCallback
        local v6 = {u6.handleEvent}
        v2 = useCallback_3(
            function() -- Line: 55; upvalues: u6 (val), React (upval), OptionsEnum (upval)
                u6.handleEvent(React.Event.Activated, nil, OptionsEnum.Reaction)
            end,
            v6
        )
    end

    v4 = {
        Reply = React.createElement(
            Foundation.IconButton,
            {
                isCircular = true,
                onActivated = v3,
                icon = BuilderIcons.Icon.ArrowThickToRight,
                variant = Foundation.Enums.ButtonVariant.Standard,
                size = Foundation.Enums.InputSize.Medium,
                LayoutOrder = if not u6.isIncoming then -1 else 1,
            }
        ),
    }
    v4.Reaction = if not u6.showReactionButton or not v2 then
        nil
    else
        React.createElement(
            Foundation.IconButton,
            {
                isCircular = true,
                onActivated = v2,
                icon = BuilderIcons.Icon.CircleFaceEmoji,
                variant = Foundation.Enums.ButtonVariant.Standard,
                size = Foundation.Enums.InputSize.Medium,
                LayoutOrder = if not u6.isIncoming then -2 else 2,
            }
        )
    v4.MessageContextMenu = if not FFlagAppChatEnableMessageContextMenu then
        nil
    else
        React.createElement(
            Foundation.IconButton,
            {
                isCircular = true,
                onActivated = v5,
                icon = BuilderIcons.Icon.ThreeDotsHorizontal,
                variant = Foundation.Enums.ButtonVariant.Standard,
                size = Foundation.Enums.InputSize.Medium,
                LayoutOrder = if not u6.isIncoming then -2 else 2,
            }
        )

    if SignalsMigrationConfig.shouldUseViewRecyclerMessageList then
        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.new(),
                LayoutOrder = u6.LayoutOrder,
            },
            {
                Buttons = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromScale(0, 0.5),
                        Size = UDim2.new(),
                    },
                    Cryo.Dictionary.join(
                        v4,
                        {
                            Layout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    Padding = UDim.new(0, v1.Gap.XXSmall),
                                }
                            ),
                        }
                    )
                ),
            }
        )
    end

    return React.createElement(
        Foundation.View,
        {tag = "row auto-xy gap-xxsmall", LayoutOrder = u6.LayoutOrder},
        v4
    )
end

return React.memo(Options)