-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.getSduiServiceDependenciesStore
-- Decompile time: 6.67 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local FFlagSduiHostedDependencies = require(Parent.SharedFlags).FFlagSduiHostedDependencies

require(SduiCoreSystem.SduiBuilderTypes)

local function createSduiServiceDependenciesStore()
    -- Line: 25
    -- upvalues: FFlagSduiHostedDependencies (val), SduiLogger (val), SduiErrors (val)
    local u8
    local u0 = nil
    local u3 = if not FFlagSduiHostedDependencies then nil else {}

    if not FFlagSduiHostedDependencies then
        u8 = nil
    else
        u8 = {}

        function u8.__index(a1, a2) -- Line: 34; upvalues: u0 (ref)
            if u0 then
                return u0[a2]
            end

            return nil
        end
    end

    return {
        getDependencies = function(a1)
            -- Line: 64
            -- upvalues: u0 (ref), FFlagSduiHostedDependencies (upval), u3 (val), SduiLogger (upval), SduiErrors (upval)
            -- types: a1: string
            local v1 = u0

            if FFlagSduiHostedDependencies then
                local v2 = u3[a1]
                v1 = if not v2 then u0 else v2[#v2]
            end

            if v1 == nil then
                SduiLogger.reportError(
                    SduiErrors.SduiErrorType.GetNilDependencies,
                    {message = "Getting dependencies before they were set"},
                    a1
                )
            end

            return v1
        end,
        setDependencies = function(a1) -- Line: 40; upvalues: u0 (ref)
            u0 = a1
        end,
        setScopedDependencies = if not FFlagSduiHostedDependencies then
            nil
        else
            function(a1, a2) -- Line: 45; upvalues: u3 (val), u8 (val); types: a1: string, a2: table
                local u4 = u3[a1]

                if u4 == nil then
                    u4 = {}
                    u3[a1] = u4
                end

                local v1 = table.clone(a2)
                local u12 = setmetatable(v1, u8)

                table.insert(u4, u12)

                return function() -- Line: 53; upvalues: u4 (ref), u12 (val), u3 (upval), a1 (val)
                    local v1 = table.find(u4, u12)

                    if v1 then
                        table.remove(u4, v1)
                    end

                    if #u4 == 0 and u3[a1] == u4 then
                        u3[a1] = nil
                    end
                end
            end,
    }
end

local u20 = nil

return function() -- Line: 87; upvalues: u20 (ref), createSduiServiceDependenciesStore (val)
    if u20 == nil then
        u20 = createSduiServiceDependenciesStore()
    end

    return u20
end