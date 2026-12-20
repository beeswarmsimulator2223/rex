-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagLuaAppEnableFlexibleFeatureTileVariants
-- Decompile time: 1.84 ms

local FFlagLuaAppEnableNxMRoduxApportioning = require(script.Parent.FFlagLuaAppEnableNxMRoduxApportioning)
local FFlagLuaAppDropUnsupportedTwoByOneAdLinks = require(script.Parent.FFlagLuaAppDropUnsupportedTwoByOneAdLinks)

return game:DefineFastFlag("LuaAppEnableFlexibleFeatureTileVariants", false)
    and FFlagLuaAppEnableNxMRoduxApportioning and FFlagLuaAppDropUnsupportedTwoByOneAdLinks