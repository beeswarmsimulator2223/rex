-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Http.Blocking
-- Decompile time: 0.57 ms

local PlayerContextualMenu = script:FindFirstAncestor("PlayerContextualMenu")
local Parent = PlayerContextualMenu.Parent
local NetworkingBlocking = (require(Parent.LuaSocialLibrariesDeps)).NetworkingBlocking
local UserBlockingNetworking = require(Parent.UserBlockingNetworking)
local RoduxNetworking = require(script.Parent.RoduxNetworking)

if require(PlayerContextualMenu.Flags.FFlagUserBlockingApiPlayerContextMenuEnabled) then
    return (UserBlockingNetworking.config({roduxNetworking = RoduxNetworking}))
end

return (NetworkingBlocking.config({roduxNetworking = RoduxNetworking}))