-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsCommon.CoreScriptsCommon.ConnectionUtil
-- Decompile time: 1.73 ms

local u0 = {}
u0.__index = u0

function u0.new() -- Line: 21; upvalues: u0 (val)
    local v1 = setmetatable(
        {},
        u0
    )
    v1.connections = {}

    return v1
end

function u0.connect(a1, a2, a3, a4) -- Line: 27
    if a1.connections[a2] then
        a1.connections[a2]()
    end

    local u14 = a3:Connect(a4)

    a1.connections[a2] = function() -- Line: 33; upvalues: u14 (val)
        u14:Disconnect()
    end
end

function u0.connectManual(a1, a2, a3) -- Line: 38
    if a1.connections[a2] then
        a1.connections[a2]()
    end

    a1.connections[a2] = a3
end

function u0.disconnect(a1, a2) -- Line: 45
    if a1.connections[a2] then
        a1.connections[a2]()

        a1.connections[a2] = nil
    end
end

function u0.disconnectAll(a1) -- Line: 52
    for k, v in pairs(a1.connections) do
        v()
    end

    a1.connections = {}
end

return u0