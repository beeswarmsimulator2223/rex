-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.PublishAvatarPrompt.AvatarParts.AvatarItemCard
-- Decompile time: 3.11 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local useStyle = UIBlox.Core.Style.useStyle
local AvatarPartViewport = require(script.Parent.AvatarPartViewport)

return function(a1)
    -- Line: 25
    -- upvalues: useStyle (val), React (val), AvatarPartViewport (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useStyle()
    local Font = v1.Font
    local Theme = v1.Theme
    local asset = a1.asset
    local CaptionHeader = Font.CaptionHeader
    local Color = Theme.TextEmphasis.Color
    local v2 = true

    if typeof(asset) ~= "table" then
        v2 = asset:IsA("MeshPart") or asset:IsA("Accessory") or asset:IsA("Decal")
    end

    assert(v2, "Assert that asset is a table, MeshPart, Accessory, or Decal")

    local bodyName = a1.bodyName
    local partName = a1.partName
    local v3 = nil

    if not bodyName then
        if partName then
            v3 = partName
        end
    elseif partName then
        v3 = bodyName .. "'s " .. partName
    elseif partName then
        v3 = partName
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1),
            LayoutOrder = a1.LayoutOrder,
        },
        {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 5),
                }
            ),
            AvatarPartViewport = React.createElement(
                AvatarPartViewport,
                {
                    LayoutOrder = 1,
                    asset = asset,
                    assetType = a1.assetType,
                    viewportSize = a1.viewportSize,
                }
            ),
            TitleText = v3 ~= nil
                and React.createElement(
                    "TextLabel",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        Text = v3,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        Size = UDim2.new(1, 0, 0, 50),
                        TextColor3 = Color,
                        FontFace = normalizeFontFace(v1.Tokens.Typography.CaptionLarge.Font),
                        TextSize = CaptionHeader.RelativeSize * Font.BaseSize,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    }
                ),
        }
    )
end