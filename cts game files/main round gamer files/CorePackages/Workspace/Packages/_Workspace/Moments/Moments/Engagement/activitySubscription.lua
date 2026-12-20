-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Engagement.activitySubscription
-- Decompile time: 4.65 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local NotificationService = game:GetService("NotificationService")
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local v1, u20 = require(Parent.Signals).createSignal(false)
local u21 = nil
local u22 = {}

function u22.onActivityPing() -- Line: 32
end

function u22.onReconnected() -- Line: 33
end

local u25 = nil

local function onActivityEvent(a1) -- Line: 37; upvalues: u20 (val), u22 (ref)
    if type(a1) ~= "table" then
        return
    end

    if a1.type == "ActivityPending" and a1.surface == "moments" then
        u20(true)
        u22.onActivityPing()
    end
end

local function onConnectionChanged(a1) -- Line: 49; upvalues: u25 (ref), u22 (ref)
    local v1 = u25
    u25 = a1

    if a1 == Enum.ConnectionState.Connected
        and v1 ~= nil
        and v1 ~= Enum.ConnectionState.Connected then
        u22.onReconnected()
    end
end

return {
    subscribe = function(a1, a2)
        -- Line: 62
        -- upvalues: u21 (ref), u22 (ref), u25 (ref), RealtimeDelivery (val), NotificationService (val)
        -- upvalues: onActivityEvent (val), onConnectionChanged (val)
        -- types: a1: table?, a2: table?
        if u21 ~= nil then
            return
        end

        u22 = a1
            or {
                onActivityPing = function() -- Line: 67
                end,
                onReconnected = function() -- Line: 68
                end,
            }
        u25 = nil
        local v1 = a2 or RealtimeDelivery.RobloxEventReceiver.new(NotificationService)
        u21 = {
            v1:observeEvent("EngagementActivityV1", onActivityEvent),
            (v1:observeEvent("signalR", onConnectionChanged)),
        }
    end,
    unsubscribe = function() -- Line: 79; upvalues: u21 (ref)
        if u21 ~= nil then
            for i, j in u21 do
                j:disconnect()
            end

            u21 = nil
        end
    end,
    getIsActivityPending = v1,
    clearPendingActivity = function() -- Line: 88; upvalues: u20 (val)
        u20(false)
    end,
}