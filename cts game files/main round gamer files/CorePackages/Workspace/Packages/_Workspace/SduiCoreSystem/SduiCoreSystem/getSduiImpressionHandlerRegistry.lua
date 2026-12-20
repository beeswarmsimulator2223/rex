-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.getSduiImpressionHandlerRegistry
-- Decompile time: 2.33 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
require(SduiCoreSystem.SduiImpressionEventType)
require(SduiCoreSystem.SduiBuilderTypes)

local function createSduiImpressionHandlerRegistry() -- Line: 32
    local u0 = {}
    return {
        getImpressionHandlerConfig = function(a1) -- Line: 36; upvalues: u0 (val)
            local v1 = u0[a1]

            if v1 and not v1.handler and v1.lazyHandler then
                v1.handler = v1.lazyHandler()
            end

            return v1
        end,
        registerImpressionHandlerConfig = function(a1, a2) -- Line: 48; upvalues: u0 (val)
            u0[a1] = a2
        end,
        registerImpressionHandlerConfigs = function(a1) -- Line: 55; upvalues: u0 (val); types: a1: table
            for i, j in a1 do
                u0[i] = j
            end
        end,
        debug_clear = function() -- Line: 63; upvalues: u0 (val)
            table.clear(u0)
        end,
        debug_getRegisteredImpressionHandlerConfigs = function() -- Line: 67; upvalues: u0 (val)
            return u0
        end,
    }
end

local u12 = nil

return function() -- Line: 85; upvalues: u12 (ref), createSduiImpressionHandlerRegistry (val)
    if u12 == nil then
        u12 = createSduiImpressionHandlerRegistry()
    end

    return u12
end