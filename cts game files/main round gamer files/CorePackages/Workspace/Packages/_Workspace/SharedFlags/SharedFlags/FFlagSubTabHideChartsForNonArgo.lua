-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagSubTabHideChartsForNonArgo
-- Decompile time: 0.60 ms

local FFlagLuaAppIaHomeSubTab = require(script.Parent.FFlagLuaAppIaHomeSubTab)
return game:DefineFastFlag("SubTabHideChartsForNonArgo", false) and not FFlagLuaAppIaHomeSubTab