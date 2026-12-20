-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.DictationFTUX
-- Decompile time: 2.11 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Popover = Foundation.Popover
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local Localization = require(ExpChat.Localization)
local useIsChatBackgroundVisible = require(ExpChat.Stores.GetTransparencyStore.useIsChatBackgroundVisible)

return React.memo(function(a1)
    -- Line: 26
    -- upvalues: useIsChatBackgroundVisible (val), Foundation (val), Localization (val), React (val), Popover (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    local v1 = useIsChatBackgroundVisible()
    local v2 = Foundation.Hooks.useTokens()
    local v3 = Localization.useLocalization({longPressHint = "CoreScripts.TextChat.ChatWindow.HandFreeTranscriptionFTUX"})

    return React.createElement(
        Popover.Root,
        {isOpen = v1},
        {
            Anchor = React.createElement(
                Popover.Anchor,
                {anchorRef = a1.anchorRef}
            ),
            Content = React.createElement(
                Popover.Content,
                {
                    hasArrow = true,
                    selectionGroup = false,
                    side = {position = PopoverSide.Top, offset = v2.Size.Size_200},
                    align = PopoverAlign.Center,
                },
                React.createElement(
                    Foundation.View,
                    {
                        tag = "col gap-xsmall auto-xy padding-x-small padding-y-xsmall radius-small",
                        backgroundStyle = v2.Inverse.Surface.Surface_0,
                        sizeConstraint = {MaxSize = Vector2.new(320, (1 / 0))},
                        onActivated = a1.onDismiss,
                    },
                    {
                        Title = React.createElement(
                            Foundation.Text,
                            {
                                tag = "auto-xy text-body-medium text-wrap content-inverse-default",
                                Text = if not v3.longPressHint then
                                    "Hold to go hands free"
                                else
                                    if v3.longPressHint == "" then
                                        "Hold to go hands free"
                                    else
                                        v3.longPressHint,
                            }
                        ),
                    }
                )
            ),
        }
    )
end)