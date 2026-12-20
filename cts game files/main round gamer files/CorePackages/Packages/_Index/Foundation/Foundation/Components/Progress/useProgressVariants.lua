-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Progress.useProgressVariants
-- Decompile time: 1.32 ms

local Foundation = script:FindFirstAncestor("Foundation")
local ProgressSize = require(Foundation.Enums.ProgressSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local VariantsContext = require(Foundation.Providers.Style.VariantsContext)

local function variantsFactory(a1) -- Line: 14; upvalues: ProgressSize (val)
    local v1 = {}
    v1[ProgressSize.Small] = {bar = {height = a1.Size.Size_50}, circle = {size = a1.Size.Size_400}}
    v1[ProgressSize.Medium] = {bar = {height = a1.Size.Size_100}, circle = {size = a1.Size.Size_800}}
    v1[ProgressSize.Large] = {
        bar = {height = a1.Size.Size_150},
        circle = {size = a1.Size.Size_1300, labelFont = a1.Typography.LabelMedium},
    }

    return {sizes = v1}
end

return function(a1, a2) -- Line: 46; upvalues: VariantsContext (val), variantsFactory (val), composeStyleVariant (val)
    return composeStyleVariant((VariantsContext.useVariants("Progress", variantsFactory, a1)).sizes[a2])
end