-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.FFlagLuaAppVideoAutoplayElectOnNewCandidate
-- Decompile time: 0.70 ms

local Parent = (script:FindFirstAncestor("VideoUtils")).Parent
return game:DefineFastFlag("LuaAppVideoAutoplayElectOnNewCandidate", false)
    and require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayFeedElection