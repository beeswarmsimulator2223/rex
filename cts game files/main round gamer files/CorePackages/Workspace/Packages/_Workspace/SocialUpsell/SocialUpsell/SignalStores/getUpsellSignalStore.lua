-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.SignalStores.getUpsellSignalStore
-- Decompile time: 3.26 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local Cryo = require(Parent.Cryo)
local Signals = require(Parent.Signals)

require(SocialUpsell.Analytics.Enum.UpsellEntrySurfaceType)
require(SocialUpsell.Enum.SocialUpsellType)
require(SocialUpsell.Types)

local u24 = nil

local function createUpsellSignalStore() -- Line: 37; upvalues: Signals (val), Cryo (val)
    local u0 = {}

    local function getOrCreateUpsellBannerDataStore(a1) -- Line: 40; upvalues: u0 (val), Signals (upval)
        local v1 = u0[a1]

        if v1 == nil then
            local v2, v3 = Signals.createSignal(nil)
            u0[a1] = {getBannerData = v2, setBannerData = v3}
        end

        return v1
    end

    return {
        getUpsellBannerDataGetter = function(a1) -- Line: 53; upvalues: u0 (val), Signals (upval)
            local v1 = u0[a1]

            if v1 == nil then
                local v2, v3 = Signals.createSignal(nil)
                u0[a1] = {getBannerData = v2, setBannerData = v3}
            end

            return v1.getBannerData
        end,
        setUpsellBannerData = function(a1, a2, a3) -- Line: 57; upvalues: u0 (val), Signals (upval), Cryo (upval)
            local v1 = u0[a1]

            if v1 == nil then
                local v2, v3 = Signals.createSignal(nil)
                u0[a1] = {getBannerData = v2, setBannerData = v3}
            end

            v1.setBannerData(function(a1) -- Line: 62; upvalues: a3 (val), Cryo (upval), a2 (val)
                local None = if a3 == nil then Cryo.None else {isVisible = true}
                local v1 = Cryo.Dictionary.join(
                    a1 or {},
                    {[a2] = None}
                )

                if next(v1) == nil then
                    return nil
                end

                return v1
            end)
        end,
    }
end

return function() -- Line: 75; upvalues: u24 (ref), Signals (val), createUpsellSignalStore (val)
    if u24 == nil then
        u24 = Signals.createComputed(createUpsellSignalStore)(false)
    end

    return u24
end