-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.Store.RobloxSubscriptionSignals
-- Decompile time: 4.37 ms

local Parent = (script:FindFirstAncestor("RobloxSubscriptionPurchaseApp")).Parent
local Players = game:GetService("Players")
local Signals = require(Parent.Signals)
local u19 = game:DefineFastFlag("AXSubscriptionSignalsPlayersServiceOverride", false)
local u25 = game:DefineFastFlag("RobloxSubscriptionGainRequiresSameUser", false)
local u26 = nil
local u27 = nil

local function getPlayersService() -- Line: 43; upvalues: u19 (val), u27 (ref), Players (val)
    if u19 and u27 ~= nil then
        return u27
    end

    return Players
end

local function u29() -- Line: 50; upvalues: u19 (val), u27 (ref), Players (val), Signals (val), u25 (val)
    local LocalPlayer = (if not u19 then Players else if u27 == nil then Players else u27).LocalPlayer
    local u13, u14 = Signals.createSignal(LocalPlayer.HasRobloxSubscription == true)
    local v1, u19_2 = Signals.createSignal(false)
    local v2, v3 = Signals.createSignal(false)
    local v4, v5 = Signals.createSignal(false)
    local UserId = if not u25 then nil else LocalPlayer.UserId
    local u45 = if not u25 then
        nil
    else
        (LocalPlayer:GetPropertyChangedSignal("UserId")):Connect(function()
            -- Line: 63
            -- upvalues: UserId (ref), LocalPlayer (val)
            task.defer(function() -- Line: 65; upvalues: UserId (upval), LocalPlayer (upval)
                UserId = LocalPlayer.UserId
            end)
        end)
    local u61 = (LocalPlayer:GetPropertyChangedSignal("HasRobloxSubscription")):Connect(function()
        -- Line: 73
        -- upvalues: LocalPlayer (val), u13 (val), u14 (val), u25 (upval), UserId (ref), u19_2 (val)
        local v1 = LocalPlayer.HasRobloxSubscription == true
        local v2 = u13()

        u14(v1)

        if not u25 then
            if v1 and not v2 then
                u19_2(true)
            end

            return
        end

        local UserId_2 = LocalPlayer.UserId
        local v3 = UserId_2 == UserId
        UserId = UserId_2

        if v1 and not v2 and v3 then
            u19_2(true)
        end
    end)

    return {
        getHasRobloxSubscription = u13,
        getGainedRobloxSubscriptionThisSession = v1,
        getHasRobloxSubscriptionUpgradedThisSession = v2,
        setHasRobloxSubscriptionUpgradedThisSession = v3,
        getExistingSubscriptionUpgradedThisSession = v4,
        setExistingSubscriptionUpgradedThisSession = v5,
        setHasRobloxSubscriptionForTesting = u14,
        setGainedRobloxSubscriptionThisSessionForTesting = u19_2,
        cleanup = function() -- Line: 104; upvalues: u61 (val), u45 (val)
            if u61 then
                u61:Disconnect()
            end

            if u45 then
                u45:Disconnect()
            end
        end,
    }
end

return {
    get = function() -- Line: 117; upvalues: u26 (ref), Signals (val), u29 (val)
        if u26 == nil then
            u26 = Signals.createComputed(u29)(false)
        end

        return u26
    end,
    setPlayersServiceForTesting = function(a1) -- Line: 124; upvalues: u19 (val), u27 (ref)
        if u19 then
            u27 = a1
        end
    end,
    cleanup = function() -- Line: 130; upvalues: u26 (ref), u27 (ref)
        u26 = nil
        u27 = nil
    end,
}