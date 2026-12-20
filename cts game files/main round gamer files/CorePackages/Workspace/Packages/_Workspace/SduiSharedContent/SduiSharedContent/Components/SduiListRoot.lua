-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiListRoot
-- Decompile time: 4.66 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local FFlagSduiErrorPaths = require(Parent.SharedFlags).FFlagSduiErrorPaths
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper
local SduiBuilder = SduiCoreSystem.SduiBuilder
local SduiErrors = SduiCoreSystem.SduiErrors
local addSduiErrorContextFields = SduiCoreSystem.addSduiErrorContextFields
local List = Foundation.List
local InputSize = Foundation.Enums.InputSize
local u28 = table.freeze({})

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: u28 (val), SduiBuilder (val), FFlagSduiErrorPaths (val), addSduiErrorContextFields (val)
    -- upvalues: SduiErrors (val), getSduiComponentWrapper (val), React (val), List (val), InputSize (val)
    -- types: a1: table
    local createElement_2, v1, v2, v3, v4, v5
    local items = a1.items or u28
    local v6 = {}
    local v7 = nil
    local v8 = nil
    local v9 = a1

    for i, j in items, v7, v8 do
        v4 = SduiBuilder.getComponentType(j, v9.sduiContext)

        if v4 then
            v5 = getSduiComponentWrapper(j)
            v1 = ("Item_%*_%*"):format(i, v4)
            createElement_2 = React.createElement
            v2 = {
                LayoutOrder = i,
                componentConfig = j,
                sduiContext = v9.sduiContext,
                extraLocalProps = {index = i, layoutOrder = i},
            }
            v3 = if not v9.debugName then
                ("Item_%*"):format(i)
            else
                ("%*.Item_%*"):format(v9.debugName, i)
            v2.debugName = v3
            v2.localAnalyticsData = {itemPosition = i, itemComponentType = v4, componentType = v4}
            v6[v1] = (createElement_2(v5, v2))
        else
            v5 = {
                name = v9.debugName,
                message = ("Nil componentType in SduiListRoot at index %*"):format(i),
            }

            if FFlagSduiErrorPaths then
                addSduiErrorContextFields(v5, j.errorContext)
            end

            v9.sduiContext.dependencies.logger.reportError(SduiErrors.SduiErrorType.NilComponentType, v5, v9.sduiContext.appPage)
        end
    end

    local v10 = if v9.hasDivider ~= false then
        {hasDivider = true, isInset = v9.isInset ~= false}
    else
        false
    v7 = if not v9.isContained then
        {isContained = false, hasMargin = v9.hasMargin ~= false}
    else
        true
    local createElement = React.createElement
    local Root = List.Root
    local v11 = {}
    local size = v9.size or InputSize.Medium
    v11.size = size
    v11.hasDivider = v10
    v11.isContained = v7
    v11.LayoutOrder = v9.layoutOrder
    v11.testId = v9.testId

    return createElement(Root, v11, v6)
end)