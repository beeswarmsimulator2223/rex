-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Analytics
-- Decompile time: 2.61 ms

local Players = game:GetService("Players")
local Stats = game:GetService("Stats")
local u10 = {}
u10.__index = u10
u10.EventName = {MenuOpened = "emoteMenuOpened", EmotePlayed = "emoteTriggered", EmoteFailed = "emoteTriggerFailed"}

function u10.new() -- Line: 13; upvalues: u10 (val)
    local v1 = {}
    setmetatable(v1, u10)

    return v1
end

function u10.withEventStream(a1, a2) -- Line: 22
    a1.eventStreamImpl = a2
    return a1
end

function u10.onMenuOpened(a1) -- Line: 27; upvalues: Players (val), Stats (val)
    local MenuOpened = a1.EventName.MenuOpened
    local v1 = {
        pid = tostring(game.PlaceId),
        uid = tostring(Players.LocalPlayer.UserId),
        btid = Stats:GetBrowserTrackerId(),
    }

    a1:_getEventStream():setRBXEventStream("emoteMenu", MenuOpened, v1)
end

function u10.onEmotePlayed(a1, a2, a3) -- Line: 40; upvalues: Players (val), Stats (val)
    local EmotePlayed = a1.EventName.EmotePlayed
    local v1 = {
        pid = tostring(game.PlaceId),
        uid = tostring(Players.LocalPlayer.UserId),
        btid = Stats:GetBrowserTrackerId(),
        slotNumber = a2,
        assetID = a3,
    }

    a1:_getEventStream():setRBXEventStream("emoteMenu", EmotePlayed, v1)
end

function u10.onEmoteFailed(a1, a2, a3, a4) -- Line: 55; upvalues: Players (val), Stats (val)
    local EmoteFailed = a1.EventName.EmoteFailed
    local v1 = {
        invokedByCoreGui = true,
        pid = tostring(game.PlaceId),
        uid = tostring(Players.LocalPlayer.UserId),
        btid = Stats:GetBrowserTrackerId(),
        slotNumber = a2,
        assetID = a3,
        errorType = a4,
    }

    a1:_getEventStream():setRBXEventStream("emoteMenu", EmoteFailed, v1)
end

function u10:_getEventStream() -- Line: 72
    assert(self.eventStreamImpl, "EventStream implementation not found. Did you forget to construct withEventStream?")
    return self.eventStreamImpl
end

return u10