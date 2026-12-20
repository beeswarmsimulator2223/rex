-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ErrorReporting.createCoreScriptErrorHandler
-- Decompile time: 3.11 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local ScriptContext = game:GetService("ScriptContext")
local React = require(CorePackages.Packages.React)
local FFlagCoreScriptErrorReporterIncludeScriptContext = require(script.Parent.Parent.Flags.FFlagCoreScriptErrorReporterIncludeScriptContext)

local function isCoreScript(a1)
    -- Line: 27
    -- upvalues: CoreGui (val), CorePackages (val), FFlagCoreScriptErrorReporterIncludeScriptContext (val)
    -- upvalues: ScriptContext (val)
    -- types: a1: userdata
    return a1:IsDescendantOf(CoreGui)
        or a1:IsDescendantOf(CorePackages)
            or FFlagCoreScriptErrorReporterIncludeScriptContext
                and a1:IsA("CoreScript") and a1:IsDescendantOf(ScriptContext)
end

return function(a1) -- Line: 37; upvalues: isCoreScript (val), React (val); types: a1: table
    local piiFilter = a1.piiFilter
    local rateLimiter = a1.rateLimiter
    local isReportableScript = a1.isReportableScript

    if not isReportableScript then
        isReportableScript = isCoreScript
    end

    return function(a1_2, a2, a3, a4)
        -- Line: 42
        -- upvalues: isReportableScript (val), React (upval), piiFilter (val), rateLimiter (val), a1 (val)
        -- types: a1_2: string, a2: string, a3: userdata?, a4: string?
        if a3 ~= nil and isReportableScript(a3) then
            local v1, v2 = React.unstable_parseReactError(a1_2)
            local message = v1.message
            local v3 = v1.stack or a2
            local v4 = a4 or v2
            local v5 = piiFilter:cleanPii(message)
            local v6 = piiFilter:cleanPii(v3)
            local v7 = if v4 == nil then nil else piiFilter:cleanPii(v4)

            if rateLimiter ~= nil then
                local v8 = v5 .. v6

                if rateLimiter:isRateLimited(v8) then
                    return
                end

                rateLimiter:increment(v8)
            end

            for i, j in a1.reporters do
                j:reportErrorDeferred(v5, v6, v7)
            end

            if a1.onErrorReported ~= nil then
                a1.onErrorReported()
            end
        end
    end
end