-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagVirtualCursorInputSink
-- Decompile time: 0.48 ms

local v1 = game:DefineFastFlag("VirtualCursorInputSink", false)
local EngineFeature = game:GetEngineFeature("InputSink")

return v1 and EngineFeature