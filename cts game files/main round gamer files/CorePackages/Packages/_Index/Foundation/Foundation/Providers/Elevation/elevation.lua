-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Elevation.elevation
-- Decompile time: 1.17 ms

local u27
local Foundation = script:FindFirstAncestor("Foundation")
local ElevationLayer = require(Foundation.Enums.ElevationLayer)

if not require(Foundation.Utility.Flags).FoundationFloatingElevationLayer then
    u27 = {[ElevationLayer.Popover] = {start = 4, finish = 99, step = 1}}
    u27[ElevationLayer.Drawer] = {start = 100, finish = 199, step = 10}
    u27[ElevationLayer.Sheet] = {start = 200, finish = 299, step = 10}
    u27[ElevationLayer.Dialog] = {start = 300, finish = 399, step = 10}
    u27[ElevationLayer.Notification] = {start = 400, finish = 499, step = 1}
    u27[ElevationLayer.Floating] = {start = 500, finish = 599, step = 10}
else
    u27 = {[ElevationLayer.Popover] = {start = 4, finish = 99, step = 1}}
    u27[ElevationLayer.Floating] = {start = 100, finish = 199, step = 10}
    u27[ElevationLayer.Drawer] = {start = 200, finish = 299, step = 10}
    u27[ElevationLayer.Sheet] = {start = 300, finish = 399, step = 10}
    u27[ElevationLayer.Dialog] = {start = 400, finish = 499, step = 10}
    u27[ElevationLayer.Notification] = {start = 600, finish = 699, step = 1}
end

return {
    ELEVATION_LAYERS = u27,
    getRelativeIndex = function(a1) -- Line: 36; upvalues: u27 (val); types: a1: table
        return a1.zIndex - u27[a1.layer].start
    end,
}