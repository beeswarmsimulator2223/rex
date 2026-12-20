-- Script path: game:GetService("CorePackages").Packages._Index.ReactRoblox.ReactRoblox.client.roblox.SingleEventManager
-- Decompile time: 4.32 ms

local Parent_4 = script.Parent.Parent.Parent.Parent
local console = (require(Parent_4.Shared)).console
local u10 = {}
u10.__index = u10

function u10.new(a1) -- Line: 49; upvalues: u10 (val); types: a1: userdata
    return (setmetatable(
        {
            _status = "Disabled",
            _isResuming = false,
            _suspendedEventQueue = {},
            _connections = {},
            _listeners = {},
            _instance = a1,
        },
        u10
    ))
end

function u10.connectEvent(a1, a2, a3) -- Line: 77
    a1:_connect(a2, a1._instance[a2], a3)
end

function u10.connectPropertyChange(a1, a2, a3) -- Line: 81
    local success, err = pcall(a1._instance.GetPropertyChangedSignal, a1._instance, a2)

    if not success then
        error(string.format("Cannot get changed signal on property %q: %s", tostring(a2), err), 0)
    end

    a1:_connect("Change." .. a2, err, a3)
end

function u10:_connect(a2, a3, a4) -- Line: 99
    if a4 ~= nil then
        if self._connections[a2] == nil then
            self._connections[a2] = (a3:Connect(function(...) -- Line: 110; upvalues: self (val), a2 (val)
                if self._status == "Enabled" then
                    self._listeners[a2](self._instance, ...)
                    return
                end

                if self._status == "Suspended" then
                    table.insert(
                        self._suspendedEventQueue,
                        {a2, select("#", ...), ...}
                    )
                end
            end))
        end

        self._listeners[a2] = a4

        return
    end

    if self._connections[a2] ~= nil then
        self._connections[a2]:Disconnect()

        self._connections[a2] = nil
    end

    self._listeners[a2] = nil
end

function u10.suspend(a1) -- Line: 130
    a1._status = "Suspended"
end

function u10.resume(a1) -- Line: 134; upvalues: console (val)
    local _instance, resume, v1, v2, v3, v4, v5, v6

    if a1._isResuming then
        return
    end

    a1._isResuming = true

    for i, j in a1._suspendedEventQueue do
        v3 = a1._listeners[j[1]]
        v4 = j[2]

        if v3 ~= nil then
            v5 = coroutine.create(v3)
            resume = coroutine.resume
            _instance = a1._instance
            v2 = 2 + v4
            v6, v1 = resume(v5, _instance, unpack(j, 3, v2))

            if not v6 then
                console.warn("%s", v1)
            end
        end
    end

    a1._isResuming = false
    a1._status = "Enabled"

    table.clear(a1._suspendedEventQueue)
end

return u10