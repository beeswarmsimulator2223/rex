-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Chip.useAccessoryVariants
-- Decompile time: 3.13 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ChipSize = require(Foundation.Enums.ChipSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 17; upvalues: ChipSize (val)
    local v1 = {}
    local v2 = {}
    v2[ChipSize.Small] = (UDim2.fromOffset(a1.Size.Size_300, a1.Size.Size_300))
    v2[ChipSize.Medium] = (UDim2.fromOffset(a1.Size.Size_400, a1.Size.Size_400))
    v2[ChipSize.Large] = (UDim2.fromOffset(a1.Size.Size_500, a1.Size.Size_500))
    v1.Default = v2
    v2 = {}
    v2[ChipSize.Small] = (UDim2.fromOffset(a1.Size.Size_400, a1.Size.Size_400))
    v2[ChipSize.Medium] = (UDim2.fromOffset(a1.Size.Size_500, a1.Size.Size_500))
    v2[ChipSize.Large] = (UDim2.fromOffset(a1.Size.Size_600, a1.Size.Size_600))
    v1.Circular = v2
    v2 = {}
    local v3 = {}
    v3[ChipSize.Small] = (UDim.new(0, a1.Size.Size_150))
    v3[ChipSize.Medium] = (UDim.new(0, a1.Size.Size_200))
    v3[ChipSize.Large] = (UDim.new(0, a1.Size.Size_250))
    v2.Circular = v3
    v3 = {}
    v3[ChipSize.Small] = (UDim.new(0, a1.Padding.Small))
    v3[ChipSize.Medium] = (UDim.new(0, a1.Padding.Medium))
    v3[ChipSize.Large] = (UDim.new(0, a1.Padding.Medium))
    v2.Default = v3
    v3 = {}
    local v4 = {}
    v4[ChipSize.Small] = (UDim.new(0, a1.Size.Size_150))
    v4[ChipSize.Medium] = (UDim.new(0, a1.Size.Size_200))
    v4[ChipSize.Large] = (UDim.new(0, a1.Size.Size_250))
    v3.Default = v4
    v4 = {}
    v4[ChipSize.Small] = (UDim.new(0, a1.Padding.XSmall))
    v4[ChipSize.Medium] = (UDim.new(0, a1.Size.Size_150))
    v4[ChipSize.Large] = (UDim.new(0, a1.Padding.Small))
    v3.Circular = v4
    v4 = {}
    local v5 = {}
    v5[ChipSize.Small] = (UDim.new(0, a1.Padding.XSmall))
    v5[ChipSize.Medium] = (UDim.new(0, a1.Size.Size_150))
    v5[ChipSize.Large] = (UDim.new(0, a1.Padding.Small))
    v4.Leading = v5
    v5 = {}
    v5[ChipSize.Small] = (UDim.new(0, a1.Size.Size_150))
    v5[ChipSize.Medium] = (UDim.new(0, a1.Padding.Small))
    v5[ChipSize.Large] = (UDim.new(0, a1.Size.Size_250))
    v4.Trailing = v5
    v5 = {}
    v5[ChipSize.Small] = (UDim.new(0, a1.Size.Size_0))
    v5[ChipSize.Medium] = (UDim.new(0, a1.Size.Size_100))
    v5[ChipSize.Large] = (UDim.new(0, a1.Size.Size_100))

    return {
        textSpacing = v4,
        accessorySpacing = v2,
        accessorySize = v1,
        iconOnlySpacing = v3,
        reactionGap = v5,
    }
end

return function(a1, a2, a3, a4, a5)
    -- Line: 85
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    -- types: a3: boolean, a4: boolean, a5: boolean?
    local v1
    local v2 = VariantsContext.useVariants("ChipAccessory", variantsFactory, a1)
    local v3 = if not a3 then "Trailing" else "Leading"

    return composeStyleVariant({
        accessory = {
            Size = v2.accessorySize[if not a4 then "Default" else "Circular"][a2],
            padding = if a5 then
                {
                    left = v2.iconOnlySpacing[v1][a2],
                    right = v2.iconOnlySpacing[v1][a2],
                }
            else
                if not a3 then
                    {
                        left = v2.textSpacing[v3][a2],
                        right = v2.accessorySpacing[v1][a2],
                    }
                else
                    {
                        left = v2.accessorySpacing[v1][a2],
                        right = v2.textSpacing[v3][a2],
                    },
        },
        reactions = {gap = v2.reactionGap[a2]},
    })
end