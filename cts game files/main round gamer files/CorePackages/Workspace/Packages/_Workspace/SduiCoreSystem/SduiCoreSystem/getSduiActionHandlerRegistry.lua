-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.getSduiActionHandlerRegistry
-- Decompile time: 2.25 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
require(SduiCoreSystem.SduiActionType)
require(SduiCoreSystem.SduiBuilderTypes)

local function createSduiActionHandlerRegistry() -- Line: 31
    local u0 = {}
    return {
        getActionHandlerConfig = function(a1) -- Line: 34; upvalues: u0 (val)
            local v1 = u0[a1]

            if v1 and not v1.handler and v1.lazyHandler then
                v1.handler = v1.lazyHandler()
            end

            if v1 and not v1.telemetryHandler then
                local lazyTelemetryHandler = v1.lazyTelemetryHandler

                if lazyTelemetryHandler then
                    v1.telemetryHandler = lazyTelemetryHandler()
                end
            end

            return v1
        end,
        registerActionHandlerConfig = function(a1, a2) -- Line: 50; upvalues: u0 (val)
            u0[a1] = a2
        end,
        registerActionHandlerConfigs = function(a1) -- Line: 57; upvalues: u0 (val); types: a1: table
            for i, j in a1 do
                u0[i] = j
            end
        end,
        getRegisteredActionTypes = function() -- Line: 65; upvalues: u0 (val)
            local v1 = {}

            for i in u0 do
                table.insert(v1, i)
            end

            table.sort(v1)

            return v1
        end,
        debug_clear = function() -- Line: 74; upvalues: u0 (val)
            table.clear(u0)
        end,
        debug_getRegisteredActionHandlerConfigs = function() -- Line: 78; upvalues: u0 (val)
            return u0
        end,
    }
end

local u12 = nil

return function() -- Line: 97; upvalues: u12 (ref), createSduiActionHandlerRegistry (val)
    if u12 == nil then
        u12 = createSduiActionHandlerRegistry()
    end

    return u12
end