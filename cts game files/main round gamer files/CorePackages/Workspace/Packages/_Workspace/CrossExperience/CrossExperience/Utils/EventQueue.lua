-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CrossExperience.CrossExperience.Utils.EventQueue
-- Decompile time: 5.56 ms

local CrossExperience = script:FindFirstAncestor("CrossExperience")
require(CrossExperience.Types)

local Logger = require(CrossExperience.Logger)
local u11 = {}
u11.__index = u11

local function getFirstKeyInTable(a1) -- Line: 40
    if a1 then
        for k, v in pairs(a1) do
            return k
        end
    end

    return nil
end

function u11.new(a1) -- Line: 51; upvalues: u11 (val); types: a1: boolean
    local v1 = {queues = {}, requiresEventsInOrder = a1}
    setmetatable(v1, u11)

    return v1
end

function u11:processNextEvent(a2, a3)
    -- Line: 60
    -- upvalues: Logger (val)
    -- types: self: table, a2: string, a3: table?
    local v1
    local v2 = self.queues[a2]

    if not v2 then
        Logger:error("EventQueue: queue not found for origin {} abort processing", a2)
        return
    end

    if v2.nextSequenceNumber == nil then
        local events = v2.events
        v1 = nil

        if events then
            for k, v in pairs(events) do
                v1 = k
                break
            end
        end

        if v1 ~= nil then
            Logger:info("EventQueue: sequence for {} at {}", a2, v1)

            v2.nextSequenceNumber = v1
        end
    end

    v1 = v2.events[v2.nextSequenceNumber]

    if not v1 then
        if a3 then
            Logger:info("EventQueue: delaying processing event {} seq {} expecting {}", a3.event.NOTIFY, a3.params._seq, v2.nextSequenceNumber)
        end

        return
    end

    Logger:info("EventQueue: processing event {} seq {}", v1.event.NOTIFY, v1.params._seq)

    if not a3 then
        Logger:info("EventQueue: event originally delayed {} seq {} ", v1.event.NOTIFY, v1.params._seq)
    end

    v1.callback(v1.params)

    v2.events[v2.nextSequenceNumber] = nil
    v2.nextSequenceNumber = v2.nextSequenceNumber + 1

    self:processNextEvent(a2)
end

function u11.reset(a1) -- Line: 98
    a1.queues = {}
end

function u11.process(a1, a2, a3, a4) -- Line: 102; upvalues: Logger (val); types: a1: table, a4: function?
    if not a3 then
        Logger:error("EventQueue: invalid event {} params missing", a2.NOTIFY)
        return
    end

    local _origin = a3._origin
    local _seq = a3._seq

    if _origin and _seq and a1.requiresEventsInOrder then
        if not a1.queues[_origin] then
            Logger:info("EventQueue: initiating queue {}", _origin)

            a1.queues[_origin] = {events = {}}
        end

        Logger:info("EventQueue: new event {} seq {} current seq {}", a2.NOTIFY, _seq, a1.queues[_origin].nextSequenceNumber)

        local v1 = {event = a2, params = a3, callback = a4}
        a1.queues[_origin].events[_seq] = v1

        a1:processNextEvent(_origin, v1)

        return
    end

    Logger:info("EventQueue: event {} processing immediately", a2.NOTIFY)

    if a4 then
        a4(a3)
    end
end

return u11