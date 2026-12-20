-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.utils.TrackNavigationEvents
-- Decompile time: 2.72 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local React = require(Parent.React)
local ReactRoblox = require(Parent.Dev.ReactRoblox)
local NavigationEvents = require(Parent_2.views.NavigationEvents)
local Events = require(Parent_2.Events)
local invariant = require(script.Parent.invariant)
local PageNavigationEvent = require(script.Parent.PageNavigationEvent)
local u32 = {}
u32.__index = u32

function u32.new() -- Line: 16; upvalues: u32 (val)
    local v1 = {navigationEvents = {}}
    setmetatable(v1, u32)

    return v1
end

function u32.getNavigationEvents(a1) -- Line: 26
    return a1.navigationEvents
end

function u32.printNavigationEvents(a1) -- Line: 30
    print("Total Events: ", #a1.navigationEvents)

    for i, j in a1.navigationEvents do
        print(j)
    end
end

function u32.waitForNumberEventsMaxWaitTime(a1, a2, a3) -- Line: 37; upvalues: ReactRoblox (val)
    local u3 = 0

    while #a1.navigationEvents < a2 do
        if not (u3 <= a3) then
            break
        end

        ReactRoblox.act(function() -- Line: 40; upvalues: u3 (ref)
            u3 = u3 + task.wait()
        end)
    end
end

function u32.resetNavigationEvents(a1) -- Line: 46
    a1.navigationEvents = {}
end

local u38 = {
    onWillFocus = Events.WillFocus,
    onDidFocus = Events.DidFocus,
    onWillBlur = Events.WillBlur,
    onDidBlur = Events.DidBlur,
}

function u32.createNavigationAdapter(a1, a2)
    -- Line: 57
    -- upvalues: u38 (val), PageNavigationEvent (val), React (val), NavigationEvents (val)
    local v1 = {}

    for i, j in u38 do
        v1[i] = function() -- Line: 60; upvalues: PageNavigationEvent (upval), a2 (val), j (val), a1 (val)
            PageNavigationEvent.new(a2, j)
            table.insert(a1.navigationEvents, (PageNavigationEvent.new(a2, j)))
        end
    end

    return React.createElement(NavigationEvents, v1)
end

function u32:equalTo(a2) -- Line: 69; upvalues: invariant (val)
    invariant(type(a2) == "table", "should be a list")

    local v1 = #self.navigationEvents

    if v1 ~= #a2 then
        return false, "different amount of events"
    end

    for i = 1, v1 do
        if not self.navigationEvents[i]:equalTo(a2[i]) then
            return false, ("events at position %d do not match"):format(i)
        end
    end

    return true
end

function u32.expect(a1, a2) -- Line: 86; upvalues: Array (val)
    local v1, v2 = a1:equalTo(a2)

    if not v1 then
        local v3 = "{}"
        local v4 = "{}"

        if #a1.navigationEvents > 0 then
            v3 = ("{\n  %s,\n}"):format((table.concat(Array.map(a1.navigationEvents, tostring), ",\n  ")))
        end

        if #a2 > 0 then
            v4 = ("{\n  %s,\n}"):format((table.concat(Array.map(a2, tostring), ",\n  ")))
        end

        error(("%s\nGot events: %s\n\nExpected events: %s"):format(v2, v3, v4))
    end
end

return u32