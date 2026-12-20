-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.TranslatedTextMessageV2.RewriteDropdown
-- Decompile time: 8.97 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Signals = require(Parent.Signals)
local useSignalBinding = (require(Parent.SignalsReact)).useSignalBinding
local GetRewriteDropdownStore = require(ExpChat.Stores.GetRewriteDropdownStore)
local GetMessagesStore = require(ExpChat.Stores.GetMessagesStore)
local Localization = require(ExpChat.Localization)
local Flags = ExpChat.Flags
local FStringInExpChatRewriteReasonKey = require(Flags.FStringInExpChatRewriteReasonKey)
local mergeBindableScalar = require(ExpChat.ChatWindow.Helpers.mergeBindableScalar)

return React.memo(function(a1)
    -- Line: 25
    -- upvalues: Foundation (val), Localization (val), FStringInExpChatRewriteReasonKey (val), GetMessagesStore (val)
    -- upvalues: GetRewriteDropdownStore (val), React (val), Signals (val), useSignalBinding (val)
    -- upvalues: mergeBindableScalar (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local v2 = Localization.useLocalization({
        defaultRewrittenReasonLabelText = "CoreScripts.TextChat.ChatWindows.RewrittenReasonLabel",
        rewrittenReasonLabelText = FStringInExpChatRewriteReasonKey,
    })
    local rewrittenReasonLabelText = if not v2.rewrittenReasonLabelText then
        v2.defaultRewrittenReasonLabelText
    else
        if v2.rewrittenReasonLabelText == "" then
            v2.defaultRewrittenReasonLabelText
        else
            v2.rewrittenReasonLabelText
    local u17 = GetMessagesStore(false)
    local u20 = GetRewriteDropdownStore(false)
    local v3 = React.useMemo(
        function() -- Line: 40; upvalues: Signals (upval), u20 (val), u17 (val)
            local u3 = Signals.createComputed(function(a1) -- Line: 41; upvalues: u20 (upval), u17 (upval)
                local v1 = u20.getComponentId(a1)

                if not v1 then
                    return nil
                end

                local v2 = u20.getOpenMessageId(a1)

                if not v2 then
                    return nil
                end

                local v3 = u17.getMessageComponentSignal(v1)

                if not v3 then
                    return nil
                end

                local v4 = v3(a1)

                if not v4 then
                    return nil
                end

                local v5 = u17.getMessage(v4)(a1)

                if not v5 then
                    return nil
                end

                if v4 == v2 then
                    return v5
                end

                return nil
            end)
            return {
                getVisible = Signals.createComputed(function(a1) -- Line: 69; upvalues: u3 (val)
                    local v1 = u3(a1)

                    if not v1 then
                        return false
                    end

                    return v1.wasRewritten
                end),
                getLayoutOrder = Signals.createComputed(function(a1) -- Line: 77; upvalues: u20 (upval), u17 (upval)
                    local v1 = u20.getComponentId(a1)

                    if not v1 then
                        return 0
                    end

                    local v2 = u17.getLayoutOrderSignal(v1)

                    if not v2 then
                        return 0
                    end

                    return v2(a1) + 1
                end),
                getOriginalText = Signals.createComputed(function(a1) -- Line: 89; upvalues: u3 (val)
                    local v1 = u3(a1)

                    if not v1 then
                        return ""
                    end

                    return v1.originalText or ""
                end),
            }
        end,
        {}
    )
    local v4 = useSignalBinding(v3.getVisible)
    local v5 = useSignalBinding(v3.getLayoutOrder)
    local v6 = useSignalBinding(v3.getOriginalText)
    local v7 = v6:map(function(a1) -- Line: 107
        local v1 = false

        if a1 ~= nil then
            v1 = a1 ~= ""
        end

        return v1
    end)

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Size = UDim2.new(1, 0, 0, 0),
            LayoutOrder = v5,
            Visible = v4,
        },
        {
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, v1.Padding.XXSmall),
                    PaddingBottom = UDim.new(0, v1.Padding.XXSmall),
                    PaddingRight = a1.arButtonPadding,
                }
            ),
            React.createElement(
                Foundation.View,
                {
                    tag = "col align-x-left gap-xxsmall padding-small radius-medium size-full-0 auto-y",
                    backgroundStyle = {
                        Color3 = v1.Color.Common.Scrim.Color3,
                        Transparency = mergeBindableScalar(0.7, a1.textTransparency),
                    },
                },
                {
                    OriginalText = React.createElement(
                        Foundation.Text,
                        {
                            tag = "text-body-small text-align-x-left text-wrap size-full-0 auto-y",
                            LayoutOrder = 1,
                            RichText = true,
                            Text = v6,
                            Visible = v7,
                            textStyle = {
                                Color3 = v1.Color.Content.Muted.Color3,
                                Transparency = mergeBindableScalar(v1.Color.Content.Muted.Transparency, a1.textTransparency),
                            },
                            stroke = {
                                Color = Color3.fromRGB(0, 0, 0),
                                Transparency = mergeBindableScalar(0.5, a1.textTransparency),
                                Thickness = v1.Stroke.Thin,
                            },
                        }
                    ),
                    Divider = React.createElement(
                        Foundation.Divider,
                        {
                            LayoutOrder = 2,
                            orientation = Foundation.Enums.Orientation.Horizontal,
                            Visible = React.joinBindings({a1.textTransparency, v7}):map(function(a1) -- Line: 150
                                local v1 = false

                                if a1[1] < 1 then
                                    v1 = a1[2]
                                end

                                return v1
                            end),
                            DividerVariant = Foundation.Enums.DividerVariant.Default,
                        }
                    ),
                    ReasoningText = React.createElement(
                        Foundation.Text,
                        {
                            tag = "text-body-small text-align-x-left text-wrap size-full-0 auto-y",
                            LayoutOrder = 3,
                            RichText = true,
                            Text = rewrittenReasonLabelText,
                            textStyle = {
                                Color3 = v1.Color.Content.Default.Color3,
                                Transparency = mergeBindableScalar(v1.Color.Content.Default.Transparency, a1.textTransparency),
                            },
                            stroke = {
                                Color = Color3.fromRGB(0, 0, 0),
                                Transparency = mergeBindableScalar(0.5, a1.textTransparency),
                                Thickness = v1.Stroke.Thin,
                            },
                        }
                    ),
                }
            ),
        }
    )
end)