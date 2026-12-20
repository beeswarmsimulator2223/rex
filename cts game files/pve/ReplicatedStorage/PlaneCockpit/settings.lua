-- Script path: game:GetService("ReplicatedStorage").PlaneCockpit.settings
-- Decompile time: 3.72 ms

local u0 = {
    SCHEMA = {
        ui = {default = 1, min = 0, max = 1, step = 0.05},
        hudcontrols = {default = 1, min = 0, max = 1, step = 1},
        uiscale = {default = 1, min = 0.5, max = 2, step = 0.05},
    },
    HUD = {"flight", "hotbar"},
}

for i, v in ipairs(u0.HUD) do
    u0.SCHEMA[(("hud_%*"):format(v))] = {default = 1, min = 0.5, max = 1.5, step = 0.05}
    u0.SCHEMA[(("hud_%*_on"):format(v))] = {default = 1, min = 0, max = 1, step = 1}
end

local u20 = {}
local u21 = nil
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent_2 = Instance.new("BindableEvent")
u0.changed = BindableEvent.Event
u0.onloaded = BindableEvent_2.Event
u0.loaded = true

function u0.clean(a1, a2) -- Line: 28; upvalues: u0 (val)
    local v1 = u0.SCHEMA[a1]
    local v2 = tonumber(a2)

    if v1 and v2 and v2 == v2 then
        return (math.clamp(v2, v1.min, v1.max))
    end

    return nil
end

function u0.saved(a1) -- Line: 39; upvalues: u20 (val), u0 (val)
    local v1 = u20[a1]

    if v1 ~= nil then
        return v1
    end

    v1 = u0.SCHEMA[a1]

    return v1 and v1.default
end

function u0.get(a1) -- Line: 51; upvalues: u21 (ref), u0 (val)
    local v1 = u21 and u21[a1]

    if v1 ~= nil then
        return v1
    end

    return u0.saved(a1)
end

function u0.hold(a1) -- Line: 61; upvalues: u21 (ref)
    u21 = a1
end

function u0.volume(a1) -- Line: 65; upvalues: u0 (val)
    return u0.get(a1) or 1
end

function u0.set(a1, a2) -- Line: 69; upvalues: u0 (val), u20 (val), BindableEvent (val)
    local v1 = u0.clean(a1, a2)

    if v1 ~= nil and u20[a1] ~= v1 then
        u20[a1] = v1
        BindableEvent:Fire(a1, v1)
    end
end

function u0.reset(a1) -- Line: 78; upvalues: u20 (val), BindableEvent (val), u0 (val)
    local v1
    local _ipairs = ipairs

    for i, v in _ipairs(
        a1 or {}
    ) do
        u20[v] = nil
        v1 = u0.get(v)

        BindableEvent:Fire(v, v1)
    end
end

function u0.load() -- Line: 85; upvalues: u0 (val)
    return u0
end

return u0