-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Dialog.DialogContext
-- Decompile time: 0.84 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local DialogSize = require(Foundation.Enums.DialogSize)

return (require(Parent.React)).createContext({
    hasHeroMedia = false,
    testId = "",
    size = DialogSize.Small,
    responsiveSize = DialogSize.Small,
    setResponsiveSize = function(a1) -- Line: 11
    end,
    setHasHeroMedia = function(a1) -- Line: 13; types: a1: boolean
    end,
    setContentStartRef = function(a1) -- Line: 17
    end,
})