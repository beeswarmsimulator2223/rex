-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiFoundation.SduiFoundation.Components.SduiTabs
-- Decompile time: 23.59 ms

local Parent = script:FindFirstAncestor("SduiFoundation").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Tabs = Foundation.Tabs

local function compact(a1) -- Line: 35; types: a1: table
    local v1
    local v2 = {}

    for i = 1, (table.maxn(a1)) do
        v1 = a1[i]

        if v1 ~= nil then
            table.insert(
                v2,
                {id = v1.id, text = v1.text, isDisabled = v1.isDisabled}
            )
        end
    end

    return v2
end

return React.memo(function(a1) -- Line: 46; upvalues: React (val), compact (val), Tabs (val); types: a1: table
    local tabs = a1.tabs
    local v1 = {tabs}
    local v2 = React.useMemo(
        function() -- Line: 48; upvalues: compact (upval), tabs (val)
            return (compact(
                tabs or {}
            ))
        end,
        v1
    )
    local onActivated = a1.onActivated

    return React.createElement(
        Tabs,
        {
            tabs = v2,
            activeTabId = if a1.activeTabId ~= "" then a1.activeTabId else nil,
            defaultActiveTabId = a1.defaultActiveTabId,
            onActivated = React.useCallback(
                function(a1) -- Line: 53; upvalues: onActivated (val)
                    if onActivated then
                        onActivated(
                            nil,
                            nil,
                            {value = a1}
                        )
                    end
                end,
                {onActivated}
            ),
            size = a1.size,
            fillBehavior = a1.fillBehavior,
            LayoutOrder = a1.layoutOrder,
            AnchorPoint = a1.anchorPoint,
            Position = a1.position,
            ZIndex = a1.zIndex,
            testId = a1.testId,
        }
    )
end)