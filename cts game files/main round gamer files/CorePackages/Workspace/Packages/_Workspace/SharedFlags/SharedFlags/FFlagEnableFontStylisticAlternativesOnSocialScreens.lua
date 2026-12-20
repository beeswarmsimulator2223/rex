-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnableFontStylisticAlternativesOnSocialScreens
-- Decompile time: 0.54 ms

local GetFFlagLuaAppEnableOpenTypeSupport = require(script.Parent.GetFFlagLuaAppEnableOpenTypeSupport)
return game:DefineFastFlag("FFlagEnableFontStylisticAlternativesOnSocialScreens", false)
    and GetFFlagLuaAppEnableOpenTypeSupport()