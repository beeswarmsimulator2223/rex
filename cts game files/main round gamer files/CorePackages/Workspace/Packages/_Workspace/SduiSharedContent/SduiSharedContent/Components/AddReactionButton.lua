-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.AddReactionButton
-- Decompile time: 2.35 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Reactions = require(Parent.Reactions)
local IconButton = Foundation.IconButton
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local PopoverAlign = Foundation.Enums.PopoverAlign

return function(a1)
    -- Line: 20
    -- upvalues: React (val), IconButton (val), IconName (val), ButtonVariant (val), Reactions (val), PopoverAlign (val)
    -- types: a1: table
    local v1, u5 = React.useState(false)
    local v2 = React.useRef(nil)
    local u14 = React.useCallback(
        function() -- Line: 24; upvalues: u5 (val)
            u5(false)
        end,
        {}
    )

    return React.createElement(
        React.Fragment,
        nil,
        {
            Button = React.createElement(
                IconButton,
                {
                    isCircular = true,
                    testId = "reaction-add",
                    icon = IconName.SquareFaceEmoji,
                    variant = ButtonVariant.Utility,
                    onActivated = React.useCallback(
                        function() -- Line: 28; upvalues: u5 (val)
                            u5(function(a1) -- Line: 29; types: a1: boolean
                                return not a1
                            end)
                        end,
                        {}
                    ),
                    LayoutOrder = a1.layoutOrder,
                    ref = v2,
                }
            ),
            Picker = React.createElement(
                Reactions.ReactionPickerPopover,
                {
                    isOpen = v1,
                    anchorRef = v2,
                    align = PopoverAlign.Start,
                    reactions = a1.reactions,
                    selectedReactions = a1.selectedReactions,
                    onReactionSelected = function(a1_2) -- Line: 34; upvalues: u14 (val), a1 (val)
                        u14()
                        a1.onReactionSelected(a1_2)
                    end,
                    onDismiss = u14,
                }
            ),
        }
    )
end