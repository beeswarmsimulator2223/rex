-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.SduiFastPathComponent
-- Decompile time: 5.43 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local SduiBuilder = require(SduiCoreSystem.SduiBuilder)
local SduiBuilderTypes = require(SduiCoreSystem.SduiBuilderTypes)

require(SduiCoreSystem.SduiComponentType)
require(SduiCoreSystem.SduiConfigTypes)

local SduiErrorType = require(SduiCoreSystem.SduiErrors).SduiErrorType
local SduiBuilderProcessingPhase = SduiBuilderTypes.SduiBuilderProcessingPhase
local compareSduiProps = require(SduiCoreSystem.compareSduiProps)
local compareSduiAnalyticsContext = require(SduiCoreSystem.compareSduiAnalyticsContext)
local parseProps = require(SduiCoreSystem.parseProps)

local function SduiErrorComponent(a1) -- Line: 29; upvalues: React (val)
    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(0, 100, 0, 100)}
    )
end

local u39 = {}

return React.memo(
    function(a1)
        -- Line: 39
        -- upvalues: React (val), SduiBuilder (val), compareSduiAnalyticsContext (val), u39 (val), parseProps (val)
        -- upvalues: SduiBuilderProcessingPhase (val), Cryo (val), SduiErrorType (val), SduiErrorComponent (val)
        local componentConfig = a1.componentConfig
        local componentType = componentConfig.componentType
        local sduiContext = a1.sduiContext
        local debugName = a1.debugName
        local parentAnalyticsContext = a1.parentAnalyticsContext
        local localAnalyticsData = a1.localAnalyticsData
        local extraLocalProps = a1.extraLocalProps
        local v1 = React.useRef(nil)

        if v1.current ~= nil then
            local v2 = SduiBuilder.buildAnalyticsContext(componentConfig, parentAnalyticsContext, localAnalyticsData)

            if not compareSduiAnalyticsContext(v1.current, v2) then
                v1.current = v2
            end
        else
            v1.current = SduiBuilder.buildAnalyticsContext(componentConfig, parentAnalyticsContext, localAnalyticsData)
        end

        local current = v1.current
        local v3 = table.clone(componentConfig.props or u39)

        parseProps(componentType, v3, debugName, sduiContext, current, nil, SduiBuilderProcessingPhase.Render)

        if extraLocalProps then
            v3 = Cryo.Dictionary.join(v3, extraLocalProps)
        end

        v3.componentConfig = componentConfig
        v3.sduiContext = sduiContext
        v3.debugName = debugName
        v3.analyticsContext = current
        local v4 = sduiContext.componentDefinitions:getComponent(componentType)

        if v4 ~= nil then
            return React.createElement(v4, v3)
        end

        sduiContext.dependencies.logger.reportError(
            SduiErrorType.NoComponentRegistered,
            {componentType = componentType, name = debugName},
            sduiContext.appPage
        )

        return React.createElement(SduiErrorComponent)
    end,
    compareSduiProps
)