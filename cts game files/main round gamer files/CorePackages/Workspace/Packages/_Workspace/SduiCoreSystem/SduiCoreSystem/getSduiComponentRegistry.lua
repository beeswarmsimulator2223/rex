-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.getSduiComponentRegistry
-- Decompile time: 4.56 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.React)
require(SduiCoreSystem.SduiComponentType)
require(SduiCoreSystem.SduiBuilderTypes)

local function createSduiComponentRegistry() -- Line: 28
    local u0 = {}
    return {
        getComponent = function(a1) -- Line: 43; upvalues: u0 (val)
            local v1
            local v2 = u0[a1]

            if v2 then
                if not v2.component and v2.getLazyComponent then
                    v2.component = v2.getLazyComponent()
                end

                v1 = v2
            else
                v1 = nil
            end

            if not v1 then
                return nil
            end

            return v1.component
        end,
        getComponentDefinition = function(a1) -- Line: 31; upvalues: u0 (val)
            local v1 = u0[a1]

            if not v1 then
                return nil
            end

            if not v1.component and v1.getLazyComponent then
                v1.component = v1.getLazyComponent()
            end

            return v1
        end,
        registerComponentDefinition = function(a1, a2) -- Line: 53; upvalues: u0 (val)
            u0[a1] = a2
        end,
        registerComponentDefinitions = function(a1) -- Line: 60; upvalues: u0 (val); types: a1: table
            for i, j in a1 do
                u0[i] = j
            end
        end,
        getRegisteredComponentTypes = function() -- Line: 68; upvalues: u0 (val)
            local v1 = {}

            for i in u0 do
                table.insert(v1, i)
            end

            table.sort(v1)

            return v1
        end,
    }
end

local u16 = nil

return function() -- Line: 87; upvalues: u16 (ref), createSduiComponentRegistry (val)
    if u16 == nil then
        u16 = createSduiComponentRegistry()
    end

    return u16
end