-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Stores.GetMusicStore
-- Decompile time: 1.08 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Signals = require(Parent.Signals)
local createMusicStore = require(MomentsCreation.Stores.createMusicStore)

return Signals.createComputed(function() -- Line: 15; upvalues: createMusicStore (val)
    return createMusicStore()
end)