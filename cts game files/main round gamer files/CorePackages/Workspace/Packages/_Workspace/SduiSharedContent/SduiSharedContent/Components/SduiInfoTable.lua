-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiInfoTable
-- Decompile time: 5.01 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local AppBlox = require(Parent.AppBlox)
local Foundation = require(Parent.Foundation)
local InfoTable = AppBlox.InfoTable
local View = Foundation.View
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper

return React.memo(function(a1)
    -- Line: 30
    -- upvalues: getSduiComponentWrapper (val), React (val), View (val), InfoTable (val)
    -- types: a1: table
    local createElement_3, v1, v2, v3, v4, v5
    local layoutOrder = a1.layoutOrder
    local v6 = {}
    local numColumns = if not a1.numColumns then
        1
    else
        if not (0 < a1.numColumns) then 1 else a1.numColumns
    local v7 = #a1.items
    local v8 = math.ceil(v7 / numColumns)
    local v9 = nil
    local v10 = nil

    for i, j in a1.items, v9, v10 do
        v1 = getSduiComponentWrapper(j)
        v2 = math.floor((i - 1) / v8) + 1
        v3 = ((i - 1) % v8 + 1 - 1) * numColumns + v2
        createElement_3 = React.createElement
        v4 = {
            componentConfig = j,
            sduiContext = a1.sduiContext,
            parentAnalyticsContext = a1.analyticsContext,
        }
        v5 = {numColumns = a1.numColumns}
        v5.isLastInSingleColumn = if numColumns ~= 1 then nil else i == v7
        v5.selectionOrder = v3
        v4.extraLocalProps = v5
        v6[i] = (createElement_3(v1, v4))
    end

    return React.createElement(
        View,
        {
            tag = if not a1.tag then
                {["col size-full-0 auto-y"] = true}
            else
                {[a1.tag] = true, ["col size-full-0 auto-y"] = true},
            LayoutOrder = layoutOrder,
        },
        {
            Header = if not a1.headerComponent then
                nil
            else
                React.cloneElement(
                    a1.headerComponent,
                    {layoutOrder = 1}
                ),
            Content = React.createElement(
                InfoTable,
                {
                    LayoutOrder = 2,
                    numColumns = a1.numColumns,
                    gridTag = a1.gridTag,
                    items = v6,
                }
            ),
        }
    )
end)