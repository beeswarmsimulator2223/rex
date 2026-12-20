-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.TabListNode
-- Decompile time: 3.76 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local SegmentedTabs = require(GenericAbuseReporting.BeduiV2.Components.SegmentedTabs)
local ListNodeV2 = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ListNodeV2)

require(GenericAbuseReporting.BeduiV2.Utils.Translate.translate)

local u35 = {}

local function tabHasItem(a1, a2) -- Line: 31; types: a2: string?
    if a1 and a2 and type(a1.items) == "table" then
        for i, j in a1.items do
            if type(j) == "table" and j.id == a2 then
                return true
            end
        end

        return false
    end

    return false
end

local function getInitialTabId(a1, a2) -- Line: 44; upvalues: tabHasItem (val); types: a1: table, a2: string?
    if a2 then
        for i, j in a1 do
            if tabHasItem(j, a2) then
                return j.id
            end
        end
    end

    if a1[1] then
        return a1[1].id
    end

    return nil
end

return function(a1)
    -- Line: 59
    -- upvalues: React (val), getInitialTabId (val), Dash (val), ListNodeV2 (val), tabHasItem (val), u35 (val)
    -- upvalues: SegmentedTabs (val)
    -- types: a1: table
    local tabs = a1.tabs
    local u5, v1 = React.useState(function() -- Line: 61; upvalues: getInitialTabId (upval), tabs (val), a1 (val)
        return (getInitialTabId(tabs, a1.initialValue))
    end)
    local v2 = Dash.find(
        tabs,
        function(a1) -- Line: 64; upvalues: u5 (val)
            return a1.id == u5
        end
    )
        or tabs[1]
    local createElement = React.createElement
    local join = Dash.join
    local v3 = {
        errorText = "",
        retryButtonText = "",
        selectionResetKey = if not v2 then nil else v2.id,
        tabs = Dash.None,
    }
    local initialValue = if not tabHasItem(v2, a1.initialValue) then
        Dash.None
    else
        a1.initialValue
    v3.initialValue = initialValue
    v3.items = if not v2 then u35 else v2.items
    v3.footerItems = if not v2 then nil else v2.footerItems
    v3.listControls = if not v2 or not (#tabs >= 2) then
        nil
    else
        React.createElement(
            SegmentedTabs,
            {tabs = tabs, activeTabId = v2.id, onActivated = v1}
        )

    return createElement(ListNodeV2, join(a1, v3))
end