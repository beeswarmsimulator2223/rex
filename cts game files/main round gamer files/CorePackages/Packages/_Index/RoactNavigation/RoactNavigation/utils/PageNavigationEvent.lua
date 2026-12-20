-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.utils.PageNavigationEvent
-- Decompile time: 1.32 ms

local invariant = require(script.Parent.invariant)
local u5 = {}
u5.__index = u5

function u5.new(a1, a2) -- Line: 6; upvalues: invariant (val), u5 (val)
    invariant(type(a1) == "string", "pageName should be string")
    invariant(typeof(a2) == "userdata", "event should be RoactNavigation.Event")

    local v1 = {event = a2, pageName = a1}
    setmetatable(v1, u5)

    return v1
end

function u5.isPageNavigationEvent(a1) -- Line: 19; upvalues: u5 (val)
    return getmetatable(a1).__index == u5
end

function u5.__tostring(a1) -- Line: 23
    return string.format("%-15s - %s", tostring(a1.event), a1.pageName)
end

function u5.equalTo(a1, a2) -- Line: 27; upvalues: invariant (val), u5 (val)
    invariant(u5.isPageNavigationEvent(a2), "should be PageNavigationEvent")

    local v1 = false

    if a1.pageName == a2.pageName then
        v1 = a1.event == a2.event
    end

    return v1
end

return u5