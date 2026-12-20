-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Reducers.LuauHeap
-- Decompile time: 1.87 ms

local Immutable = require(script.Parent.Parent.Immutable)
local Actions = script.Parent.Parent.Actions
local SetLuauHeapState = require(Actions.SetLuauHeapState)
local SetLuauHeapProfileTarget = require(Actions.SetLuauHeapProfileTarget)
local SetLuauHeapActiveSnapshot = require(Actions.SetLuauHeapActiveSnapshot)
local SetLuauHeapCompareSnapshot = require(Actions.SetLuauHeapCompareSnapshot)

require(script.Parent.Parent.Components.LuauHeap.LuauHeapTypes)

local u30 = {
    isClientView = true,
    client = {active = 0, compare = 0, snapshots = {}},
    server = {active = 0, compare = 0, snapshots = {}},
}

return function(a1, a2)
    -- Line: 33
    -- upvalues: u30 (val), SetLuauHeapState (val), Immutable (val), SetLuauHeapProfileTarget (val)
    -- upvalues: SetLuauHeapActiveSnapshot (val), SetLuauHeapCompareSnapshot (val)
    -- types: a1: table?, a2: table
    local v1
    local v2 = a1 or u30

    if a2.type == SetLuauHeapState.name then
        return (Immutable.JoinDictionaries(
            v2,
            if not a2.isClientState then
                {server = a2.sessionState}
            else
                {client = a2.sessionState}
        ))
    end

    if a2.type == SetLuauHeapProfileTarget.name then
        return Immutable.JoinDictionaries(
            v2,
            {isClientView = a2.isClientView}
        )
    end

    if a2.type == SetLuauHeapActiveSnapshot.name then
        if v2.isClientView then
            v1 = table.clone(v2.client)
            v1.active = a2.active

            return Immutable.JoinDictionaries(
                v2,
                {client = v1}
            )
        end

        v1 = table.clone(v2.server)
        v1.active = a2.active

        return Immutable.JoinDictionaries(
            v2,
            {server = v1}
        )
    end

    if a2.type ~= SetLuauHeapCompareSnapshot.name then
        return v2
    end

    if v2.isClientView then
        v1 = table.clone(v2.client)
        v1.compare = a2.compare

        return Immutable.JoinDictionaries(
            v2,
            {client = v1}
        )
    end

    v1 = table.clone(v2.server)
    v1.compare = a2.compare

    return Immutable.JoinDictionaries(
        v2,
        {server = v1}
    )
end