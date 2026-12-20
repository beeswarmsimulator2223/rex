-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.OverflowScrollContainer.useScrimVariants
-- Decompile time: 3.07 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Icon = (require(Parent.BuilderIcons)).Icon
local getBuilderIconForKeycode = require(Foundation.Utility.getBuilderIconForKeycode)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local u38 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.25, 0),
    (NumberSequenceKeypoint.new(1, 1)),
})
local u53 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.4, 0),
    (NumberSequenceKeypoint.new(1, 1)),
})
local u68 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.75, 0),
    (NumberSequenceKeypoint.new(1, 0)),
})
local u83 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.6, 0),
    (NumberSequenceKeypoint.new(1, 0)),
})

local function variantsFactory(a1)
    -- Line: 46
    -- upvalues: u83 (val), u68 (val), u53 (val), u38 (val), getBuilderIconForKeycode (val), Icon (val)
    local Size_1000 = a1.Size.Size_1000
    local v1 = {
        [Enum.HorizontalAlignment.Right] = {[true] = u83, [false] = u68},
        [Enum.HorizontalAlignment.Left] = {[true] = u53, [false] = u38},
    }
    local v2 = {}
    local Right_2 = Enum.HorizontalAlignment.Right
    local v3 = {}
    local Gamepad = Enum.PreferredInput.Gamepad
    local ChevronSmallRight = getBuilderIconForKeycode(Enum.KeyCode.ButtonR1)
        or Icon.ChevronSmallRight
    v3[Gamepad] = ChevronSmallRight
    v3[Enum.PreferredInput.KeyboardAndMouse] = Icon.ChevronSmallRight
    v3[Enum.PreferredInput.Touch] = Icon.ChevronSmallRight
    v2[Right_2] = v3
    local Left_2 = Enum.HorizontalAlignment.Left
    v3 = {}
    local Gamepad_2 = Enum.PreferredInput.Gamepad
    local ChevronSmallLeft = getBuilderIconForKeycode(Enum.KeyCode.ButtonL1)
        or Icon.ChevronSmallLeft
    v3[Gamepad_2] = ChevronSmallLeft
    v3[Enum.PreferredInput.KeyboardAndMouse] = Icon.ChevronSmallLeft
    v3[Enum.PreferredInput.Touch] = Icon.ChevronSmallLeft
    v2[Left_2] = v3

    return {
        fade = Size_1000,
        directionIcon = v2,
        gradient = v1,
        iconAlignmentTag = {
            [Enum.HorizontalAlignment.Right] = "anchor-center-right position-center-right",
            [Enum.HorizontalAlignment.Left] = "anchor-center-left position-center-left",
        },
    }
end

return function(a1, a2, a3) -- Line: 90; upvalues: VariantsContext (val), variantsFactory (val)
    local v1 = VariantsContext.useVariants("OverflowScrollContainerScrim", variantsFactory, a1)
    return {
        fade = v1.fade,
        gradient = v1.gradient[a2][false],
        hoverGradient = v1.gradient[a2][true],
        directionIcon = v1.directionIcon[a2][a3],
        iconAlignmentTag = v1.iconAlignmentTag[a2],
    }
end