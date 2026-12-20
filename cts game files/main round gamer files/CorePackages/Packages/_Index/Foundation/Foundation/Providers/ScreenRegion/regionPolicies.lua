-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.ScreenRegion.regionPolicies
-- Decompile time: 1.69 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DisplacedBehavior = require(Foundation.Providers.ScreenRegion.DisplacedBehavior)
local RegionOrder = require(Foundation.Providers.ScreenRegion.RegionOrder)
local ScreenRegion = require(Foundation.Providers.ScreenRegion.ScreenRegion)
local ScreenRegionKind = require(Foundation.Providers.ScreenRegion.ScreenRegionKind)
local v1 = {}
local Bottom = ScreenRegion.Bottom
local v2 = {capacity = 1, sequential = true, order = RegionOrder.Newest}
local v3 = {}
v3[ScreenRegionKind.FloatingBanner] = DisplacedBehavior.Suspend
v2.displaced = v3
v1[Bottom] = v2

return v1