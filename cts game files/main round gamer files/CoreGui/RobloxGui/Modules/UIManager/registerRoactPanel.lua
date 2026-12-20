-- Script path: game:GetService("CoreGui").RobloxGui.Modules.UIManager.registerRoactPanel
-- Decompile time: 1.22 ms

local Parent = script.Parent
local UIManager = require(Parent.UIManager)
local Constants = require(Parent.Constants)

return function(a1, a2) -- Line: 7; upvalues: Constants (val), UIManager (val); types: a1: table
    local v1 = nil
    local v2 = Constants.ROACT_PANEL_UIGROUP_MAP[a2]

    if v2 then
        v1 = {uiGroupElementOffset = Constants.ROACT_PANEL_UIGROUP_ELEMENT_OFFSET_MAP[a2]}
    end

    local v3 = {
        headScale = 1,
        panelObject = a1.current,
        uiType = Constants.SpatialUIType.SpatialUIRoact,
        panelType = a2,
        panelPositionProps = {uiGroup = v2, cameraFixedPanelProp = v1},
    }
    UIManager.getInstance():registerRoactPanel(a2, v3)
end