-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupPageFrame.GroupPageFrameSelectionScroll
-- Decompile time: 2.01 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local useAnimateScrollViewToSelection = require(Parent.AppBlox).useAnimateScrollViewToSelection
local React = require(Parent.React)
local SduiComponentType = require(Parent.SduiCoreSystem).SduiComponentType
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local UiStatus = SduiSharedUtilities.UiStatus
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local useUiStatus = SduiSharedUtilities.useUiStatus

local function SelectionScroll(a1) -- Line: 24; upvalues: useAnimateScrollViewToSelection (val); types: a1: table
    useAnimateScrollViewToSelection(a1.scrollingFrameRef, 0.4)
    return nil
end

return function(a1)
    -- Line: 32
    -- upvalues: useUiStatus (val), useComponentConfig (val), UiStatus (val), SduiComponentType (val), React (val)
    -- upvalues: SelectionScroll (val)
    -- types: a1: table
    local v1 = useUiStatus(a1.configKey)
    local v2 = useComponentConfig(a1.configKey, a1.identifier)
    local v3 = false

    if v1 ~= UiStatus.Loading then
        v3 = false

        if v1 ~= UiStatus.Error then
            v3 = false

            if v2 ~= nil then
                v3 = v2.componentType == SduiComponentType.VerticalFeed
            end
        end
    end

    if v3 then
        return nil
    end

    return React.createElement(
        SelectionScroll,
        {scrollingFrameRef = a1.scrollingFrameRef}
    )
end