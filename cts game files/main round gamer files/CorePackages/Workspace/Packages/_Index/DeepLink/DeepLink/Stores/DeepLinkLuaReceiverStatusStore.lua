-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DeepLink.DeepLink.Stores.DeepLinkLuaReceiverStatusStore
-- Decompile time: 0.71 ms

local DeepLink = script:FindFirstAncestor("DeepLink")
local Parent = DeepLink.Parent
local Signals = require(Parent.Signals)
local DeepLinkLuaPostAuthReceiverStatus = require(DeepLink.Enums.DeepLinkLuaPostAuthReceiverStatus)

return Signals.createComputed(function() -- Line: 7; upvalues: Signals (val), DeepLinkLuaPostAuthReceiverStatus (val)
    local v1, u4 = Signals.createSignal(nil)
    local v2, u10 = Signals.createSignal(DeepLinkLuaPostAuthReceiverStatus.Disconnected)

    return {
        setDeepLinkLuaPostAuthReceiverStatus = function(a1, a2)
            -- Line: 15
            -- upvalues: DeepLinkLuaPostAuthReceiverStatus (upval), u4 (val), u10 (val)
            -- types: a2: string?
            if a1 ~= DeepLinkLuaPostAuthReceiverStatus.Ready then
                u4(nil)
            elseif a2 then
                u4(a2)
            end

            u10(a1)
        end,
        getDeepLinkLuaPostAuthReceiverStatus = v2,
        setLastDetectedPostAuthUrl = u4,
        getLastDetectedPostAuthUrl = v1,
    }
end)