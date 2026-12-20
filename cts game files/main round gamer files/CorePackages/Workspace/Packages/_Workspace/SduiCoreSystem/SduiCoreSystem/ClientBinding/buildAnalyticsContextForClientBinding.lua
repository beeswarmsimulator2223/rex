-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.buildAnalyticsContextForClientBinding
-- Decompile time: 11.54 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local Cryo = require(Parent.Cryo)

require(Parent.Signals)
require(Parent.UnifiedLogging)
require(SduiCoreSystem.SduiBuilderTypes)

local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiLogger = require(SduiCoreSystem.SduiLogger)

require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)
require(SduiCoreSystem.SduiComponentType)

local u38 = {}
local u39 = {}

function u39.__index(a1, a2) -- Line: 33
    if a2 == "analyticsData" then
        return a1.getAnalyticsDataSnapshot()
    end

    if a2 == "ancestorAnalyticsData" then
        return a1.getAncestorAnalyticsDataSnapshot()
    end

    return nil
end

return function(a1, a2, a3, a4)
    -- Line: 66
    -- upvalues: u38 (val), FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiLogger (val)
    -- upvalues: SduiErrors (val), Cryo (val), u39 (val)
    -- types: a2: table?
    local currentComponentType = a4.currentComponentType
    local currentParserName = a4.currentParserName
    local u6 = nil
    local v1 = {
        getAnalyticsDataSnapshot = function()
            -- Line: 87
            -- upvalues: a1 (val), u38 (upval), a2 (val), a4 (val), currentComponentType (val), currentParserName (val)
            -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
            -- upvalues: SduiErrors (upval), u6 (ref), Cryo (upval)
            local u5 = table.clone(a1 or u38)

            if a2 then
                xpcall(
                    function() -- Line: 90; upvalues: a2 (upval), u5 (val)
                        for i, j in a2 do
                            u5[i] = j(false).data
                        end
                    end,
                    function(a1)
                        -- Line: 94
                        -- upvalues: a4 (upval), currentComponentType (upval), currentParserName (upval)
                        -- upvalues: FFlagSduiErrorPaths (upval), addSduiErrorContextFields (upval), SduiLogger (upval)
                        -- upvalues: SduiErrors (upval)
                        local v1 = {
                            message = a1,
                            name = a4.debugName,
                            componentType = currentComponentType,
                            parserName = currentParserName,
                        }

                        if FFlagSduiErrorPaths then
                            addSduiErrorContextFields(v1, a4.errorContext)
                        end

                        SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToComputeAnalyticsData, v1, a4.appPage)
                    end
                )
            end

            if u6 then
                return (Cryo.Dictionary.join(u5, u6))
            end

            return u5
        end,
        getAncestorAnalyticsDataSnapshot = function() -- Line: 122; upvalues: a3 (val), u38 (upval), Cryo (upval)
            if a3 then
                return Cryo.Dictionary.join(a3.ancestorAnalyticsData or u38, a3.analyticsData or u38)
            end

            return u38
        end,
        setLocalAnalyticsData = function(a1) -- Line: 139; upvalues: u6 (ref)
            u6 = a1
        end,
        getCollectionData = function() -- Line: 151; upvalues: a3 (val)
            if a3 and a3.getCollectionData then
                return a3.getCollectionData()
            end

            return nil
        end,
    }

    setmetatable(v1, u39)

    return v1
end