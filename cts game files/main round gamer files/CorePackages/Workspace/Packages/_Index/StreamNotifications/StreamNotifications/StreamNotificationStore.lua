-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StreamNotifications.StreamNotifications.StreamNotificationStore
-- Decompile time: 2.01 ms

local Parent = (script:FindFirstAncestor("StreamNotifications")).Parent
local Signals = require(Parent.Signals)
local v1, v2 = Signals.createSignal(false)
local v3, v4 = Signals.createSignal(nil)

return {
    PrimaryBellId = "StreamNotificationPrimaryBell",
    setStreamPresented = v2,
    getStreamPresented = v1,
    getActiveBellId = v3,
    setActiveBellId = v4,
    isBellActive = function(a1, a2, a3, a4, a5) -- Line: 26; types: a1: boolean, a2: string?, a3: string?, a4: boolean?, a5: boolean?
        if a1 and a5 ~= false then
            if a2 == "StreamNotificationPrimaryBell" then
                return a4 == true
            end

            if a2 == a3 then
                return true
            end

            local v1 = false

            if a2 == nil then
                v1 = a4 == true
            end

            return v1
        end

        return false
    end,
}