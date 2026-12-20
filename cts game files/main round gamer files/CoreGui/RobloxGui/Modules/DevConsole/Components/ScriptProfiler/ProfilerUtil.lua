-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.ScriptProfiler.ProfilerUtil
-- Decompile time: 1.70 ms

require(script.Parent.ProfilerDataFormatV2)

local u5 = {}

function u5.getDurations(a1, a2) -- Line: 11
    local v1

    if a2 > 0 then
        v1 = a1.Nodes[a2]
        assert(v1 ~= nil)

        return v1.TotalDuration, v1.Duration
    end

    v1 = 0

    for i, j in a1.Categories do
        v1 = v1 + a1.Nodes[j.NodeId].TotalDuration
    end

    return v1, 0
end

function u5.getName(a1, a2) -- Line: 31
    return a2 and a2.Name
end

function u5.getSourceName(a1, a2) -- Line: 35
    return a2 and a2.Source
end

function u5.getLine(a1, a2) -- Line: 39
    return a2 and a2.Line
end

function u5.getNativeFlag(a1, a2) -- Line: 43
    return a2 and a2.IsNative or false
end

function u5.getPluginFlag(a1, a2) -- Line: 47
    return a2 and a2.IsPlugin or false
end

function u5.standardizeChildren(a1, a2) -- Line: 51
    return a2 and a2.Children
end

function u5.formatSessionLength(a1) -- Line: 55; types: a1: number?
    if a1 then
        return string.format("%02i:%02i:%02i.%04i", a1 / 3600000, a1 / 60000 % 60, a1 / 1000 % 60, a1 % 1000)
    end

    return nil
end

function u5.formatTimer(a1) -- Line: 68; types: a1: number?
    if a1 == nil or a1 == 0 then
        return ""
    end

    if a1 >= 60 then
        return string.format("%dm", a1 / 60)
    end

    return string.format("%ds", a1)
end

function u5.formatFrequency(a1) -- Line: 82
    if a1 < 1000 then
        return (tostring(a1)) .. " Hz"
    end

    return (tostring(a1 / 1000)) .. " KHz"
end

function u5.getSourceLocationString(a1, a2, a3) -- Line: 92; upvalues: u5 (val); types: a3: string
    local v1 = u5.getSourceName(a1, a2)
    local v2 = if not v1 then a3 else if #v1 ~= 0 then v1 else a3
    local v3 = u5.getLine(a1, a2)

    if v3 and v3 >= 1 then
        local v4
        v2 = string.format("%s:%s", v4, (tostring(v3)))
    end

    return v2
end

return u5