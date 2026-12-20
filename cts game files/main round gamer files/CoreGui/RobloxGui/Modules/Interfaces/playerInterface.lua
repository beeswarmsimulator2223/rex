-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Interfaces.playerInterface
-- Decompile time: 0.46 ms

local CorePackages = game:GetService("CorePackages")
local t = require(CorePackages.Packages.t)

return t.union(
    t.instanceIsA("Player"),
    t.interface({UserId = t.integer, Name = t.string, DisplayName = t.string})
)