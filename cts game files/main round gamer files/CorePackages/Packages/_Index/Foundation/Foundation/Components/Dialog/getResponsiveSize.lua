-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.getResponsiveSize
-- Decompile time: 1.57 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DialogSize = require(Foundation.Enums.DialogSize)

require(Foundation.Providers.Style.Tokens)

local DIALOG_SIZES = (require(script.Parent.useDialogVariants)).DIALOG_SIZES

return function(a1, a2, a3) -- Line: 11; upvalues: DialogSize (val), DIALOG_SIZES (val); types: a1: number
    local v1 = {}
    v1[DialogSize.Small] = a3.Padding.Large
    v1[DialogSize.Medium] = a3.Padding.XLarge
    v1[DialogSize.Large] = a3.Padding.XLarge
    local v2 = v1[a2] * 2
    local Scale = a3.Config.UI.Scale

    if a1 <= DIALOG_SIZES[DialogSize.Medium] * Scale + v2 and a2 ~= DialogSize.Small then
        return DialogSize.Small
    end

    if a1 <= DIALOG_SIZES[DialogSize.Large] * Scale + v2 and a2 == DialogSize.Large then
        return DialogSize.Medium
    end

    return a2
end