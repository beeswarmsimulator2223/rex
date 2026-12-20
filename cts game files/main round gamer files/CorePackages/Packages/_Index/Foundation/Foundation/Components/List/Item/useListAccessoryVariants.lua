-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.List.Item.useListAccessoryVariants
-- Decompile time: 2.16 ms

local Foundation = script:FindFirstAncestor("Foundation")
local AccessoryType = require(Foundation.Enums.AccessoryType)
local InputSize = require(Foundation.Enums.InputSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 17; upvalues: AccessoryType (val), InputSize (val)
    local v1 = {}
    local Icon = AccessoryType.Icon
    local v2 = {}
    v2[InputSize.XSmall] = a1.Size.Size_400
    v2[InputSize.Small] = a1.Size.Size_500
    v2[InputSize.Medium] = a1.Size.Size_600
    v2[InputSize.Large] = a1.Size.Size_600
    v1[Icon] = v2
    local Media = AccessoryType.Media
    v2 = {}
    v2[InputSize.XSmall] = a1.Size.Size_600
    v2[InputSize.Small] = a1.Size.Size_800
    v2[InputSize.Medium] = a1.Size.Size_1000
    v2[InputSize.Large] = a1.Size.Size_1400
    v1[Media] = v2
    local Avatar = AccessoryType.Avatar
    v2 = {}
    v2[InputSize.XSmall] = a1.Size.Size_600
    v2[InputSize.Small] = a1.Size.Size_800
    v2[InputSize.Medium] = a1.Size.Size_1000
    v2[InputSize.Large] = a1.Size.Size_1400
    v1[Avatar] = v2
    local v3 = {}
    v3[InputSize.XSmall] = a1.Size.Size_600
    v3[InputSize.Small] = a1.Size.Size_800
    v3[InputSize.Medium] = a1.Size.Size_1000
    v3[InputSize.Large] = a1.Size.Size_1400
    v2 = {}
    v2[InputSize.XSmall] = a1.Radius.Small
    v2[InputSize.Small] = a1.Radius.Medium
    v2[InputSize.Medium] = a1.Radius.Medium
    v2[InputSize.Large] = a1.Radius.Medium

    return {accessorySize = v1, containerSize = v3, cornerRadius = v2}
end

return function(a1, a2, a3)
    -- Line: 60
    -- upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("ListAccessory", variantsFactory, a1)
    return composeStyleVariant({
        accessory = {
            Size = UDim2.fromOffset(v1.accessorySize[a3][a2], v1.accessorySize[a3][a2]),
            cornerRadius = UDim.new(0, v1.cornerRadius[a2]),
        },
        container = {
            Size = UDim2.fromOffset(v1.containerSize[a2], v1.containerSize[a2]),
        },
    })
end