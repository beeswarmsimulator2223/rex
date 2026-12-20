-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiActionBar
-- Decompile time: 3.01 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local View = Foundation.View
local getSduiComponentWrapper = SduiCoreSystem.getSduiComponentWrapper

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: getSduiComponentWrapper (val), React (val), View (val)
    -- types: a1: table
    if a1.items ~= nil and #a1.items ~= 0 then
        local v1, v2
        local v3 = {}

        for i, j in a1.items do
            v1 = getSduiComponentWrapper(j)
            v2 = "item_" .. tostring(i)
            v3[v2] = (React.createElement(
                v1,
                {
                    componentConfig = j,
                    sduiContext = a1.sduiContext,
                    extraLocalProps = {layoutOrder = i},
                }
            ))
        end

        if a1.footer == nil then
            return React.createElement(
                View,
                {
                    tag = a1.rowTag or "row size-full-0 auto-y gap-small",
                    size = a1.size,
                    anchorPoint = a1.anchorPoint,
                    position = a1.position,
                    LayoutOrder = a1.layoutOrder,
                    testId = a1.testId,
                },
                v3
            )
        end

        return React.createElement(
            View,
            {
                tag = a1.wrapperTag or "col size-full-0 auto-y gap-small",
                size = a1.size,
                anchorPoint = a1.anchorPoint,
                position = a1.position,
                LayoutOrder = a1.layoutOrder,
                testId = a1.testId,
            },
            {
                ItemsRow = React.createElement(
                    View,
                    {layoutOrder = 1, tag = a1.rowTag or "row size-full-0 auto-y gap-small"},
                    v3
                ),
                Footer = a1.footer,
            }
        )
    end

    return nil
end)