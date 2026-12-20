-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.getSduiTelemetryHandlerNameRegistry
-- Decompile time: 3.27 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
require(SduiCoreSystem.SduiBuilderTypes)

local function createSduiTelemetryHandlerNameRegistry() -- Line: 23
    local u0 = {}
    return {
        getTelemetryHandler = function(a1) -- Line: 26; upvalues: u0 (val); types: a1: string
            local v1 = u0[a1]

            if v1 == nil then
                return nil
            end

            if not v1.handler and v1.lazyHandler then
                v1.handler = v1.lazyHandler()
            end

            return v1.handler
        end,
        registerTelemetryHandler = function(a1, a2) -- Line: 38; upvalues: u0 (val); types: a1: string, a2: table
            u0[a1] = a2
        end,
        registerTelemetryHandlers = function(a1) -- Line: 42; upvalues: u0 (val); types: a1: table
            for i, j in a1 do
                u0[i] = j
            end
        end,
        debug_clear = function() -- Line: 48; upvalues: u0 (val)
            table.clear(u0)
        end,
        debug_getRegisteredConfigs = function() -- Line: 52; upvalues: u0 (val)
            return u0
        end,
    }
end

local u9 = nil

return function() -- Line: 67; upvalues: u9 (ref), createSduiTelemetryHandlerNameRegistry (val)
    if u9 == nil then
        u9 = createSduiTelemetryHandlerNameRegistry()
    end

    return u9
end