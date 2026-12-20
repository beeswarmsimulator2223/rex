-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.LegalTextWithLinks
-- Decompile time: 1.98 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local InlineRichText = require(Parent.InlineRichText)
local createLegalLinkRenderer = require(AuthCommon.Utils.createLegalLinkRenderer)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local Renderer = InlineRichText.Renderer
local prepareRichTextCopy = InlineRichText.prepareRichTextCopy

return function(a1)
    -- Line: 23
    -- upvalues: useTokens (val), React (val), createLegalLinkRenderer (val), prepareRichTextCopy (val), View (val)
    -- upvalues: Renderer (val)
    -- types: a1: table
    local v1 = useTokens()
    local onLinkActivated = a1.onLinkActivated

    return React.createElement(
        View,
        {tag = "size-full-0 auto-y", LayoutOrder = a1.LayoutOrder, testId = a1.testId},
        {
            Text = React.createElement(
                Renderer,
                {
                    text = React.useMemo(
                        function() -- Line: 35; upvalues: prepareRichTextCopy (upval), a1 (val)
                            return prepareRichTextCopy(a1.text)
                        end,
                        {a1.text}
                    ),
                    renderers = React.useMemo(
                        function() -- Line: 26; upvalues: createLegalLinkRenderer (upval), onLinkActivated (val)
                            return {
                                LINK = createLegalLinkRenderer(function(a1)
                                    -- Line: 28
                                    -- upvalues: onLinkActivated (upval)
                                    -- types: a1: string
                                    if onLinkActivated then
                                        onLinkActivated(a1)
                                    end
                                end),
                            }
                        end,
                        {onLinkActivated}
                    ),
                    textStyle = v1.Color.Content.Muted,
                    fontStyle = v1.Typography.CaptionSmall,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    wrapperProps = {tag = "size-full-0 auto-y"},
                }
            ),
        }
    )
end