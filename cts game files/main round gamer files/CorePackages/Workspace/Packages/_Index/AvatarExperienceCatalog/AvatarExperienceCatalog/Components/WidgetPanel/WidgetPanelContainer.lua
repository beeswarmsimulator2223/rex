-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.WidgetPanel.WidgetPanelContainer
-- Decompile time: 1.02 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local React = require(Parent.React)

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListBreakPointEnum)

local WidgetPanelView = require(script.Parent.WidgetPanelView)
local useWidgetPanelViewModel = require(script.Parent.useWidgetPanelViewModel)

return React.memo(function(a1)
    -- Line: 20
    -- upvalues: useWidgetPanelViewModel (val), React (val), WidgetPanelView (val)
    -- types: a1: table
    local v1 = useWidgetPanelViewModel(a1)

    if v1.status ~= "visible" then
        return nil
    end

    return React.createElement(WidgetPanelView, v1.viewProps)
end)