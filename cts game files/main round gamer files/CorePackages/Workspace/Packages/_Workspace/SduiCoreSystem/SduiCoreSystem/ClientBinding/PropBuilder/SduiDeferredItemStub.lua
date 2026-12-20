-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.SduiDeferredItemStub
-- Decompile time: 4.04 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths

require(Parent.Signals)
require(SduiCoreSystem.SduiBuilderTypes)
require(SduiCoreSystem.ClientBinding.SduiClientBindingTypes)

local SduiClientBindingBuilder = require(SduiCoreSystem.ClientBinding.SduiClientBindingBuilder)
local SduiLogger = require(SduiCoreSystem.SduiLogger)
local SduiErrors = require(SduiCoreSystem.SduiErrors)
local addSduiErrorContextFields = require(SduiCoreSystem.addSduiErrorContextFields)
local SduiParseHelpers = require(SduiCoreSystem.SduiParseHelpers)

require(SduiCoreSystem.SduiComponentType)

local FFlagSduiPreloadImageClientHint = require(Parent.SharedFlags).FFlagSduiPreloadImageClientHint
local SduiConfigTraits = if not FFlagSduiPreloadImageClientHint then
    nil
else
    require(SduiCoreSystem.ClientBinding.SduiConfigTraits)
local buildConfigForComponent = SduiClientBindingBuilder.buildConfigForComponent

return {
    makeStub = function(a1, a2, a3, a4, a5, a6, a7, a8)
        -- Line: 53
        -- upvalues: buildConfigForComponent (val), FFlagSduiErrorPaths (val), SduiParseHelpers (val)
        -- upvalues: addSduiErrorContextFields (val), SduiLogger (val), SduiErrors (val)
        -- upvalues: FFlagSduiPreloadImageClientHint (val), SduiConfigTraits (val)
        -- types: a6: table, a7: string?, a8: string?
        local v1 = {
            __index = function(a1_2, a2_2)
                -- Line: 71
                -- upvalues: buildConfigForComponent (upval), a1 (val), a2 (val), a3 (val), a4 (val), a5 (val)
                -- upvalues: FFlagSduiErrorPaths (upval), a7 (val), a8 (val), SduiParseHelpers (upval), a6 (val)
                -- upvalues: addSduiErrorContextFields (upval), SduiLogger (upval), SduiErrors (upval)
                -- types: a2_2: string
                setmetatable(a1_2, nil)

                local success, err = pcall(buildConfigForComponent, a1, a2, a3, a4, nil, a5, a1_2, if not FFlagSduiErrorPaths then nil else a7, if not FFlagSduiErrorPaths then nil else a8)

                if success then
                    return a1_2[a2_2]
                end

                local v1 = {
                    message = ("Failed to materialize deferred list item: %*"):format((SduiParseHelpers.stringifyValue(err))),
                    name = a6.name,
                    componentType = a6.componentType,
                    parserName = a6.parserName,
                }

                if FFlagSduiErrorPaths then
                    addSduiErrorContextFields(v1, a1_2.errorContext or a6.nodeContext)
                end

                SduiLogger.reportError(SduiErrors.SduiErrorType.FailedToParseProp, v1, a6.appPage)

                return nil
            end,
        }
        local v2 = setmetatable(
            {isBlank = false},
            v1
        )

        if FFlagSduiPreloadImageClientHint then
            SduiConfigTraits.stampTraits(v2, a1)
        end

        return v2
    end,
}