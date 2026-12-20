-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CloudClientOffer.CloudClientOffer.Thunks.OpenCloudClientOfferSheet
-- Decompile time: 2.77 ms

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local Parent = CloudClientOffer.Parent
local CentralOverlay = require(Parent.CentralOverlay)
local Signals = require(Parent.Signals)
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType

require(CloudClientOffer.createCloudClientOffer)

local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay

return function(a1, a2)
    -- Line: 14
    -- upvalues: CloseCentralOverlay (val), SetCentralOverlay (val), CentralOverlayType (val), Signals (val)
    return function(a1_2)
        -- Line: 18
        -- upvalues: CloseCentralOverlay (upval), SetCentralOverlay (upval), CentralOverlayType (upval), a2 (val)
        -- upvalues: a1 (val), Signals (upval)
        local u1 = false

        local function closeThen(a1)
            -- Line: 20
            -- upvalues: u1 (ref), a1_2 (val), CloseCentralOverlay (upval)
            -- types: a1: function
            return function() -- Line: 21; upvalues: u1 (upval), a1_2 (upval), CloseCentralOverlay (upval), a1 (val)
                if u1 then
                    return
                end

                u1 = true
                a1_2:dispatch((CloseCentralOverlay()))
                a1()
            end
        end

        local u3 = nil
        local v1 = SetCentralOverlay
        local CloudClientOfferSheet = CentralOverlayType.CloudClientOfferSheet
        local v2 = {offerKind = a2.kind}
        local accept = a1.accept

        function v2.onAccept() -- Line: 21; upvalues: u1 (ref), a1_2 (val), CloseCentralOverlay (upval), accept (val)
            if u1 then
                return
            end

            u1 = true
            a1_2:dispatch((CloseCentralOverlay()))
            accept()
        end

        local decline = a1.decline

        function v2.onDecline()
            -- Line: 21
            -- upvalues: u1 (ref), a1_2 (val), CloseCentralOverlay (upval), decline (val)
            if u1 then
                return
            end

            u1 = true
            a1_2:dispatch((CloseCentralOverlay()))
            decline()
        end

        local dismiss = a1.dismiss

        function v2.onDismiss()
            -- Line: 21
            -- upvalues: u1 (ref), a1_2 (val), CloseCentralOverlay (upval), dismiss (val)
            if u1 then
                return
            end

            u1 = true
            a1_2:dispatch((CloseCentralOverlay()))
            dismiss()
        end

        function v2.onUnmount() -- Line: 37; upvalues: u3 (ref), u1 (ref), a1 (upval)
            if u3 ~= nil then
                u3()

                u3 = nil
            end

            if not u1 then
                u1 = true
                a1.dismiss()
            end
        end

        v1 = v1(CloudClientOfferSheet, v2)

        a1_2:dispatch(v1)

        u3 = (Signals.createEffect(function(a1_3)
            -- Line: 48
            -- upvalues: a1 (upval), u1 (ref), a1_2 (val), CloseCentralOverlay (upval)
            if a1.getHeldOffer(a1_3) == nil and not u1 then
                u1 = true
                a1_2:dispatch((CloseCentralOverlay()))
            end
        end))
    end
end