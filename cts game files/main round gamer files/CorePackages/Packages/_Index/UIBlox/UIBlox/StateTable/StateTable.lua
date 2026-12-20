-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.StateTable.StateTable
-- Decompile time: 5.91 ms

local Parent_2 = script.Parent.Parent
local Cryo = require(Parent_2.Parent.Cryo)
local u7 = {}
u7.__index = u7

local function validateStateTableItem(a1, a2) -- Line: 9
    local v1 = typeof(a1)
    local v2 = true

    if v1 ~= "string" then
        v2 = v1 == "userdata"
    end

    assert(v2, (string.format("%s '%s' must be a string or userdata but is a %s", a2, tostring(a1), v1)))
end

function u7.new(a1, a2, a3, a4) -- Line: 72; upvalues: u7 (val)
    local action, nextState, v1, v2, v3, v4, v5, v6, v7, v8
    assert(typeof(a1) == "string", "name must be a string")
    assert(#a1 > 0, "name must not be an empty string")

    local v9 = typeof(a2)
    local v10 = true

    if v9 ~= "string" then
        v10 = v9 == "userdata"
    end

    assert(v10, (string.format("%s '%s' must be a string or userdata but is a %s", "initialState", tostring(a2), v9)))

    v10 = true

    if a3 ~= nil then
        v10 = typeof(a3) == "table"
    end

    assert(v10, "initialContext must be a table or nil")
    assert(typeof(a4) == "table", "transitionTable must be a table")
    assert(typeof(a4[a2]) == "table", "initialState must be present in transitionTable")

    local u299 = {}
    setmetatable(u299, u7)

    u299.name = a1
    u299.currentState = a2
    u299.currentContext = a3 or {}
    u299.transitionTable = {}
    u299.events = {}

    for k, v in pairs(a4) do
        v1 = typeof(k)
        v2 = true

        if v1 ~= "string" then
            v2 = v1 == "userdata"
        end

        assert(v2, (string.format("%s '%s' must be a string or userdata but is a %s", "state", tostring(k), v1)))

        v3 = string.format("state '%s' must map to a table", (tostring(k)))
        assert(typeof(v) == "table", v3)

        v1 = {}

        for k2, i in pairs(v) do
            v4 = typeof(k2)
            v5 = true

            if v4 ~= "string" then
                v5 = v4 == "userdata"
            end

            assert(v5, (string.format("%s '%s' must be a string or userdata but is a %s", "event", tostring(k2), v4)))

            v6 = string.format("event '%s' must map to a table", (tostring(k2)))
            assert(typeof(i) == "table", v6)

            nextState = i.nextState
            action = i.action

            if nextState ~= nil then
                v6 = typeof(nextState)
                v7 = true

                if v6 ~= "string" then
                    v7 = v6 == "userdata"
                end

                assert(v7, (string.format("%s '%s' must be a string or userdata but is a %s", "nextState", tostring(nextState), v6)))
                assert(v8[nextState] ~= nil, (string.format("nextState '%s' does not exist in transitionTable", (tostring(nextState)))))
            end

            v7 = true

            if action ~= nil then
                v7 = typeof(action) == "function"
            end

            assert(v7, "action must be a function")

            v1[k2] = i

            if u299.events[k2] == nil then
                u299.events[k2] = function(a1) -- Line: 119; upvalues: u299 (val), k2 (val)
                    return u299:handleEvent(k2, a1)
                end
            end
        end

        u299.transitionTable[k] = v1
    end

    local events = u299.events
    local v11 = {
        __index = function(a1, a2) -- Line: 130; upvalues: u299 (val)
            error(string.format("'%s' is not a valid event in StateTable '%s'", tostring(a2), u299.name), 2)
        end,
    }

    setmetatable(events, v11)

    return u299
end

function u7:handleEvent(a2, a3) -- Line: 150; upvalues: Cryo (val)
    local v1 = typeof(a2)
    local v2 = true

    if v1 ~= "string" then
        v2 = v1 == "userdata"
    end

    assert(v2, (string.format("%s '%s' must be a string or userdata but is a %s", "event", tostring(a2), v1)))

    v2 = true

    if a3 ~= nil then
        v2 = typeof(a3) == "table"
    end

    assert(v2, "args must be nil or valid table")

    local currentState = self.currentState
    v2 = self.transitionTable[currentState]

    assert(v2 ~= nil, "no transition events for current state")

    if v2[a2] ~= nil then
        local v3 = v2[a2]
        local v4 = v3.nextState or currentState
        local action = v3.action
        local currentContext = self.currentContext

        if action ~= nil then
            self.currentContext = (Cryo.Dictionary.join(
                self.currentContext,
                action(currentState, v4, a3, self.currentContext) or {}
            ))
        end

        self.currentState = v4

        if self.stateChangeHandler ~= nil then
            self.stateChangeHandler(currentState, v4, currentContext)
        end
    end
end

function u7.onStateChange(a1, a2) -- Line: 191
    local v1 = true

    if a2 ~= nil then
        v1 = typeof(a2) == "function"
    end

    assert(v1, "stateChangeHandler must be nil or a function")

    a1.stateChangeHandler = a2
end

return u7