-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.useDialogVariants
-- Decompile time: 2.70 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Components.Types)

local DialogSize = require(Foundation.Enums.DialogSize)
local composeStyleVariant = require(Foundation.Utility.composeStyleVariant)

require(Foundation.Providers.Style.Tokens)

local useTokens = require(Foundation.Providers.Style.useTokens)
local VariantsContext = require(Foundation.Providers.Style.VariantsContext)
local useDialog = require(script.Parent.useDialog)
local u37 = {[DialogSize.Small] = 320, [DialogSize.Medium] = 480, [DialogSize.Large] = 640}

local function variantsFactory(a1) -- Line: 43; upvalues: DialogSize (val), u37 (val)
    local v1 = {
        backdrop = {backgroundStyle = a1.Color.Common.Backdrop},
        shadow = {tag = "auto-xy", imageStyle = a1.Color.Extended.Black.Black_15},
        container = {tag = "col align-x-center align-y-center size-full-full"},
        inner = {tag = "shrink-1 size-full-0 auto-y clip bg-surface-100 stroke-default"},
        body = {tag = "col size-full auto-y padding-bottom-xlarge"},
        heroMediaWrapper = {tag = "position-top-center size-full-full auto-y"},
        title = {tag = "size-full-0 auto-y"},
        titleText = {tag = "size-full-0 auto-y text-wrap text-align-x-left content-emphasis"},
        content = {tag = "fill size-full auto-y"},
        contentText = {tag = "size-full-0 auto-y text-wrap text-align-x-left text-align-y-top"},
        actionsLabel = {tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left text-align-y-top"},
    }
    local v2 = {}
    v2[DialogSize.Small] = {
        shadow = {tag = "padding-large"},
        inner = {tag = "radius-large", maxWidth = u37[DialogSize.Small]},
        body = {tag = "gap-large padding-x-large"},
        closeAffordance = {offset = a1.Size.Size_300},
        heroMedia = {tag = "radius-top-large", offsetX = a1.Padding.Large},
        titleText = {tag = "text-heading-small"},
        contentText = {tag = "text-body-medium"},
        actionsLabel = {tag = "padding-top-large"},
    }
    v2[DialogSize.Medium] = {
        shadow = {tag = "padding-xlarge"},
        inner = {tag = "radius-large", maxWidth = u37[DialogSize.Medium]},
        body = {tag = "gap-xlarge padding-x-xlarge"},
        closeAffordance = {offset = a1.Size.Size_400},
        heroMedia = {tag = "radius-top-large", offsetX = a1.Padding.XLarge},
        titleText = {tag = "text-heading-medium"},
        contentText = {tag = "text-body-medium"},
        actionsLabel = {tag = "padding-top-xlarge"},
    }
    v2[DialogSize.Large] = {
        shadow = {tag = "padding-xlarge"},
        inner = {tag = "radius-large", maxWidth = u37[DialogSize.Large]},
        body = {tag = "gap-xlarge padding-x-xlarge"},
        closeAffordance = {offset = a1.Size.Size_400},
        heroMedia = {tag = "radius-top-large", offsetX = a1.Padding.XLarge},
        titleText = {tag = "text-heading-large"},
        contentText = {tag = "text-body-large"},
        actionsLabel = {tag = "padding-top-xlarge"},
    }

    return {common = v1, size = v2}
end

function useDialogVariants()
    -- Line: 176
    -- upvalues: useTokens (val), VariantsContext (val), variantsFactory (val), useDialog (val)
    -- upvalues: composeStyleVariant (val)
    local v1 = VariantsContext.useVariants("Dialog", variantsFactory, (useTokens()))
    return composeStyleVariant(v1.common, v1.size[(useDialog()).responsiveSize])
end

return {useDialogVariants = useDialogVariants, DIALOG_SIZES = u37}