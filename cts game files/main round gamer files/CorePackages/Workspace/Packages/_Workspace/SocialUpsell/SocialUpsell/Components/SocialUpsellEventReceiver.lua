-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Components.SocialUpsellEventReceiver
-- Decompile time: 3.90 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local GetAgeVerifiedChangedSignal = require(SocialUpsell.Signals.GetAgeVerifiedChangedSignal)
local FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace = (require(Parent.SharedFlags)).FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace

function SocialUpsellEventReceiver(a1)
    -- Line: 16
    -- upvalues: RealtimeDelivery (val), FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace (val)
    -- upvalues: GetAgeVerifiedChangedSignal (val), React (val), Parent (val)
    -- types: a1: table
    RealtimeDelivery.useRealtimeConnectionStateChanged(
        FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace,
        function(a1, a2) -- Line: 19; upvalues: GetAgeVerifiedChangedSignal (upval)
            if a1 == Enum.ConnectionState.Connected and a2 then
                GetAgeVerifiedChangedSignal():fire()
            end
        end,
        {}
    )

    local useEffect = React.useEffect
    local v1 = {a1.shouldRequestAppAgeSignals}

    useEffect(
        function() -- Line: 28; upvalues: a1 (val), Parent (upval)
            if a1.shouldRequestAppAgeSignals then
                require(Parent.AppStoreAgeSignalsManager).AppAgeSignalsManager.requestAppAgeSignals():catch(function()
                    -- Line: 31
                end)
            end
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {a1.onAgeVerifiedChange}

    useEffect_2(
        function() -- Line: 35; upvalues: a1 (val), GetAgeVerifiedChangedSignal (upval)
            local u10 = nil

            if a1.onAgeVerifiedChange then
                u10 = (GetAgeVerifiedChangedSignal()):connect(a1.onAgeVerifiedChange)
            end

            return function() -- Line: 40; upvalues: u10 (ref)
                if u10 then
                    u10:disconnect()
                end
            end
        end,
        v1
    )

    return nil
end

return SocialUpsellEventReceiver