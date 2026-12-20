-- Script path: game:GetService("ReplicatedStorage").PlaneCockpit.flightdeck
-- Decompile time: 9.40 ms

local u0 = {}
local BindableEvent = Instance.new("BindableEvent")
u0.changed = BindableEvent.Event
u0.now = nil
local u6 = {}

function u0.attach(a1, a2) -- Line: 10; upvalues: u6 (ref), u0 (val), BindableEvent (val)
    u6 = a2 or {}
    u0.now = {vehicle = a1}

    BindableEvent:Fire(u0.now)

    return u0.now
end

function u0.detach(a1) -- Line: 20; upvalues: u0 (val), u6 (ref), BindableEvent (val)
    local now = u0.now

    if not now then
        return
    end

    if a1 ~= nil and now.vehicle ~= a1 then
        return
    end

    u0.now = nil
    u6 = {}

    BindableEvent:Fire(nil)
end

function u0.flaps(a1) -- Line: 31; upvalues: u0 (val), u6 (ref)
    if u0.now and u6.flaps then
        u6.flaps(a1)
    end
end

function u0.park() -- Line: 37; upvalues: u0 (val), u6 (ref)
    if u0.now and u6.park then
        u6.park()
    end
end

function u0.dump() -- Line: 43; upvalues: u0 (val), u6 (ref)
    if u0.now and u6.dump then
        u6.dump()
    end
end

function u0.engine() -- Line: 49; upvalues: u0 (val)
    if u0.now and _G.enginetoggle then
        _G.enginetoggle()
    end
end

return u0