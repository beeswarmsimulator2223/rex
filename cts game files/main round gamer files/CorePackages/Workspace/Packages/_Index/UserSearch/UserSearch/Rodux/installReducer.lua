-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Rodux.installReducer
-- Decompile time: 1.28 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local Rodux = require(Parent.Rodux)
local Presence = require(UserSearch.Rodux.Presence)
local Friends = require(UserSearch.Rodux.Friends)
local myRoduxNetworking = require(UserSearch.Networking.myRoduxNetworking)
local FFlagUserSearchPresenceStoreMigration = require(UserSearch.Flags.FFlagUserSearchPresenceStoreMigration)

return function()
    -- Line: 11
    -- upvalues: Rodux (val), FFlagUserSearchPresenceStoreMigration (val), Presence (val), myRoduxNetworking (val)
    -- upvalues: Friends (val)
    return Rodux.combineReducers({
        Presence = if not FFlagUserSearchPresenceStoreMigration then Presence else nil,
        NetworkStatus = myRoduxNetworking.installReducer(),
        Friends = Friends,
    })
end