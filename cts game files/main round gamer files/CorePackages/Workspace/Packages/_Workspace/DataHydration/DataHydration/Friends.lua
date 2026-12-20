-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Friends
-- Decompile time: 0.42 ms

require(script.createFriendsStore)

local Requests = require(script.Requests)

return {
    Enums = require(script.Enums),
    FriendsStore = require(script.FriendsStore),
    httpRequest = require(script.Networking.myHttpRequest),
    Requests = Requests,
}