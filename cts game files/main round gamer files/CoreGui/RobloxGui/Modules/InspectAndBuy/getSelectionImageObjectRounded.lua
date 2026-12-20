-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.getSelectionImageObjectRounded
-- Decompile time: 0.68 ms

local Colors = require(script.Parent.Colors)
return function() -- Line: 4; upvalues: Colors (val)
    local ImageLabel = Instance.new("ImageLabel")
    ImageLabel.Image = "rbxasset://textures/ui/InspectMenu/selection_rounded.png"
    ImageLabel.ImageColor3 = Colors.White
    ImageLabel.ScaleType = Enum.ScaleType.Slice
    ImageLabel.SliceCenter = Rect.new(5, 5, 120, 20)
    ImageLabel.BackgroundTransparency = 1
    ImageLabel.Size = UDim2.new(1, 0, 1, 0)

    return ImageLabel
end