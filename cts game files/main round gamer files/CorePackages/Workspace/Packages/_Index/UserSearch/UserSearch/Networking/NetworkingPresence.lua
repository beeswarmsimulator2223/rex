-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Networking.NetworkingPresence
-- Decompile time: 0.78 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local LuaSocialLibrariesDeps = require(Parent.LuaSocialLibrariesDeps)
local myRoduxNetworking = require(UserSearch.Networking.myRoduxNetworking)

if require(UserSearch.Flags.FFlagUserSearchPresenceStoreMigration) then
    return nil
end

return (LuaSocialLibrariesDeps.NetworkingPresence.config({roduxNetworking = myRoduxNetworking}))