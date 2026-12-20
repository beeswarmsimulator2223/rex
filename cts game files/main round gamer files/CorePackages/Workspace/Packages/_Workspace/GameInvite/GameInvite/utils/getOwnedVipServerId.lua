-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.getOwnedVipServerId
-- Decompile time: 1.11 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local Promise = require(Parent.Promise)
local u9 = nil

local function fetchOwnedVipServerId() -- Line: 14
    local VipServerNumericId = game:GetVipServerNumericId()

    if VipServerNumericId <= 0 then
        return nil
    end

    if (game:GetService("RobloxReplicatedStorage")):WaitForChild("GetIsVipServerOwner", 2):InvokeServer() then
        return VipServerNumericId
    end

    return nil
end

return function() -- Line: 28; upvalues: u9 (ref), Promise (val), fetchOwnedVipServerId (val)
    if u9 == nil then
        u9 = Promise.try(fetchOwnedVipServerId)
    end

    return u9
end