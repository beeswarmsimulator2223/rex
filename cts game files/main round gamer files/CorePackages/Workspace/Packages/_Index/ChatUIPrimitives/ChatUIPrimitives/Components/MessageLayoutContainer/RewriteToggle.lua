-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.MessageLayoutContainer.RewriteToggle
-- Decompile time: 2.76 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(ChatUIPrimitives.Types)

return React.memo(function(a1) -- Line: 18; upvalues: Foundation (val), React (val); types: a1: table
    return React.createElement(
        Foundation.View,
        {
            tag = "col gap-xsmall auto-y",
            Size = UDim2.new(1, 0, 0, 0),
            backgroundStyle = {Transparency = 1, Color3 = Color3.new(0, 0, 0)},
            LayoutOrder = a1.LayoutOrder,
        },
        {
            toggleRow = React.createElement(
                Foundation.View,
                {
                    tag = "row align-y-center gap-xsmall auto-xy",
                    LayoutOrder = 1,
                    backgroundStyle = {Transparency = 1, Color3 = Color3.new(0, 0, 0)},
                    Visible = a1.messageBinding:map(function(a1) -- Line: 27
                        local v1 = false

                        if a1 ~= nil then
                            v1 = a1.wasRewritten == true
                        end

                        return v1
                    end),
                },
                {
                    label = React.createElement(
                        Foundation.Text,
                        {
                            tag = "auto-xy text-caption-small text-align-x-left content-muted",
                            Text = "(rephrased)",
                            LayoutOrder = 1,
                        }
                    ),
                    caret = React.createElement(
                        Foundation.IconButton,
                        {
                            isCircular = true,
                            LayoutOrder = 2,
                            icon = if not a1.showOriginal then
                                Foundation.Enums.IconName.ChevronLargeDown
                            else
                                Foundation.Enums.IconName.ChevronLargeUp,
                            variant = Foundation.Enums.ButtonVariant.Utility,
                            size = Foundation.Enums.InputSize.XSmall,
                            onActivated = a1.onToggle,
                        }
                    ),
                }
            ),
            dropdown = React.createElement(
                Foundation.View,
                {
                    tag = "col gap-xxsmall size-full-0 auto-y padding-small radius-medium",
                    LayoutOrder = 2,
                    backgroundStyle = {
                        Transparency = 0.7,
                        Color3 = (Foundation.Hooks.useTokens()).Color.Common.Scrim.Color3,
                    },
                    Visible = a1.messageBinding:map(function(a1_2) -- Line: 38; upvalues: a1 (val)
                        local showOriginal = false

                        if a1_2 ~= nil then
                            showOriginal = false

                            if a1_2.wasRewritten == true then
                                showOriginal = a1.showOriginal
                            end
                        end

                        return showOriginal
                    end),
                },
                {
                    original = React.createElement(
                        Foundation.Text,
                        {
                            tag = "text-caption-medium text-wrap text-align-x-left content-muted",
                            RichText = true,
                            LayoutOrder = 1,
                            Text = a1.messageBinding:map(function(a1) -- Line: 31
                                if a1 and a1.originalText then
                                    return (("<s>%*</s>"):format(a1.originalText))
                                end

                                return ""
                            end),
                            Size = UDim2.new(1, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                    explanation = React.createElement(
                        Foundation.Text,
                        {
                            tag = "text-caption-medium text-wrap text-align-x-left content-muted",
                            Text = "Roblox rephrases messages that break safety rules.",
                            LayoutOrder = 2,
                            Size = UDim2.new(1, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                        }
                    ),
                }
            ),
        }
    )
end)