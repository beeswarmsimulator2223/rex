-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Analytics.ShareGameAnalytics
-- Decompile time: 2.42 ms

local u0 = {}
u0.__index = u0
u0.ButtonName = {LuaChatInputBar = "luaChatInputBar", LuaGameDetails = "luaGameDetails"}
u0.EventName = {InviteSent = "inputShareGameInviteSent", EntryPoint = "inputShareGameEntryPoint"}
local v1 = {}
local v2 = {}
v2[u0.ButtonName.LuaChatInputBar] = (game:DefineFastString("LuaShareGameLuaChatInputBarEntryCounter", "LuaShareGameLuaChatInputBarEntryCounter"))
v2[u0.ButtonName.LuaGameDetails] = (game:DefineFastString("LuaShareGameLuaGameDetailsEntryCounter", "LuaShareGameLuaGameDetailsEntryCounter"))
v1.EntryPoint = v2
v2 = {}
v2[u0.ButtonName.LuaChatInputBar] = (game:DefineFastString("LuaShareGameLuaChatInputBarInviteCounter", "LuaShareGameLuaChatInputBarInviteCounter"))
v2[u0.ButtonName.LuaGameDetails] = (game:DefineFastString("LuaShareGameLuaGameDetailsInviteCounter", "LuaShareGameLuaGameDetailsInviteCounter"))
v1.InviteSent = v2
u0.DiagCounters = v1

function u0.new(a1, a2, a3) -- Line: 38; upvalues: u0 (val)
    assert(a1, "EventStream implementation not found.")
    assert(a2, "Diag implementation not found.")
    assert(a3, "ButtonName not found.")

    return (setmetatable(
        {_eventStreamImpl = a1, _diagImpl = a2, _buttonName = a3},
        u0
    ))
end

function u0.onActivatedInviteSent(a1, a2, a3, a4, a5, a6) -- Line: 50; upvalues: u0 (val)
    local v1 = a1:_getButtonName()
    local InviteSent = u0.EventName.InviteSent
    local v2 = table.concat(a6, ",")
    local v3 = {
        btn = v1,
        placeId = tostring(a2),
        gameId = tostring(a3),
        senderId = a4,
        conversationId = tostring(a5),
        participants = v2,
    }

    a1:_getEventStream():setRBXEventStream("touch", InviteSent, v3)

    local v4 = u0.DiagCounters.InviteSent[a1:_getButtonName()]

    if v4 then
        a1:_getDiag():reportCounter(v4, 1)
    end
end

function u0.inputShareGameEntryPoint(a1, a2, a3) -- Line: 71; upvalues: u0 (val)
    local v1 = a1:_getButtonName()
    local EntryPoint = u0.EventName.EntryPoint
    local v2 = {btn = v1, placeId = a2 and tostring(a2), gameId = a3 and tostring(a3)}

    a1:_getEventStream():setRBXEventStream("touch", EntryPoint, v2)

    local v3 = u0.DiagCounters.EntryPoint[a1:_getButtonName()]

    if v3 then
        a1:_getDiag():reportCounter(v3, 1)
    end
end

function u0:_getEventStream() -- Line: 89
    return self._eventStreamImpl
end

function u0:_getDiag() -- Line: 93
    return self._diagImpl
end

function u0:_getButtonName() -- Line: 97
    return self._buttonName
end

return u0