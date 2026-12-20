-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Gifting.Gifting.Components.GiftAgeCheck.useGiftAgeCheckViewModel
-- Decompile time: 1.72 ms

local Parent = script:FindFirstAncestor("Gifting").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)

require(script.Parent.GiftAgeCheckView)

return function(a1) -- Line: 26; upvalues: Foundation (val), React (val); types: a1: table
    local v1 = Foundation.Hooks.useScaledValue(363)
    local u10 = Foundation.Hooks.useScaledValue(320)
    local u15 = Foundation.Hooks.useScaledValue(180)
    local v2 = {u10, u15}

    return {
        isOpen = a1.isOpen,
        titleText = a1.copy.titleText,
        descriptionText = a1.copy.descriptionText,
        continueLabel = a1.copy.continueLabel,
        mobileSnapPoint = v1,
        pictogramSize = React.useMemo(
            function() -- Line: 30; upvalues: u10 (val), u15 (val)
                return UDim2.fromOffset(u10, u15)
            end,
            v2
        ),
        onContinue = a1.onContinue,
        onClose = a1.onClose,
    }
end