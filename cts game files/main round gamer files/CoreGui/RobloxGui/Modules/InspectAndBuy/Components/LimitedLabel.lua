-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.LimitedLabel
-- Decompile time: 2.93 ms

local CorePackages = game:GetService("CorePackages")
local Parent_2 = script.Parent.Parent
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local UIBlox = require(CorePackages.Packages.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Roact = require(CorePackages.Packages.Roact)
local v1 = Roact.PureComponent:extend("LimitedLabel")
local GetFFlagIBEnableCollectiblesSystemSupport = require(Parent_2.Flags.GetFFlagIBEnableCollectiblesSystemSupport)

function v1.render(a1)
    -- Line: 21
    -- upvalues: Images (val), Roact (val), ImageSetLabel (val), GetFFlagIBEnableCollectiblesSystemSupport (val)
    -- upvalues: AppFonts (val)
    local frameSize = a1.props.frameSize
    local framePosition = a1.props.framePosition
    local imageSize = a1.props.imageSize
    local imagePosition = a1.props.imagePosition
    local textSize = a1.props.textSize
    local textPosition = a1.props.textPosition
    local text = a1.props.text
    local v1 = Images["icons/status/item/limited"]
    local createElement = Roact.createElement
    local v2 = {
        BorderSizePixel = 0,
        LayoutOrder = 3,
        Size = frameSize,
        Position = framePosition,
        BackgroundColor3 = Color3.fromRGB(120, 120, 120),
    }
    local v3 = {
        Corner = Roact.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, 8)}
        ),
    }
    v3.CollectiblesIcon = Roact.createElement(
        ImageSetLabel,
        {
            BackgroundTransparency = 1,
            ZIndex = 2,
            Visible = true,
            Position = imagePosition,
            Size = imageSize,
            Image = v1,
        }
    )
    v3.CollectiblesText = if not GetFFlagIBEnableCollectiblesSystemSupport() or text then
        Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextSize = 12,
                Position = textPosition,
                Size = textSize,
                Text = text,
                Font = AppFonts.default:getDefault(),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = Color3.new(1, 1, 1),
            }
        )
    else
        nil

    return createElement("Frame", v2, v3)
end

return v1