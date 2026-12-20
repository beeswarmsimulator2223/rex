-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Signals.GetAgeVerifiedChangedSignal
-- Decompile time: 1.59 ms

local NotificationService = game:GetService("NotificationService")
local Parent = script:FindFirstAncestor("SocialUpsell").Parent
local AppCommonLib = require(Parent.AppCommonLib)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace = require(Parent.SharedFlags).FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace
local u24 = RealtimeDelivery.RobloxEventReceiver.new(NotificationService)
local Signal = AppCommonLib.Signal
local u26 = nil

return function()
    -- Line: 21
    -- upvalues: u26 (ref), Signal (val), FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace (val), u24 (val)
    if not u26 then
        u26 = Signal.new()

        if FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace
            and #FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace > 0 then
            u24:observeEvent(
                FStringAEGIS2AppChatAgeVerifiedRealtimeNamespace,
                function(a1) -- Line: 28; upvalues: u26 (upval)
                    if u26 then
                        u26:fire(a1)
                    end
                end
            )
        end
    end

    return u26
end