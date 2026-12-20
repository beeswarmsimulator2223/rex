-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.generateVIPServerLink
-- Decompile time: 1.39 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Network = require(PurchasePrompt.Services.Network)
local Thunk = require(PurchasePrompt.Thunk)
local generateVIPServerLink = require(PurchasePrompt.Network.generateVIPServerLink)
local u16 = {Network}

return function() -- Line: 11; upvalues: Thunk (val), u16 (val), generateVIPServerLink (val), Network (val)
    return Thunk.new(
        script.Name,
        u16,
        function(a1, a2) -- Line: 12; upvalues: generateVIPServerLink (upval), Network (upval)
            return generateVIPServerLink(a2[Network], a1:getState().promptRequest.vipServerId)
        end
    )
end