-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RobloxSubscriptionPurchaseApp.RobloxSubscriptionPurchaseApp.TestUtils
-- Decompile time: 4.40 ms

local Parent = script:FindFirstAncestor("RobloxSubscriptionPurchaseApp").Parent
local React = require(Parent.React)
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.AppLocales).Localization
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider

return {
    makeTestRoot = function(a1)
        -- Line: 14
        -- upvalues: React (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
        return React.createElement(
            LocalizationProvider,
            {localization = Localization.new(LocalizationService.RobloxLocaleId)},
            {Child = a1}
        )
    end,
    NativePurchaseFinishedWithLocalPlayer = {
        new = function() -- Line: 39
            local BindableEvent = Instance.new("BindableEvent")
            return {
                getSignal = function() -- Line: 42; upvalues: BindableEvent (val)
                    return BindableEvent.Event
                end,
                fire = function(a1, a2) -- Line: 45; upvalues: BindableEvent (val); types: a1: number, a2: boolean
                    BindableEvent:Fire(a1, a2)
                end,
            }
        end,
    },
    NativePurchaseFinishedWithLocalPlayerV2 = {
        new = function() -- Line: 51
            local BindableEvent = Instance.new("BindableEvent")
            return {
                getSignal = function() -- Line: 54; upvalues: BindableEvent (val)
                    return BindableEvent.Event
                end,
                fire = function(a1, a2, a3)
                    -- Line: 57
                    -- upvalues: BindableEvent (val)
                    -- types: a1: number, a2: boolean, a3: string
                    BindableEvent:Fire(a1, a2, a3)
                end,
            }
        end,
    },
    NativePurchaseFinished = {
        new = function() -- Line: 63
            local BindableEvent = Instance.new("BindableEvent")
            return {
                getSignal = function() -- Line: 66; upvalues: BindableEvent (val)
                    return BindableEvent.Event
                end,
                fire = function(a1, a2, a3)
                    -- Line: 69
                    -- upvalues: BindableEvent (val)
                    -- types: a1: userdata?, a2: number, a3: boolean
                    BindableEvent:Fire(a1, a2, a3)
                end,
            }
        end,
    },
    NativePurchaseFinishedV2 = {
        new = function() -- Line: 81
            local BindableEvent = Instance.new("BindableEvent")
            return {
                getSignal = function() -- Line: 84; upvalues: BindableEvent (val)
                    return BindableEvent.Event
                end,
                fire = function(a1, a2, a3, a4)
                    -- Line: 87
                    -- upvalues: BindableEvent (val)
                    -- types: a1: userdata?, a2: number, a3: boolean, a4: string
                    BindableEvent:Fire(a1, a2, a3, a4)
                end,
            }
        end,
    },
    LocalPlayerHasRobloxSubscription = {
        new = function() -- Line: 99
            local BindableEvent = Instance.new("BindableEvent")
            return {
                HasRobloxSubscription = false,
                GetPropertyChangedSignal = function(a1, a2) -- Line: 103; upvalues: BindableEvent (val); types: a2: string
                    assert(a2 == "HasRobloxSubscription", "Invalid property name")
                    return BindableEvent.Event
                end,
                setHasRobloxSubscription = function(a1, a2) -- Line: 107; upvalues: BindableEvent (val); types: a1: table, a2: boolean
                    a1.HasRobloxSubscription = a2
                    BindableEvent:Fire()
                end,
            }
        end,
    },
}