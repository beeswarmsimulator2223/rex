-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Thunks.saveVIPServerConfiguration
-- Decompile time: 1.95 ms

local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Network = require(PurchasePrompt.Services.Network)
local VIPServerRenamed = require(PurchasePrompt.Actions.VIPServerRenamed)
local Thunk = require(PurchasePrompt.Thunk)

require(PurchasePrompt.types)

local updateVIPServerConfiguration = require(PurchasePrompt.Network.updateVIPServerConfiguration)
local u23 = {Network}

return function(a1)
    -- Line: 13
    -- upvalues: Thunk (val), u23 (val), updateVIPServerConfiguration (val), Network (val), VIPServerRenamed (val)
    return Thunk.new(
        script.Name,
        u23,
        function(a1_2, a2)
            -- Line: 14
            -- upvalues: updateVIPServerConfiguration (upval), Network (upval), a1 (val), VIPServerRenamed (upval)
            local vipServerId = (a1_2:getState()).promptRequest.vipServerId
            return (updateVIPServerConfiguration(a2[Network], vipServerId, a1)):andThen(function(a1)
                -- Line: 17
                -- upvalues: a1_2 (val), VIPServerRenamed (upval)
                -- types: a1: string?
                if a1 ~= nil then
                    a1_2:dispatch((VIPServerRenamed(a1)))
                end
            end)
        end
    )
end