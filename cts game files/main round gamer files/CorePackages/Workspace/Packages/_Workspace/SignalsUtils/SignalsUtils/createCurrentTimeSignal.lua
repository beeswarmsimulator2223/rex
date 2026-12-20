-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SignalsUtils.SignalsUtils.createCurrentTimeSignal
-- Decompile time: 3.13 ms

local RunService = game:GetService("RunService")
local Parent = (script:FindFirstAncestor("SignalsUtils")).Parent
local Signals = require(Parent.Signals)
local u17 = setmetatable(
    {},
    {__mode = "v"}
)
local u18 = nil

local function maybeDisconnect() -- Line: 18; upvalues: u17 (val), u18 (ref)
    if next(u17) == nil and u18 then
        u18:Disconnect()

        u18 = nil
    end
end

local function onHeartbeat() -- Line: 25; upvalues: u17 (val), u18 (ref)
    if next(u17) == nil and u18 then
        u18:Disconnect()

        u18 = nil
    end

    if not u18 then
        return
    end

    local v1 = os.clock()

    for i, j in u17 do
        if i <= v1 - j.lastTick then
            j.lastTick = v1
            j.setter(DateTime.now().UnixTimestamp)
        end
    end
end

local function ensureConnection() -- Line: 40; upvalues: u18 (ref), RunService (val), onHeartbeat (val)
    if not u18 then
        u18 = RunService.Heartbeat:Connect(onHeartbeat)
    end
end

return function(a1)
    -- Line: 46
    -- upvalues: u17 (val), Signals (val), u18 (ref), RunService (val), onHeartbeat (val)
    -- types: a1: number?
    local v1 = a1 or 30

    if not u17[v1] then
        local v2, v3 = Signals.createSignal(DateTime.now().UnixTimestamp)
        u17[v1] = {getter = v2, setter = v3, lastTick = os.clock()}

        if not u18 then
            u18 = RunService.Heartbeat:Connect(onHeartbeat)
        end
    end

    local u24 = u17[v1]

    return function(a1) -- Line: 63; upvalues: u24 (val)
        return u24.getter(a1)
    end
end