-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Telemetry.ExpChatPerfEventConfig
-- Decompile time: 3.03 ms

local u0 = nil
local u1 = {}
local u2 = {}
local v1 = {TTI = "TTI", Interval = "Interval"}
local v2 = {
    ChatWindowMountTTI = "ChatWindowMountTTI",
    ChatWindowTabSwitchTTI = "ChatWindowTabSwitchTTI",
    MessageSendToWindowRenderInterval = "MessageSendToWindowRenderInterval",
    MessageReceiveToWindowRenderInterval = "MessageReceiveToWindowRenderInterval",
    ChatWindowScrollInterval = "ChatWindowScrollInterval",
}
local v3 = {}
v3[v2.ChatWindowMountTTI] = {
    baseName = "ExpChat_ChatWindowMountTTI",
    type = v1.TTI,
    canFinish = function(a1) -- Line: 56
        return true
    end,
    onStart = function(a1) -- Line: 59
    end,
}
v3[v2.ChatWindowTabSwitchTTI] = {
    baseName = "ExpChat_ChatWindowTabSwitchTTI",
    type = v1.TTI,
    canFinish = function(a1) -- Line: 64; upvalues: u0 (ref)
        return (a1 and a1.tabId) == u0
    end,
    onStart = function(a1) -- Line: 68; upvalues: u0 (ref)
        u0 = if not a1 then nil else a1.tabId
    end,
}
v3[v2.MessageSendToWindowRenderInterval] = {
    name = "ExpChat_MessageSendToWindowRenderInterval",
    type = v1.Interval,
    intervalMetrics = {"duration", "averageFPS", "longestFrameTime"},
    canStart = function(a1) -- Line: 76; upvalues: u2 (ref)
        local v1 = u2.timestamp or 0
        local v2 = true

        if u2.id ~= nil then
            v2 = v1 + 5 < os.clock()
        end

        return v2
    end,
    canFinish = function(a1) -- Line: 80; upvalues: u2 (ref)
        return a1 and a1.messageId == u2.id
    end,
    onStart = function(a1) -- Line: 83; upvalues: u2 (ref)
        if a1 then
            u2 = {id = a1.messageId, timestamp = os.clock()}
        end
    end,
    onFinish = function(a1) -- Line: 91; upvalues: u2 (ref)
        u2 = {}
    end,
}
v3[v2.MessageReceiveToWindowRenderInterval] = {
    name = "ExpChat_MessageReceiveToWindowRenderInterval",
    type = v1.Interval,
    intervalMetrics = {"duration", "averageFPS", "longestFrameTime"},
    canStart = function(a1) -- Line: 99; upvalues: u1 (ref)
        local v1 = u1.timestamp or 0
        local v2 = true

        if u1.id ~= nil then
            v2 = v1 + 5 < os.clock()
        end

        return v2
    end,
    canFinish = function(a1) -- Line: 103; upvalues: u1 (ref)
        return a1 and a1.messageId == u1.id
    end,
    onStart = function(a1) -- Line: 106; upvalues: u1 (ref)
        if a1 then
            u1 = {id = a1.messageId, timestamp = os.clock()}
        end
    end,
    onFinish = function(a1) -- Line: 114; upvalues: u1 (ref)
        u1 = {}
    end,
}
v3[v2.ChatWindowScrollInterval] = {
    name = "ExpChat_ChatWindowScrollInterval",
    type = v1.Interval,
    intervalMetrics = {"averageFPS", "longestFrameTime"},
    canStart = function() -- Line: 123
        return true
    end,
    canFinish = function() -- Line: 126
        return true
    end,
    onStart = function() -- Line: 129
    end,
    onFinish = function() -- Line: 130
    end,
}

return {EventTypes = v1, Events = v2, EventConfig = v3}