-- Script path: game:GetService("ReplicatedStorage").LightningBolt.FastSignal.Immediate
-- Decompile time: 39.50 ms

local u0 = {}
u0.__index = u0
local u1 = {}
u1.__index = u1
local u2 = nil

local function RunHandlerInFreeThread(a1, ...) -- Line: 28; upvalues: u2 (ref)
    local v1 = u2
    u2 = nil

    a1(...)

    u2 = v1
end

local function CreateFreeThread() -- Line: 35; upvalues: u2 (ref), RunHandlerInFreeThread (val)
    u2 = coroutine.running()

    while true do
        RunHandlerInFreeThread(coroutine.yield())
    end
end

function u0.new() -- Line: 43; upvalues: u0 (val)
    return (setmetatable(
        {_active = true},
        u0
    ))
end

function u0.Is(a1) -- Line: 50; upvalues: u0 (val)
    local v1 = false

    if typeof(a1) == "table" then
        v1 = (getmetatable(a1)) == u0
    end

    return v1
end

function u0.IsActive(a1) -- Line: 55
    return a1._active == true
end

function u0:Connect(a2) -- Line: 59; upvalues: u1 (val); types: self: table, a2: function
    assert(typeof(a2) == "function", "Must be function")

    if self._active ~= true then
        return (setmetatable(
            {Connected = false},
            u1
        ))
    end

    local _head = self._head
    local v1 = {_signal = self, _handler = a2, _next = _head}

    if _head ~= nil then
        _head._prev = v1
    end

    self._head = v1
    local v2 = {Connected = true, _node = v1}
    local v3 = setmetatable(v2, u1)
    v1._connection = v3

    return v3
end

function u0.Once(a1, a2) -- Line: 102; types: a1: table, a2: function
    assert(typeof(a2) == "function", "Must be function")

    local u11 = nil
    u11 = (a1:Connect(function(...) -- Line: 112; upvalues: u11 (ref), a2 (val)
        u11:Disconnect()
        a2(...)
    end))

    return u11
end

u0.ConnectOnce = u0.Once

function u0.Wait(a1) -- Line: 121
    local u4 = coroutine.running()
    local u5 = nil
    u5 = (a1:Connect(function(...) -- Line: 126; upvalues: u5 (ref), u4 (ref)
        u5:Disconnect()
        coroutine.resume(u4, ...)
    end))

    return (coroutine.yield())
end

function u0.Fire(a1, ...) -- Line: 135; upvalues: u2 (ref), CreateFreeThread (val)
    local _head = a1._head

    while _head ~= nil do
        if _head._connection ~= nil then
            if u2 == nil then
                coroutine.wrap(CreateFreeThread)()
            end

            coroutine.resume(u2, _head._handler, ...)
        end

        _head = _head._next
    end
end

function u0:DisconnectAll() -- Line: 150
    local _connection
    local _head = self._head

    while _head ~= nil do
        _connection = _head._connection

        if _connection ~= nil then
            _connection.Connected = false
            _connection._node = nil
            _head._connection = nil
        end

        _head = _head._next
    end

    self._head = nil
end

function u0.Destroy(a1) -- Line: 167
    if a1._active ~= true then
        return
    end

    a1:DisconnectAll()

    a1._active = false
end

function u1:Disconnect() -- Line: 176
    if self.Connected ~= true then
        return
    end

    self.Connected = false
    local _node = self._node
    local _prev = _node._prev
    local _next = _node._next

    if _next ~= nil then
        _next._prev = _prev
    end

    if _prev == nil then
        _node._signal._head = _next
    else
        _prev._next = _next
    end

    _node._connection = nil
    self._node = nil
end

u1.Destroy = u1.Disconnect

return u0