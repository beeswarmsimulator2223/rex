-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.CircularBuffer
-- Decompile time: 4.28 ms

local GetFFlagVoiceDebugConsoleV2 = require(script.Parent.Components.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
local u7 = {}
u7.__index = u7

function u7.new(a1) -- Line: 7; upvalues: u7 (val)
    assert(a1, "Cannot initialize CircularBuffer with nil")
    assert(a1 > 0, "Cannot initialize CircularBuffer to size < 1")

    local v1 = {}
    setmetatable(v1, u7)

    v1._data = {}
    v1._backIndex = 0
    v1._maxSize = a1

    return v1
end

function u7.reset(a1) -- Line: 21
    a1._data = {}
    a1._backIndex = 0
end

function u7.getSize(a1) -- Line: 26
    return #a1._data
end

function u7.getMaxSize(a1) -- Line: 30
    return a1._maxSize
end

function u7.setSize(a1, a2) -- Line: 34
    local v1
    assert(a2, "Cannot set CircularBuffer with nil")
    assert(a2 > 0, "Cannot set CircularBuffer to size < 1")

    if a2 == a1._maxSize then
        return
    end

    local v2 = a1:iterator()
    local v3 = v2:next()
    local v4 = {}
    local v5 = 0
    local v6 = a2

    while v3 do
        if not (v5 < v6) then
            break
        end

        v1 = v5 + 1
        v4[v1] = {entry = v3}

        if v4[v5] then
            v4[v5]._next = v4[v1]
        end

        v5 = v1
        v3 = v2:next()
    end

    v7._data = v4
    v7._backIndex = v5
    v7._maxSize = v6
end

function u7:getFrontIndex() -- Line: 65
    local v1 = self._backIndex + 1

    if not self._data[v1] then
        return 1
    end

    return v1
end

function u7.front(a1) -- Line: 73
    local v1 = a1:getFrontIndex()

    if a1._data[v1] then
        return a1._data[v1].entry
    end

    return nil
end

function u7.back(a1) -- Line: 81
    if a1._data[a1._backIndex] then
        return a1._data[a1._backIndex].entry
    end

    return nil
end

function u7:iterator() -- Line: 88
    return {
        data = self._data[self:getFrontIndex()],
        next = function(self) -- Line: 93
            local data = self.data

            if data then
                self.data = self.data._next
            end

            return data and data.entry
        end,
    }
end

function u7.getData(a1) -- Line: 105
    return a1._data
end

if GetFFlagVoiceDebugConsoleV2() then
    function u7.clone(a1) -- Line: 114; upvalues: u7 (val)
        local v1
        local v2 = u7.new(a1._maxSize)
        local v3 = {}

        for i, j in a1._data do
            v1 = {entry = j.entry}
            v3[i] = v1
        end

        for k, n in a1._data do
            if n._next then
                v1 = k % a1._maxSize + 1
                v3[k]._next = v3[v1]
            end
        end

        v2._data = v3
        v2._backIndex = a1._backIndex

        return v2
    end
end

function u7.at(a1, a2) -- Line: 132
    assert(a2, "Cannot index CircularBuffer with nil")

    local v1 = (a1:getFrontIndex() + a2 - 2) % a1._maxSize + 1

    if a1._data[v1] then
        return a1._data[v1].entry
    end

    return nil
end

function u7.reverseAt(a1, a2) -- Line: 143
    local v1 = (a1._backIndex - a2) % a1._maxSize + 1

    if a1._data[v1] then
        return a1._data[v1].entry
    end

    return nil
end

function u7.push_back(a1, a2) -- Line: 154
    local _backIndex = a1._backIndex
    local v1 = a1._backIndex + 1

    if a1._maxSize < v1 then
        v1 = 1
    end

    local v2 = a1._data[v1]
    a1._data[v1] = {entry = a2}

    if _backIndex > 0 then
        local v3 = a1._data[_backIndex]
        v3._next = a1._data[v1]

        if v2 then
            v2._next = nil
        end
    end

    a1._backIndex = v1

    return v2 and v2.entry
end

return u7