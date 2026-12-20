-- Script path: game:GetService("ReplicatedStorage").CC
-- Decompile time: 20.80 ms

local v1
local u0 = {
    _debug = false,
    connections = {},
    returnRef = {
        "Invalid arguments",
        "Connection exists",
        "Connection made",
        "Connection terminated",
        "Invalid dir",
        "Invalid connection",
        "No connections in dir",
        "Terminated dir connections",
    },
}

function doesDirExist(a1) -- Line: 18; upvalues: u0 (val)
    if u0.connections[a1] ~= nil then
        return true
    end

    return false
end

function doesConnectionExist(a1, a2) -- Line: 22; upvalues: u0 (val)
    if doesDirExist(a1) and u0.connections[a1][a2] ~= nil then
        return true
    end

    return false
end

function doesDirHaveConnections(a1) -- Line: 26; upvalues: u0 (val)
    local v1 = false
    local v2 = 0

    for k, v in pairs(not (typeof(a1) ~= "table") and a1 or u0.connections[a1]) do
        if v ~= nil then
            v1 = true
            v2 = v2 + 1
        end
    end

    return v1, v1 and v2 or nil
end

function u0.NewConnection(a1, a2, a3, a4, a5, a6, a7, a8, a9) -- Line: 43; upvalues: u0 (val)
    local v1

    if a2 and a3 and a4 then
        if doesConnectionExist(a2, a3) then
            v1 = a6 and u0.returnRef[2] or 2

            if u0._debug then
                warn(v1, a2, a3)
            end

            a4:Disconnect()

            return v1
        end

        if u0.connections[a2] == nil and a5 then
            u0.connections[a2] = {}
            return u0:NewConnection(a2, a3, a4, a5, a6, a7)
        end

        if u0.connections[a2] ~= nil and not doesDirHaveConnections(u0.connections[a2]) then
            u0.connections[a2][a3] = a4

            if a8 then
                return u0.connections[a2][a3]
            end

            v1 = a6 and u0.returnRef[3] or 3

            if u0._debug then
                warn(v1)
            end

            return a7 and u0.connections[a2] or v1
        end

        if u0.connections[a2] == nil then
            return
        end

        u0.connections[a2][a3] = a4

        if a8 then
            return u0.connections[a2][a3]
        end

        v1 = a6 and u0.returnRef[3] or 3

        if u0._debug then
            warn(v1)
        end

        return a7 and u0.connections[a2] or v1
    end

    v1 = a6 and u0.returnRef[1] or 1

    if u0._debug then
        warn(v1)
    end

    return v1
end

function u0.TerminateDirConnections(a1, a2, a3) -- Line: 101; upvalues: u0 (val)
    local v1, v2

    if not doesDirExist(a2) then
        v1 = a3 and u0.returnRef[5] or 5

        if u0._debug then
            warn(v1)
        end

        return v1
    end

    if not doesDirHaveConnections(a2) then
        v1 = a3 and u0.returnRef[7] or 7

        if u0._debug then
            warn(v1)
        end

        return v1
    end

    for k, v in pairs(u0.connections[a2]) do
        if v ~= nil then
            v:Disconnect()
        end

        v2 = u0.connections[v3]
        v2[k] = nil
    end

    v1 = a3 and u0.returnRef[8] or 8

    if u0._debug then
        warn(v1)
    end

    return v1
end

function u0.TerminateConnection(a1, a2, a3, a4, a5) -- Line: 140; upvalues: u0 (val)
    local v1

    if doesConnectionExist(a2, a3) and doesDirHaveConnections(a2) then
        u0.connections[a2][a3]:Disconnect()

        v1 = u0.connections[a2]
        v1[a3] = nil

        if a4 then
            u0.connections[a2] = nil
        end

        v1 = a5 and u0.returnRef[4] or 4

        if u0._debug then
            warn(v1)
        end

        return v1
    end

    if not doesDirExist(a2) then
        v1 = a5 and u0.returnRef[5] or 5

        if u0._debug then
            warn(v1)
        end

        return v1
    end

    if not doesConnectionExist(a2, a3) then
        v1 = a5 and u0.returnRef[6] or 6

        if u0._debug then
            warn(v1)
        end

        return v1
    end

    if doesDirHaveConnections(a2) then
        return
    end

    v1 = a5 and u0.returnRef[7] or 7

    if u0._debug then
        warn(v1)
    end

    return v1
end

function u0.UpdateConnection(a1, a2, a3, a4, a5, a6) -- Line: 184; upvalues: u0 (val)
    if doesConnectionExist(a2, a3) and doesDirHaveConnections(a2) then
        u0:TerminateConnection(a2, a3, false)
        return u0:NewConnection(a2, a3, a4, false, a5, a6)
    end
end

return u0