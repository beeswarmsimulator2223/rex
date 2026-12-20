-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SignalStores.createModalSignalStore
-- Decompile time: 2.59 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local Signals = require(Parent.Signals)

require(Parent.ServerDrivenUi)
require(ServerTriggeredModals.EntryPoint)

return function() -- Line: 42; upvalues: Signals (val)
    local u0 = {}

    local function getOrCreateEntry(a1) -- Line: 45; upvalues: u0 (val), Signals (upval)
        local v1 = u0[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(nil)
            local v4, v5 = Signals.createSignal(false)
            local v6, v7 = Signals.createSignal(false)
            u0[a1] = {
                metadata = {get = v2, set = v3},
                hasShown = {get = v4, set = v5},
                primaryHandlerClaimed = {get = v6, set = v7},
            }
        end

        return v1
    end

    return {
        getMetadataGetter = function(a1) -- Line: 70; upvalues: getOrCreateEntry (val)
            return getOrCreateEntry(a1).metadata.get
        end,
        setMetadata = function(a1, a2) -- Line: 74; upvalues: getOrCreateEntry (val); types: a2: table?
            getOrCreateEntry(a1).metadata.set(a2)
        end,
        getHasShownGetter = function(a1) -- Line: 78; upvalues: getOrCreateEntry (val)
            return getOrCreateEntry(a1).hasShown.get
        end,
        setHasShown = function(a1, a2) -- Line: 82; upvalues: getOrCreateEntry (val); types: a2: boolean
            getOrCreateEntry(a1).hasShown.set(a2)
        end,
        getPrimaryHandlerClaimedGetter = function(a1) -- Line: 86; upvalues: getOrCreateEntry (val)
            return getOrCreateEntry(a1).primaryHandlerClaimed.get
        end,
        tryClaimPrimaryHandler = function(a1) -- Line: 90; upvalues: getOrCreateEntry (val)
            local v1 = getOrCreateEntry(a1)

            if v1.primaryHandlerClaimed.get() then
                return false
            end

            v1.primaryHandlerClaimed.set(true)

            return true
        end,
        releasePrimaryHandler = function(a1) -- Line: 99; upvalues: getOrCreateEntry (val)
            getOrCreateEntry(a1).primaryHandlerClaimed.set(false)
        end,
    }
end