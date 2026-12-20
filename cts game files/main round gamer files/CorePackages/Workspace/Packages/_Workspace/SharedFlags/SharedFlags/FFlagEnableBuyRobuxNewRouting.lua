-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnableBuyRobuxNewRouting
-- Decompile time: 0.86 ms

local FFlagBuyRobuxLatencyIxpEnabled = require(script.Parent.FFlagBuyRobuxLatencyIxpEnabled)
local v1 = game:DefineFastFlag("EnableBuyRobuxNewRouting2", false)
local v2 = game:DefineFastFlag("EnableBuyRobuxNewRouting3", false)

return if v1 then FFlagBuyRobuxLatencyIxpEnabled else v2 and FFlagBuyRobuxLatencyIxpEnabled