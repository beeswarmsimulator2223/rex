-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.AssetCard
-- Decompile time: 7.57 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local Images = require(CorePackages.Packages.UIBlox).App.ImageSet.Images
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local Colors = require(Parent.Colors)
local Constants = require(Parent.Constants)
local SetDetailsInformation = require(Parent.Actions.SetDetailsInformation)
local getSelectionImageObjectRegular = require(Parent.getSelectionImageObjectRegular)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local LimitedLabel = require(Parent.Components.LimitedLabel)
local UtilityFunctions = require(Parent.UtilityFunctions)
local GetFFlagDisplayCollectiblesIcon = require(Parent.Flags.GetFFlagDisplayCollectiblesIcon)
local GetFFlagIBEnableCollectiblesSystemSupport = require(Parent.Flags.GetFFlagIBEnableCollectiblesSystemSupport)
local v1 = Roact.Component:extend("AssetCard")

function v1.init(a1) -- Line: 24; upvalues: getSelectionImageObjectRegular (val)
    a1.selectedImage = getSelectionImageObjectRegular()
end

function v1.render(a1)
    -- Line: 28
    -- upvalues: Images (val), Roact (val), InspectAndBuyContext (val), GetFFlagDisplayCollectiblesIcon (val)
    -- upvalues: UtilityFunctions (val), GetFFlagIBEnableCollectiblesSystemSupport (val), Constants (val), Colors (val)
    -- upvalues: AppFonts (val), LimitedLabel (val)
    local u20
    local view = a1.props.view
    local equipped = a1.props.equipped
    local assetInfo = a1.props.assetInfo
    local openDetails = a1.props.openDetails
    local assetCardSizeX = a1.props.assetCardSizeX
    local v1 = Images["icons/status/item/limited"]

    if not v1 then
        u20 = Vector2.new(0, 0)
    else
        u20 = v1.ImageRectSize / Images.ImagesResolutionScale

        if not u20 then
            u20 = Vector2.new(0, 0)
        end
    end

    return Roact.createElement(
        InspectAndBuyContext.Consumer,
        {
            render = function(a1_2)
                -- Line: 38
                -- upvalues: view (val), GetFFlagDisplayCollectiblesIcon (upval), UtilityFunctions (upval)
                -- upvalues: assetInfo (val), GetFFlagIBEnableCollectiblesSystemSupport (upval), Constants (upval)
                -- upvalues: u20 (val), Roact (upval), Colors (upval), a1 (val), openDetails (val), assetCardSizeX (val)
                -- upvalues: AppFonts (upval), equipped (val), LimitedLabel (upval)
                local v1 = a1_2[view]
                local v2 = GetFFlagDisplayCollectiblesIcon()
                    and UtilityFunctions.isCollectibles(assetInfo)
                local v3 = nil
                local v4 = nil

                if GetFFlagIBEnableCollectiblesSystemSupport() then
                    v3 = UtilityFunctions.hasLimitedQuantity(assetInfo)
                    v4 = UDim2.new(0, u20.X + (if not UtilityFunctions.isLimited1Point0_LimitedUnique(assetInfo) and not UtilityFunctions.isLimited2Point0_Or_LimitedCollectible(assetInfo) then Constants.LimitedIconFrameSizeXOffset else Constants.LimitedIconFrameSizeXOffset * 2), 0, u20.Y + Constants.LimitedIconFrameSizeYOffset)
                end

                local createElement = Roact.createElement
                local v5 = {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Colors.Gray2,
                    Selectable = true,
                    SelectionImageObject = a1.selectedImage,
                }

                v5[Roact.Event.Activated] = function() -- Line: 66; upvalues: openDetails (upval), assetInfo (upval)
                    openDetails(assetInfo.assetId)
                end

                local v6 = {}
                local createElement_2 = Roact.createElement
                local v7 = {
                    Size = UDim2.new(1, 0, 0, assetCardSizeX),
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Colors.Graphite,
                    Selectable = false,
                    AutoButtonColor = false,
                    Image = "rbxthumb://type=Asset&id=" .. assetInfo.assetId .. "&w=150&h=150",
                }

                v7[Roact.Event.Activated] = function() -- Line: 78; upvalues: openDetails (upval), assetInfo (upval)
                    openDetails(assetInfo.assetId)
                end

                v6.AssetThumbnail = createElement_2("ImageButton", v7)
                v6.AssetNameBackground = Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        Size = UDim2.new(1, 0, 1, -assetCardSizeX),
                        Position = UDim2.new(0, 0, 0, assetCardSizeX),
                        BackgroundColor3 = Color3.fromRGB(44, 45, 47),
                    },
                    {
                        AssetName = Roact.createElement(
                            "TextLabel",
                            {
                                BackgroundTransparency = 1,
                                TextWrapped = true,
                                TextSize = 12,
                                TextScaled = true,
                                Size = UDim2.new(1, -10, 1, -10),
                                TextTruncate = Enum.TextTruncate.AtEnd,
                                Position = UDim2.new(0, 5, 0, 5),
                                Text = assetInfo.name or "",
                                TextXAlignment = Enum.TextXAlignment.Left,
                                TextYAlignment = Enum.TextYAlignment.Center,
                                Font = AppFonts.default:getDefault(),
                                TextColor3 = Color3.new(1, 1, 1),
                            },
                            {
                                UITextSizeConstraint = Roact.createElement(
                                    "UITextSizeConstraint",
                                    {MaxTextSize = v1.AssetTextMaxSize}
                                ),
                            }
                        ),
                    }
                )
                v6.EquippedFrame = Roact.createElement(
                    "ImageLabel",
                    {
                        BackgroundTransparency = 1,
                        ZIndex = 2,
                        Image = "rbxasset://textures/ui/InspectMenu/gr-item-selector.png",
                        Size = UDim2.new(1, 0, 1, 0),
                        Visible = equipped,
                        ImageColor3 = Colors.Green,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = Rect.new(2.5, 2.5, 2.5, 2.5),
                    }
                )
                local createElement_7 = Roact.createElement
                v7 = {
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Image = "rbxasset://textures/ui/InspectMenu/gr-item-selector-triangle.png",
                    Position = UDim2.new(1, -25, 0, 0),
                    Size = UDim2.new(0, 25, 0, 25),
                    Visible = equipped,
                    ImageColor3 = Colors.Green,
                }
                v6.Corner = createElement_7("ImageLabel", v7)
                local v8 = if not GetFFlagIBEnableCollectiblesSystemSupport() then v2 else v3

                if v8 then
                    local createElement_8 = Roact.createElement
                    v7 = {
                        frameSize = if not GetFFlagIBEnableCollectiblesSystemSupport() then
                            UDim2.new(0, u20.X + 18, 0, u20.Y + 4)
                        else
                            v4,
                        framePosition = UDim2.new(0, 16, 0, assetCardSizeX - u20.Y - 20),
                        imageSize = UDim2.new(0, u20.X, 0, u20.Y),
                        imagePosition = UDim2.new(0, 5, 0, 2),
                        textSize = UDim2.new(0, u20.X, 0, u20.Y),
                        textPosition = UDim2.new(0, 5 + u20.X, 0, 2),
                        text = if not GetFFlagIBEnableCollectiblesSystemSupport() then "#" else nil,
                    }
                    v8 = createElement_8(LimitedLabel, v7)
                end

                v6.LimitedLabel = v8

                return createElement("ImageButton", v5, v6)
            end,
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 146
        return {
            view = a1.view,
            equipped = a1.equippedAssets[a2.assetInfo.assetId] == true,
            locale = a1.locale,
        }
    end,
    function(a1) -- Line: 154; upvalues: SetDetailsInformation (val)
        return {
            openDetails = function(a1_2) -- Line: 156; upvalues: a1 (val), SetDetailsInformation (upval)
                a1(SetDetailsInformation(true, a1_2))
            end,
        }
    end
)(v1)