-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.LuauHeap.getLuauHeapSnapshot
-- Decompile time: 1.21 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.LuauHeapTypes)

local requestLuauHeapSnapshot = require(script.Parent.requestLuauHeapSnapshot)

return function(a1) -- Line: 7; upvalues: requestLuauHeapSnapshot (val), HttpService (val); types: a1: boolean
    local v1 = HttpService:JSONDecode((requestLuauHeapSnapshot(a1)))

    if type(v1) ~= "table" or type(v1.Report) ~= "table" then
        error("The profiler returned an invalid snapshot.", 0)
    end

    local Report_2 = v1.Report

    if type(Report_2.Graph) ~= "table"
        or type(Report_2.Graph.Children) ~= "table"
        or type(Report_2.TagBreakdown) ~= "table"
        or type(Report_2.MemcatBreakdown) ~= "table"
        or type(Report_2.UserdataBreakdown) ~= "table" then
        error("The profiler returned an invalid snapshot.", 0)
    end

    Report_2.Refs = v1.Refs

    return Report_2
end