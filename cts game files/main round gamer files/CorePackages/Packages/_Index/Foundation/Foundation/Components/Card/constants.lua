-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Card.constants
-- Decompile time: 0.41 ms

local Foundation = script:FindFirstAncestor("Foundation")
local CardDensity = require(Foundation.Enums.CardDensity)
local CardHeaderSize = require(Foundation.Enums.CardHeaderSize)
local v1 = {}
v1[CardDensity.Compact] = CardHeaderSize.Small
v1[CardDensity.Default] = CardHeaderSize.Medium
v1[CardDensity.Comfortable] = CardHeaderSize.Large

return {DEFAULT_HEADER_SIZES = v1}