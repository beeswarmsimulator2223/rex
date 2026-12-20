-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.UI.TranslatedTextMessageV2.RewriteToggle
-- Decompile time: 3.59 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Localization = require(ExpChat.Localization)
local FStringInExpChatRewriteLabelKey = require(ExpChat.Flags.FStringInExpChatRewriteLabelKey)
local mergeBindableScalar = require(ExpChat.ChatWindow.Helpers.mergeBindableScalar)

return React.memo(function(a1)
    -- Line: 21
    -- upvalues: Foundation (val), Localization (val), FStringInExpChatRewriteLabelKey (val), React (val)
    -- upvalues: mergeBindableScalar (val)
    -- types: a1: table
    local v1 = Foundation.Hooks.useTokens()
    local v2 = Localization.useLocalization({
        defaultRewrittenLabelText = "CoreScripts.TextChat.ChatWindow.RewrittenLabel",
        rewrittenLabelText = FStringInExpChatRewriteLabelKey,
    })
    local rewrittenLabelText = if not v2.rewrittenLabelText then
        v2.defaultRewrittenLabelText
    else
        if v2.rewrittenLabelText == "" then
            v2.defaultRewrittenLabelText
        else
            v2.rewrittenLabelText
    local v3 = a1.textTransparency:map(function(a1) -- Line: 32
        return a1 < 1
    end)

    return React.createElement(
        Foundation.View,
        {
            tag = "row align-y-center gap-xsmall size-full-0 auto-y",
            LayoutOrder = a1.LayoutOrder,
            Visible = a1.Visible,
        },
        {
            Label = React.createElement(
                Foundation.Text,
                {
                    tag = "size-0-0 auto-xy text-caption-small text-align-x-left",
                    LayoutOrder = 1,
                    RichText = true,
                    Text = "(" .. rewrittenLabelText .. ")",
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
            IconButtonUp = React.createElement(
                Foundation.IconButton,
                {
                    isCircular = true,
                    LayoutOrder = 2,
                    size = Foundation.Enums.InputSize.XSmall,
                    icon = Foundation.Enums.IconName.ChevronLargeUp,
                    variant = Foundation.Enums.ButtonVariant.Utility,
                    Visible = React.joinBindings({v3, a1.isRewriteMenuOpen}):map(function(a1) -- Line: 36
                        return a1[1] and a1[2]
                    end),
                    onActivated = a1.onActivated,
                }
            ),
            IconButtonDown = React.createElement(
                Foundation.IconButton,
                {
                    isCircular = true,
                    LayoutOrder = 3,
                    size = Foundation.Enums.InputSize.XSmall,
                    icon = Foundation.Enums.IconName.ChevronLargeDown,
                    variant = Foundation.Enums.ButtonVariant.Utility,
                    Visible = React.joinBindings({v3, a1.isRewriteMenuOpen}):map(function(a1) -- Line: 41
                        return a1[1] and not a1[2]
                    end),
                    onActivated = a1.onActivated,
                }
            ),
        }
    )
end)