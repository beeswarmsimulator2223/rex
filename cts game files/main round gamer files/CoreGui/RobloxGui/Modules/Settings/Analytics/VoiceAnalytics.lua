-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Analytics.VoiceAnalytics
-- Decompile time: 2.76 ms

local Constants = require(script.Parent.Parent.Resources.Constants)
local u7 = {}
u7.__index = u7

function u7.new(a1, a2) -- Line: 6; upvalues: u7 (val)
    local v1 = {_target = "EventIngest", _eventStreamImpl = a1, _context = a2 or "SettingsHub"}
    setmetatable(v1, u7)

    return v1
end

function u7.onToggleMuteAll(a1, a2) -- Line: 17
    if a2 then
        a1:onMuteAll()
        return
    end

    a1:onUnmuteAll()
end

function u7.onToggleMuteSelf(a1, a2) -- Line: 25
    if a2 then
        a1:onMuteSelf()
        return
    end

    a1:onUnmuteSelf()
end

function u7.onToggleMutePlayer(a1, a2, a3) -- Line: 33
    if a3 then
        a1:onMutePlayer(a2)
        return
    end

    a1:onUnmutePlayer(a2)
end

function u7:onMuteSelf() -- Line: 41; upvalues: Constants (val)
    self._eventStreamImpl:setRBXEventStream(
        self._target,
        self._context,
        Constants.VoiceAnalytics.MuteSelf,
        {}
    )
end

function u7:onUnmuteSelf() -- Line: 46; upvalues: Constants (val)
    self._eventStreamImpl:setRBXEventStream(
        self._target,
        self._context,
        Constants.VoiceAnalytics.UnmuteSelf,
        {}
    )
end

function u7:onMuteAll() -- Line: 51; upvalues: Constants (val)
    self._eventStreamImpl:setRBXEventStream(
        self._target,
        self._context,
        Constants.VoiceAnalytics.MuteAll,
        {}
    )
end

function u7:onUnmuteAll() -- Line: 56; upvalues: Constants (val)
    self._eventStreamImpl:setRBXEventStream(
        self._target,
        self._context,
        Constants.VoiceAnalytics.UnmuteAll,
        {}
    )
end

function u7:onMutePlayer(a2) -- Line: 61; upvalues: Constants (val)
    self._eventStreamImpl:setRBXEventStream(
        self._target,
        self._context,
        Constants.VoiceAnalytics.MutePlayer,
        {mutedUserId = a2}
    )
end

function u7:onUnmutePlayer(a2) -- Line: 68; upvalues: Constants (val)
    self._eventStreamImpl:setRBXEventStream(
        self._target,
        self._context,
        Constants.VoiceAnalytics.UnmutePlayer,
        {mutedUserId = a2}
    )
end

return u7