-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.NoInventoryNotice
-- Decompile time: 2.60 ms

local CorePackages = game:GetService("CorePackages")
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local Parent_2 = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Colors = require(Parent_2.Colors)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local v1 = Roact.PureComponent:extend("NoInventoryNotice")

function v1.render(a1) -- Line: 13; upvalues: Roact (val), Colors (val), AppFonts (val), RobloxTranslator (val)
    local locale = a1.props.locale
    local assets = a1.props.assets
    local isLoaded = a1.props.isLoaded
    local createElement = Roact.createElement
    local v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v2 = false

    if next(assets) == nil then
        v2 = isLoaded
    end

    v1.Visible = v2

    return createElement(
        "Frame",
        v1,
        {
            UIListLayout = Roact.createElement(
                "UIListLayout",
                {
                    Padding = UDim.new(0, 15),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            NotWearingImage = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Image = "rbxasset://textures/ui/InspectMenu/ico_isnt-wearing.png",
                    AnchorPoint = Vector2.new(0.5, 0),
                    Size = UDim2.new(0.25, 0, 0.25, 0),
                    ImageColor3 = Colors.White,
                },
                {
                    UIAspectRatioConstraint = Roact.createElement(
                        "UIAspectRatioConstraint",
                        {AspectRatio = 1}
                    ),
                }
            ),
            NotWearingText = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    TextScaled = true,
                    TextSize = 20,
                    TextWrapped = true,
                    Size = UDim2.new(0.8, 0, 0.3, 0),
                    Font = AppFonts.default:getDefault(),
                    Text = RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Description.NoInventoryNotice", locale),
                    TextColor3 = Colors.White,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Top,
                },
                {
                    UITextSizeConstraint = Roact.createElement(
                        "UITextSizeConstraint",
                        {MaxTextSize = 20}
                    ),
                }
            ),
        }
    )
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 62
    return {assets = a1.assets, locale = a1.locale, isLoaded = a1.isLoaded}
end)(v1)