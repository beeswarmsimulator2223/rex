-- Script path: game:GetService("ReplicatedStorage").rarity_colors
-- Decompile time: 2.12 ms

return {
    Common = {
        text = Color3.new(0.784314, 0.784314, 0.784314),
        bg = Color3.new(0.784314, 0.784314, 0.784314),
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(0.784314, 0.784314, 0.784314)),
            (ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))),
        }),
    },
    Uncommon = {
        text = Color3.new(0.141176, 0.654902, 0.458824),
        bg = Color3.new(0.141176, 0.654902, 0.458824),
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(0.4, 0.654902, 0.556863)),
            (ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))),
        }),
    },
    Rare = {
        text = Color3.new(0.12549, 0.513725, 0.772549),
        bg = Color3.new(0.12549, 0.513725, 0.772549),
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(0.12549, 0.513725, 0.772549)),
            (ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))),
        }),
    },
    Epic = {
        text = Color3.new(0.478431, 0.411765, 0.819608),
        bg = Color3.new(0.478431, 0.411765, 0.819608),
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(0.447059, 0.643137, 0.772549)),
            (ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))),
        }),
    },
    Legendary = {
        text = Color3.new(1, 0.835294, 0),
        bg = Color3.new(1, 0.835294, 0),
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 0.917647, 0.498039)),
            (ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))),
        }),
    },
    Mythical = {
        text = Color3.new(0.917647, 0.180392, 0.180392),
        bg = Color3.new(0.917647, 0.180392, 0.180392),
        gradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(0.917647, 0.54902, 0.54902)),
            (ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1))),
        }),
    },
}