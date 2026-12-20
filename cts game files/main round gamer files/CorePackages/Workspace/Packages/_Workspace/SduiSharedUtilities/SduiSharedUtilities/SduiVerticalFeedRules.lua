-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiVerticalFeedRules
-- Decompile time: 4.28 ms

local Parent = script:FindFirstAncestor("SduiSharedUtilities").Parent
local AppNavBar = require(Parent.AppNavBar)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local findAnalyticsField = SduiCoreSystem.findAnalyticsField
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local addSduiErrorContextFields = SduiCoreSystem.addSduiErrorContextFields
local SharedFlags = require(Parent.SharedFlags)
local FFlagSduiErrorPaths = SharedFlags.FFlagSduiErrorPaths
local FFlagSduiFeedDebugNameWithImpressionsTag = SharedFlags.FFlagSduiFeedDebugNameWithImpressionsTag
local FFlagSduiPageListContent = SharedFlags.FFlagSduiPageListContent
local u22 = {}

return {
    DEFAULT_BOTTOM_PADDING = 80,
    getChildComponentType = function(a1, a2)
        -- Line: 35
        -- upvalues: findAnalyticsField (val), u22 (val), FFlagSduiPageListContent (val), SduiBuilder (val)
        local componentType = findAnalyticsField("componentType", a1.analyticsData or u22)

        if componentType then
            return componentType
        end

        if a2.templateRegistry == nil and FFlagSduiPageListContent then
            return a1.componentType
        end

        return (SduiBuilder.getComponentType(a1, a2))
    end,
    reportChildWithoutComponentType = function(a1, a2, a3, a4, a5)
        -- Line: 50
        -- upvalues: FFlagSduiErrorPaths (val), addSduiErrorContextFields (val), SduiErrors (val)
        -- types: a2: string, a3: string, a4: number
        local v1 = {
            componentType = a2,
            name = a3,
            message = ("Nil componentType in %* at index %*"):format(a2, a4),
        }

        if FFlagSduiErrorPaths then
            addSduiErrorContextFields(v1, a5.errorContext)
        end

        a1.dependencies.logger.reportError(SduiErrors.SduiErrorType.NilComponentType, v1, a1.appPage)
    end,
    getChildKey = function(a1, a2, a3) -- Line: 74; types: a1: string, a2: number
        return (("%*%*_%*"):format(a1, a2, a3))
    end,
    getChildDebugName = function(a1, a2)
        -- Line: 84
        -- upvalues: FFlagSduiFeedDebugNameWithImpressionsTag (val)
        -- types: a1: string, a2: string?
        if FFlagSduiFeedDebugNameWithImpressionsTag and a2 ~= nil and a2 ~= "" then
            return (("%*_%*"):format(a1, a2))
        end

        return a1
    end,
    getChildLocalAnalyticsData = function(a1, a2) -- Line: 93; types: a1: number
        return {
            feedItemPosition = a1,
            itemComponentType = a2,
            componentType = a2,
            collectionPosition = a1,
        }
    end,
    getChildLayoutOrder = function(a1, a2) -- Line: 106; types: a2: number
        if a1.props and a1.props.layoutOrder ~= nil then
            return a1.props.layoutOrder
        end

        return a2
    end,
    getChildZIndex = function(a1, a2) -- Line: 112; types: a2: number
        if a1.props and a1.props.zIndex ~= nil then
            return a1.props.zIndex
        end

        return -a2
    end,
    getSelectionBehaviors = function(a1, a2, a3) -- Line: 118; upvalues: AppNavBar (val)
        return a2
            or (if a1 ~= AppNavBar.Placement.Left then
                Enum.SelectionBehavior.Stop
            else
                Enum.SelectionBehavior.Escape), a3 or Enum.SelectionBehavior.Stop
    end,
}