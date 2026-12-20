-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationModal.ConversationModal
-- Decompile time: 7.34 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local useEffect = React.useEffect
local useMemo = React.useMemo
local useStyle = UIBlox.Core.Style.useStyle
local ButtonStack = UIBlox.App.Button.ButtonStack
local Enum_2 = UIBlox.App.Button.Enum
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local u45 = {bodyText = "Placeholder body"}

function u45.onHeightChanged(a1) -- Line: 44
end

return function(a1)
    -- Line: 52
    -- upvalues: Cryo (val), u45 (val), useStyle (val), useTokens (val), useIsInExperience (val)
    -- upvalues: useChatPagePadding (val), useEffect (val), useMemo (val), Enum_2 (val), React (val)
    -- upvalues: normalizeFontFace (val), ButtonStack (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u45, a1)
    local v1 = useStyle()
    local v2 = u6.style or v1
    local v3 = useTokens()
    local v4 = useIsInExperience()
    local Size_1000 = v2.Tokens.Size.Size_1000
    local Size_500 = v2.Tokens.Size.Size_500
    local v5 = useChatPagePadding()

    useEffect(
        function() -- Line: 63; upvalues: u6 (val)
            return function() -- Line: 64; upvalues: u6 (upval)
                u6.onHeightChanged(0)
            end
        end,
        {}
    )

    local v6 = {
        u6.acceptText,
        u6.denyText,
        u6.loading,
        u6.onDenied,
        u6.onAccepted,
    }
    local v7 = useMemo(
        function() -- Line: 69; upvalues: u6 (val), Enum_2 (upval)
            local v1 = {}

            if u6.denyText then
                table.insert(
                    v1,
                    {
                        buttonType = Enum_2.ButtonType.Secondary,
                        props = {
                            onActivated = u6.onDenied,
                            text = u6.denyText,
                            isDisabled = u6.loading,
                        },
                    }
                )
            end

            if u6.acceptText then
                table.insert(
                    v1,
                    {
                        buttonType = Enum_2.ButtonType.PrimarySystem,
                        props = {
                            onActivated = u6.onAccepted,
                            text = u6.acceptText,
                            isDisabled = u6.loading,
                        },
                    }
                )
            end

            return v1
        end,
        v6
    )
    local createElement = React.createElement
    local v8 = {Name = "ConversationModal"}
    local Transparency = if not v4 then
        v2.Theme.SystemPrimaryContent.Transparency
    else
        v3.Color.OverMedia.OverMedia_100.Transparency
    v8.BackgroundTransparency = Transparency
    local Color3 = if not v4 then
        v2.Theme.SystemPrimaryContent.Color
    else
        v3.Color.OverMedia.OverMedia_100.Color3
    v8.BackgroundColor3 = Color3
    v8.BorderSizePixel = 0
    v8.LayoutOrder = u6.layoutOrder
    v8.Size = UDim2.new(1, 0, 0, 0)
    v8.AutomaticSize = Enum.AutomaticSize.Y

    v8[React.Change.AbsoluteSize] = function(a1) -- Line: 106; upvalues: u6 (val)
        u6.onHeightChanged(a1.AbsoluteSize.Y)
    end

    return createElement(
        "Frame",
        v8,
        {
            ContentPadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, if u6.paddingTop == nil then Size_500 else u6.paddingTop),
                    PaddingBottom = UDim.new(0, if u6.paddingBottom == nil then Size_500 else u6.paddingBottom),
                    PaddingLeft = UDim.new(0, v5.left),
                    PaddingRight = UDim.new(0, v5.right),
                }
            ),
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    Padding = UDim.new(0, if u6.verticalSpacing == nil then Size_500 else u6.verticalSpacing),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                }
            ),
            Body = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    TextWrapped = true,
                    TextSize = v2.Tokens.FontSize.FontSize_300,
                    FontFace = normalizeFontFace(v3.Typography.BodyLarge.Font),
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = u6.bodyText,
                    TextColor3 = v2.Theme.TextDefault.Color,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                }
            ),
            Buttons = if not (#v7 > 0) then
                nil
            else
                React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        Size = UDim2.new(1, 0, 0, Size_1000),
                    },
                    {
                        ButtonStack = React.createElement(
                            ButtonStack,
                            {
                                forcedFillDirection = Enum.FillDirection.Horizontal,
                                buttons = v7,
                            }
                        ),
                    }
                ),
        }
    )
end