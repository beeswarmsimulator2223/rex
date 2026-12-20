-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagLuaAppContinueSortInstantPlay
-- Decompile time: 0.83 ms

local FFlagLuaAppGameTileExtractGameDetailsCallback_2 = require(script.Parent.FFlagLuaAppGameTileExtractGameDetailsCallback)
return game:DefineFastFlag("LuaAppContinueSortInstantPlay", false)
    and FFlagLuaAppGameTileExtractGameDetailsCallback_2