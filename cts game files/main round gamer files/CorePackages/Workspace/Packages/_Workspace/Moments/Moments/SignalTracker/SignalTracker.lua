-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.SignalTracker.SignalTracker
-- Decompile time: 2.80 ms

local u0 = {
    View = {ids = "signal_view_item_ids", values = "signal_view_duration_seconds"},
    AddReaction = {ids = "signal_add_reaction_item_ids", values = "signal_add_reaction_values"},
    RemoveReaction = {ids = "signal_remove_reaction_item_ids", values = "signal_remove_reaction_values"},
    AddFollow = {ids = "signal_add_follow_item_ids"},
    RemoveFollow = {ids = "signal_remove_follow_item_ids"},
    Share = {ids = "signal_share_item_ids"},
    Report = {ids = "signal_report_item_ids"},
    Join = {ids = "signal_join_item_ids"},
}
local u9 = {}
u9.__index = u9

function u9.recordSignal(a1, a2, a3, a4)
    -- Line: 43
    -- upvalues: u0 (val)
    -- types: a1: table, a2: string, a3: string, a4: string?
    local v1 = u0[a3]

    if v1 == nil then
        return
    end

    local _payload = a1._payload
    local _counts = a1._counts
    local ids = v1.ids
    local v2 = _payload[ids]

    if not v2 then
        _payload[ids] = {}
    end

    local values = v1.values
    local v3 = if not values then nil else _payload[values]

    if values and not v3 then
        _payload[values] = {}
    end

    local v4 = _counts[ids] or 0

    if not (v4 >= 25) then
        _counts[ids] = v4 + 1
        a1._totalCount = a1._totalCount + 1
    else
        table.remove(v2, 1)

        if v3 then
            table.remove(v3, 1)
        end
    end

    table.insert(v2, a2)

    if v3 then
        table.insert(v3, a4 or "")
    end
end

function u9.getSignalsPayload(a1) -- Line: 84; types: a1: table
    if a1._totalCount == 0 then
        return nil
    end

    return a1._payload
end

function u9.getSignalCount(a1) -- Line: 92; types: a1: table
    return a1._totalCount
end

return function() -- Line: 34; upvalues: u9 (val)
    return (setmetatable(
        {_totalCount = 0, _payload = {}, _counts = {}},
        u9
    ))
end