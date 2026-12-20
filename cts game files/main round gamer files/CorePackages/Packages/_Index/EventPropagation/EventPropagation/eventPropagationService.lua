-- Script path: game:GetService("CorePackages").Packages._Index.EventPropagation.EventPropagation.eventPropagationService
-- Decompile time: 9.31 ms

local Parent_2 = script.Parent.Parent
local FocusNavigationUtils = require(Parent_2.FocusNavigationUtils)
local getAncestors = FocusNavigationUtils.getAncestors
local mockableWarn = FocusNavigationUtils.mockableWarn
local eventPropagationEvent = require(script.Parent.eventPropagationEvent)
local __DEBUG_EVENT_PROPAGATION__ = _G.__DEBUG_EVENT_PROPAGATION__

local function describeFunction(a1) -- Line: 113; types: a1: function
    return table.concat(table.pack(debug.info(a1, "sln")), " ")
end

local function getEventsFromRegistry(a1, a2) -- Line: 117; types: a1: table, a2: userdata
    return a1[a2]
end

local function getEventPhasesFromRegistry(a1, a2, a3) -- Line: 121; types: a1: table, a2: userdata, a3: string
    local v1 = a1[a2]

    if v1 then
        return v1[a3]
    end

    return nil
end

local function getEventHandler(a1, a2, a3, a4) -- Line: 130; types: a1: table, a2: userdata, a3: string
    local v1 = a1[a2]
    local v2 = if not v1 then nil else v1[a3]

    if v2 ~= nil then
        return v2[a4]
    end

    return nil
end

local u19 = {}
u19.__index = u19

function u19:registerEventHandler(a2, a3, a4, a5)
    -- Line: 143
    -- upvalues: __DEBUG_EVENT_PROPAGATION__ (val), mockableWarn (val), describeFunction (val)
    -- types: self: table, a2: userdata, a3: string, a4: function
    if __DEBUG_EVENT_PROPAGATION__ then
        print("+++ register handler", a3, tostring(a2), a5 or "Bubble")
    end

    local v1 = a5 or "Bubble"
    local eventHandlerRegistry = self.eventHandlerRegistry
    local v2 = self.eventHandlerRegistry[a2] or {}
    eventHandlerRegistry[a2] = v2
    local v3 = self.eventHandlerRegistry[a2]
    v2 = self.eventHandlerRegistry[a2][a3] or {}
    v3[a3] = v2

    if _G.__DEV__ then
        v3 = self.eventHandlerRegistry[a2][a3][v1]

        if v3 then
            mockableWarn(string.format("New handler bound to the %s phase of '%s' will override an existing handler:\n\tprevious handler: %s\n\t     new handler: %s", v1, a3, table.concat(table.pack(debug.info(a4, "sln")), " "), describeFunction(v3)))
        end
    end

    self.eventHandlerRegistry[a2][a3][v1] = a4
end

function u19.registerEventHandlers(a1, a2, a3) -- Line: 174; types: a1: table, a2: userdata, a3: table
    local handler, phase

    if not a1.eventHandlerRegistry[a2] then
        a1.eventHandlerRegistry[a2] = {}
    end

    for i, j in a3 do
        handler = j.handler
        phase = j.phase

        a1:registerEventHandler(a2, i, handler, phase)
    end
end

function u19.deregisterEventHandlers(a1, a2, a3) -- Line: 183; types: a1: table, a2: userdata, a3: table
    local handler, phase

    if not a1.eventHandlerRegistry[a2] then
        return
    end

    for i, j in a3 do
        handler = j.handler
        phase = j.phase

        a1:deregisterEventHandler(a2, i, handler, phase)
    end
end

