-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.useScrimGradientVariants
-- Decompile time: 1.94 ms

local Foundation = script:FindFirstAncestor("Foundation")
local MediaScrimType = require(Foundation.Enums.MediaScrimType)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 16; upvalues: MediaScrimType (val)
    local v1 = {}
    v1[MediaScrimType.RightToLeft] = {
        rotation = 0,
        transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.3),
            NumberSequenceKeypoint.new(0.787, 0),
            (NumberSequenceKeypoint.new(1, 0)),
        }),
    }
    v1[MediaScrimType.LeftToRightHeavy] = {
        rotation = 0,
        transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.79, 0.3),
            (NumberSequenceKeypoint.new(1, 0.3)),
        }),
    }
    v1[MediaScrimType.LeftToRightLight] = {
        rotation = 0,
        transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0),
            NumberSequenceKeypoint.new(0.5, 0.4),
            (NumberSequenceKeypoint.new(1, 0.9)),
        }),
    }
    v1[MediaScrimType.BottomToTop] = {
        rotation = 90,
        transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.4),
            NumberSequenceKeypoint.new(0.25, 0.4),
            (NumberSequenceKeypoint.new(1, 0)),
        }),
    }

    return {scrims = v1}
end

return function(a1, a2) -- Line: 57; upvalues: VariantsContext (val), variantsFactory (val)
    return VariantsContext.useVariants("CardMediaScrim", variantsFactory, a1).scrims[a2]
end