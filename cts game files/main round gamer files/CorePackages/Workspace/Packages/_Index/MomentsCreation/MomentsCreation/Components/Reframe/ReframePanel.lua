-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Reframe.ReframePanel
-- Decompile time: 1.03 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReframePanelView = require(MomentsCreation.Components.Reframe.ReframePanelView)

require(MomentsCreation.Types.CreationFlowTypes)

local useReframePanelViewModel = require(MomentsCreation.Components.Reframe.useReframePanelViewModel)
local View = Foundation.View

return function(a1)
    -- Line: 30
    -- upvalues: useReframePanelViewModel (val), React (val), View (val), ReframePanelView (val)
    -- types: a1: table
    local v1 = useReframePanelViewModel(a1.controller)
    local createElement = React.createElement
    local v2 = {testId = "moments-reframe-panel-container", LayoutOrder = a1.layoutOrder}
    local v3 = if a1.placement ~= "Beside" then
        UDim2.fromScale(1, 0.4)
    else
        UDim2.new(0, 384, 1, 0)
    v2.Size = v3

    return createElement(
        View,
        v2,
        {Panel = React.createElement(ReframePanelView, v1)}
    )
end