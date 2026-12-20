-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Components.CameraStatusIcon
-- Decompile time: 1.40 ms

local Packages = game:GetService("CorePackages").Packages
local React = require(Packages.React)
local UIBlox = require(Packages.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useCameraOn = require(script.Parent.Parent.Hooks.useCameraOn)
local u28 = UDim2.fromScale(1, 1)

return function(a1)
    -- Line: 18
    -- upvalues: useCameraOn (val), React (val), ImageSetLabel (val), Images (val), u28 (val)
    -- types: a1: table
    local v1 = useCameraOn()
    local createElement = React.createElement
    local v2 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {BackgroundTransparency = 1}
    local v5 = v1 and Images["icons/controls/video"] or Images["icons/controls/videoOff"]
    v4.Image = v5
    local iconSize = a1.iconSize or u28
    v4.Size = iconSize
    v4.Position = UDim2.fromScale(0.5, 0.5)
    v4.AnchorPoint = Vector2.new(0.5, 0.5)
    v4.ImageTransparency = a1.transparency or 0
    v3.Icon = createElement_2(ImageSetLabel, v4)

    return createElement("Frame", v2, v3)
end