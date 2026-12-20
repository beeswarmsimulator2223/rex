-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Handlers.registerLocalUserIdSignalsActionHandlers
-- Decompile time: 1.96 ms

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local ActionHandlers = require(Parent.SignalsMiddleware).ActionHandlers
local SetLocalUserId = require(UserLib.Actions.SetLocalUserId)
local ClearUserSpecificData = require(UserLib.Actions.ClearUserSpecificData)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore

local function handleSetLocalUserId(a1) -- Line: 21; upvalues: LocalUserIdStore (val); types: a1: table
    LocalUserIdStore.setCurrentUserId(a1.userId)
    return false
end

local function handleClearUserSpecificData(a1) -- Line: 26; upvalues: LocalUserIdStore (val)
    LocalUserIdStore.reset()
    return false
end

return function(a1)
    -- Line: 31
    -- upvalues: ActionHandlers (val), SetLocalUserId (val), handleSetLocalUserId (val), ClearUserSpecificData (val)
    -- upvalues: handleClearUserSpecificData (val)
    ActionHandlers.register(a1, SetLocalUserId.name, handleSetLocalUserId)
    ActionHandlers.register(a1, ClearUserSpecificData.name, handleClearUserSpecificData)
end