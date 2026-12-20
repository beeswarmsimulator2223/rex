-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.NavigationRail.NavigationRailBreak
-- Decompile time: 1.22 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local NavigationRailItemContext = require(script.Parent.NavigationRailItem.NavigationRailItemContext)
local SectionHeader = require(script.Parent.NavigationRailItem.SectionHeader)
local View = require(Foundation.Components.View)

return function(a1)
    -- Line: 18
    -- upvalues: React (val), NavigationRailItemContext (val), View (val), SectionHeader (val)
    -- types: a1: table
    local v1 = React.useContext(NavigationRailItemContext)
    local v2 = false

    if v1.heldWidth ~= nil then
        v2 = not a1.isCollapsed
    end

    if a1.sectionTitle == nil and a1.hasDivider ~= true then
        return nil
    end

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y", LayoutOrder = a1.LayoutOrder, testId = a1.testId},
        {
            Header = React.createElement(
                SectionHeader,
                {
                    isListBreak = true,
                    LayoutOrder = 1,
                    hasDivider = a1.hasDivider == true,
                    sectionTitle = a1.sectionTitle,
                    isCompact = a1.isCollapsed,
                    isTargetCollapsed = v1.isTargetCollapsed,
                    testId = a1.testId,
                    isHeld = v2,
                    heldWidth = v1.heldWidth,
                    isResizing = v1.isResizing,
                    collapseProgress = v1.collapseProgress,
                    railWidth = v1.railWidth,
                }
            ),
        }
    )
end