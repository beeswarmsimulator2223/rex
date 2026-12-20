-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.StatusIndicator.getStatusIndicatorMaskWidth
-- Decompile time: 0.45 ms

local Foundation = script:FindFirstAncestor("Foundation")
require(Foundation.Providers.Style.Tokens)

return function(a1) -- Line: 7
    return a1.Stroke.Thicker
end