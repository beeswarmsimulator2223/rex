-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.createHistoryReplayReporter
-- Decompile time: 1.60 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local ExpChatShared = require(Parent.ExpChatShared)

return function(a1) -- Line: 14; upvalues: ExpChatShared (val); types: a1: table?
    local clock, report
    local getHistoricalCount = a1

    if getHistoricalCount then
        getHistoricalCount = a1.getHistoricalCount
    end

    if not a1 then
        clock = os.clock
    else
        clock = a1.clock

        if not clock then
            clock = os.clock
        end
    end

    if not a1 then
        report = ExpChatShared.Analytics.reportHistoryReplayed
    else
        report = a1.report

        if not report then
            report = ExpChatShared.Analytics.reportHistoryReplayed
        end
    end

    local u16 = clock()
    local u17 = 0

    return function(a1)
        -- Line: 21
        -- upvalues: u17 (ref), report (val), getHistoricalCount (val), clock (val), u16 (val)
        -- types: a1: number
        u17 = u17 + a1
        local v1 = if not getHistoricalCount then 0 else getHistoricalCount()
        local v2 = ((clock()) - u16) * 1000

        report(u17, v1, (math.round(v2)))
    end
end