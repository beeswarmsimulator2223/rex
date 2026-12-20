-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatAttachmentOverflowMenu
-- Decompile time: 1.69 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(BuildExperience.Chat.chatTypes)

local useChatAttachmentMenuViewModel = require(script.Parent.useChatAttachmentMenuViewModel)
local Chip = Foundation.Chip
local Menu = Foundation.Menu
local ChipSize = Foundation.Enums.ChipSize
local ChipVariant = Foundation.Enums.ChipVariant
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local useScaledValue = Foundation.Hooks.useScaledValue
local u40 = game:DefineFastInt("BuildChatAttachmentOverflowMenuWidth", 197)

return function(a1)
    -- Line: 29
    -- upvalues: useChatAttachmentMenuViewModel (val), React (val), useScaledValue (val), u40 (val), Chip (val)
    -- upvalues: ChipSize (val), ChipVariant (val), Menu (val), PopoverAlign (val), PopoverSide (val), InputSize (val)
    -- types: a1: table
    local v1 = useChatAttachmentMenuViewModel({isDisabled = false, items = a1.items, testId = a1.testId})
    local v2 = React.useRef(nil)

    return React.createElement(
        React.Fragment,
        nil,
        {
            Chip = React.createElement(
                Chip,
                {
                    ref = v2,
                    LayoutOrder = a1.LayoutOrder,
                    onActivated = v1.onToggle,
                    size = ChipSize.Medium,
                    text = a1.text,
                    variant = ChipVariant.Standard,
                    testId = a1.testId,
                }
            ),
            Menu = React.createElement(
                Menu,
                {
                    ref = v1.focusRootRef,
                    align = PopoverAlign.End,
                    anchorRef = v2,
                    isOpen = v1.isOpen,
                    items = v1.items,
                    onPressedOutside = v1.onClose,
                    side = PopoverSide.Bottom,
                    size = InputSize.Medium,
                    width = UDim.new(0, (useScaledValue(u40))),
                    testId = ("%*.Menu"):format(a1.testId),
                }
            ),
        }
    )
end