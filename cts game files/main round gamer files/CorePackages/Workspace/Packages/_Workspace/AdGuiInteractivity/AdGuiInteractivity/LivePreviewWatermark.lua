-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.LivePreviewWatermark
-- Decompile time: 2.62 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local Flags = require(script.Parent.Flags)
local u12 = Flags.GetFStringAdGuiLivePreviewWatermark()
local u14 = Flags.GetFStringAdGuiLivePreviewWatermarkV2()
local u16 = Flags.GetFStringLivePreviewPlaceId()
local u18 = Flags.GetFFlagUseV2LivePreviewWatermark()
local v1 = Roact.PureComponent:extend("LivePreviewWatermark")

function v1.init(a1) -- Line: 13
    a1.placeId = tostring(game.PlaceId)
end

function v1.render(a1) -- Line: 17; upvalues: u16 (val), Roact (val), u18 (val), u14 (val), u12 (val)
    local v1

    if not (u16 == a1.placeId) or not a1.props.IsVisible then
        v1 = nil
    else
        local createElement = Roact.createElement
        local v2 = {ZIndex = -999, Transparency = 1, Image = u18 and u14 or u12}
        local v3 = u18 and UDim2.new(1, 0, 1, 0) or UDim2.new(0.5, 0, 0.5, 0)
        v2.Size = v3
        v2.AnchorPoint = Vector2.new(0.5, 0.5)
        v2.Position = UDim2.new(0.5, 0, 0.5, 0)
        v2.ScaleType = Enum.ScaleType.Fit
        v2.ImageTransparency = if not u18 then 0.7 else 0
        v2.Rotation = if not u18 then 15 else 0
        v1 = createElement("ImageLabel", v2) or nil
    end

    return v1
end

return v1