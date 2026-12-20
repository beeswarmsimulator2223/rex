-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.DataStore.getSduiFeedStore
-- Decompile time: 1.47 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent

require(Parent.RobloxAppEnums)
require(ServerDrivenUi.DataStore.SduiFeedStoreTypes)

local createSduiFeedStore = require(ServerDrivenUi.DataStore.createSduiFeedStore)
local u17 = {}

return function(a1) -- Line: 19; upvalues: u17 (val), createSduiFeedStore (val); types: a1: string
    local v1 = u17[a1]

    if v1 == nil then
        u17[a1] = (createSduiFeedStore())
        v1 = u17[a1]
    end

    return v1
end