-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Loggers.Loggers.mutedError
-- Decompile time: 2.93 ms

local Parent = script:FindFirstAncestor("Loggers").Parent
local RobloxAppEvents = require(Parent.RobloxAppEvents)
local FFlagDebugUnmuteLuaErrors = require(Parent.SharedFlags).Debug.FFlagDebugUnmuteLuaErrors

local function IsRunningInStudio() -- Line: 20
    return game:GetService("RunService"):IsStudio()
end

return function(a1, a2)
    -- Line: 24
    -- upvalues: FFlagDebugUnmuteLuaErrors (val), RobloxAppEvents (val)
    -- types: a1: string
    local v1 = a1

    if type(v1) ~= "string" then
        warn("mutedError: errorMessage should be a string!")

        if not (pcall(function() -- Line: 28; upvalues: a1 (ref)
            a1 = tostring(a1)
        end)) then
            a1 = "mutedError"
        end
    end

    if FFlagDebugUnmuteLuaErrors or game:GetService("RunService"):IsStudio() then
        error(a1)
    elseif not _G.__TESTEZ_RUNNING_TEST__ then
        if type(a2) == "table" and type(a2.stacks) == "table" then
            table.insert(a2.stacks, (debug.traceback()))
        end

        local ReportMutedError = RobloxAppEvents.ReportMutedError
        local v2 = debug.traceback()
        local _script = script

        ReportMutedError:fire(a1, v2, _script, a2)
    else
        error(a1)
    end
end