-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Stores.GetFaeFeatureAccessStore.createFaeFeatureAccessStore
-- Decompile time: 2.14 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local Signals = require(Parent.Signals)
local Promise = require(Parent.Promise)

require(Parent.LuauPolyfill)

local getFaeStatus = (require(AvatarExperienceCatalog.Api.GetFaeStatus.getFaeStatus)).getFaeStatus

return function() -- Line: 22; upvalues: Signals (val), getFaeStatus (val), Promise (val)
    local v1, u4 = Signals.createSignal(false)
    local v2, u9 = Signals.createSignal(false)
    local idle_2, idle = Signals.createSignal("idle")

    return {
        getCanClaimFaeItem = v1,
        getShowFaeUpsell = v2,
        getFetchStatus = idle_2,
        fetch = function(a1) -- Line: 28; upvalues: idle (val), getFaeStatus (upval), Promise (upval), u4 (val), u9 (val)
            idle("pending")

            local v1 = getFaeStatus(a1)

            return ((Promise.resolve(v1)):andThen(function(a1)
                -- Line: 32
                -- upvalues: Promise (upval), u4 (upval), u9 (upval), idle (upval)
                if not a1 then
                    return Promise.reject()
                end

                local v1 = false
                local v2 = false
                local v3 = nil
                local v4 = nil

                for i, j in a1.features, v3, v4 do
                    if j.featureName == "AllowFaeItemToBeClaimed" then
                        v1 = j.access == "Granted"
                    elseif j.featureName == "ShowFaeUpsellInMarketplace" then
                        v2 = j.access == "Granted"
                    end
                end

                u4(v1)
                u9(v2)
                idle("success")

                return Promise.resolve()
            end)):catch(function(a1) -- Line: 49; upvalues: idle (upval), Promise (upval)
                idle("idle")
                return Promise.reject(a1)
            end)
        end,
        reset = function() -- Line: 55; upvalues: u4 (val), u9 (val), idle (val)
            u4(false)
            u9(false)
            idle("idle")
        end,
    }
end