function u19:deregisterEventHandler(a2, a3, a4, a5)
    -- Line: 192
    -- upvalues: __DEBUG_EVENT_PROPAGATION__ (val), mockableWarn (val)
    -- types: self: table, a2: userdata, a3: string, a4: function
    if __DEBUG_EVENT_PROPAGATION__ then
        print("--- deregister handler", a3, tostring(a2), a5 or "Bubble")
    end

    local v1 = a5 or "Bubble"
    local v2 = self.eventHandlerRegistry[a2]
    local v3 = if not v2 then nil else v2[a3]

    if v3 and v3[v1] then
        if _G.__DEV__ then
            local v4 = v3[v1]

            if v4 ~= a4 then
                local format = string.format
                local v5 = if type(v4) ~= "function" then
                    tostring(v4)
                else
                    table.concat(table.pack(debug.info(v4, "sln")), " ")

                mockableWarn(format("Deregistering non-matching event handler bound to the %s phase of '%s':\n\tprevious handler: %s\n\t     new handler: %s", v1, a3, if type(a4) ~= "function" then tostring(a4) else table.concat(table.pack(debug.info(a4, "sln")), " "), v5))
            end
        end

        v3[v1] = nil

        return
    end

    if _G.__DEV__ then
        mockableWarn(string.format("Cannot deregister unregistered event handler bound to the %s phase of '%s'", v1, a3))
    end
end

function u19.getRegisteredEventHandlers(a1, a2) -- Line: 233; types: a1: table, a2: userdata
    local v1
    local v2 = a1.eventHandlerRegistry[a2]

    if not v2 then
        return nil
    end

    local v3 = {}
    local v4 = nil
    local v5 = nil

    for i, j in v2, v4, v5 do
        v1 = next(j) ~= nil
        v3[i] = v1
    end

    return v3
end

function u19.propagateEvent(a1, a2, a3, a4, a5)
    -- Line: 247
    -- upvalues: eventPropagationEvent (val), getAncestors (val), __DEBUG_EVENT_PROPAGATION__ (val)
    -- types: a1: table, a2: userdata, a3: string, a5: table?
    local Bubble, Capture, cancelled, cancelled_2, cancelled_3, v1, v2, v3, v4
    local v5 = a5 or {}
    local u109 = v5.synthetic or false
    local v6 = v5.silent or false

    local function runEventHandler(a1_2, a2_2)
        -- Line: 257
        -- upvalues: a1 (val), a3 (val), eventPropagationEvent (upval), a2 (val), u109 (val), a4 (val)
        -- types: a1_2: userdata
        local v1
        local v2 = a1.eventHandlerRegistry[a1_2]
        local v3 = if not v2 then nil else v2[a3]

        if not (if v3 == nil then nil else v3[a2_2]) then
            return false
        end

        local v4 = eventPropagationEvent.new(a2, a1_2, a3, a2_2, u109, a4)
        v1(v4)

        return v4.cancelled
    end

    local v7 = if not v6 then getAncestors(a2) else {a2}

    if __DEBUG_EVENT_PROPAGATION__ then
        print(">>> capture event", a3, "for", (tostring(a2)))
    end

    for i = #v7, 1, -1 do
        v1 = v7[i]
        v4 = a1.eventHandlerRegistry[v1]
        v3 = if not v4 then nil else v4[a3]
        Capture = if v3 == nil then nil else v3.Capture

        if not Capture then
            cancelled = false
        else
            v2 = eventPropagationEvent.new(a2, v1, a3, "Capture", u109, a4)
            Capture(v2)

            cancelled = v2.cancelled
        end

        if cancelled then
            return
        end
    end

    v1 = a1.eventHandlerRegistry[a2]
    local v8 = if not v1 then nil else v1[a3]
    local Target = if v8 == nil then nil else v8.Target

    if not Target then
        cancelled_2 = false
    else
        local v9 = eventPropagationEvent.new(a2, a2, a3, "Target", u109, a4)
        Target(v9)

        cancelled_2 = v9.cancelled
    end

    if cancelled_2 then
        return
    end

    if __DEBUG_EVENT_PROPAGATION__ then
        print("<<< bubble event", a3, "from", (tostring(a2)))
    end

    local v10 = #v7

    for j = 1, v10 do
        v1 = v7[j]
        v4 = a1.eventHandlerRegistry[v1]
        v3 = if not v4 then nil else v4[a3]
        Bubble = if v3 == nil then nil else v3.Bubble

        if not Bubble then
            cancelled_3 = false
        else
            v2 = eventPropagationEvent.new(a2, v1, a3, "Bubble", u109, a4)
            Bubble(v2)

            cancelled_3 = v2.cancelled
        end

        if cancelled_3 then
            return
        end
    end
end

function u19.new() -- Line: 304; upvalues: u19 (val)
    local v1 = {
        eventHandlerRegistry = setmetatable(
            {},
            {__mode = "k"}
        ),
    }
    setmetatable(v1, u19)

    return v1
end

return u19