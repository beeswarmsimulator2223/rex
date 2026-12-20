-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.searchUsers
-- Decompile time: 1.75 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Network = require(PurchasePrompt.Services.Network)
local Thunk = require(PurchasePrompt.Thunk)
local searchUsers = require(PurchasePrompt.Network.searchUsers)
local u16 = {Network}

return function(a1)
    -- Line: 11
    -- upvalues: Thunk (val), u16 (val), searchUsers (val), Network (val)
    -- types: a1: string
    return Thunk.new(
        script.Name,
        u16,
        function(a1_2, a2) -- Line: 12; upvalues: searchUsers (upval), Network (upval), a1 (val)
            return searchUsers(a2[Network], a1)
        end
    )
end