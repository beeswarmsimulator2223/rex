-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.DetailsThumbnail
-- Decompile time: 7.36 ms

local CorePackages = game:GetService("CorePackages")
local Images = require(CorePackages.Packages.UIBlox).App.ImageSet.Images
local Parent = script.Parent.Parent
local LimitedLabel = require(Parent.Components.LimitedLabel)
local Constants = require(Parent.Constants)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UtilityFunctions = require(Parent.UtilityFunctions)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local GetFFlagDisplayCollectiblesIcon = require(Parent.Flags.GetFFlagDisplayCollectiblesIcon)
local GetFFlagIBEnableCollectiblesSystemSupport = require(Parent.Flags.GetFFlagIBEnableCollectiblesSystemSupport)
local u55 = game:DefineFastFlag("FixBundleThumbnailOnDetailPage", false)
local v1 = Roact.PureComponent:extend("DetailsThumbnail")

local function isPartOfBundleAndOffsale(a1) -- Line: 24
    local v1

    if not a1 then
        v1 = false
    else
        v1 = true

        if a1.parentBundleId == nil then
            v1 = false
        end
    end

    return v1
end

function v1:getUrl() -- Line: 28; upvalues: UtilityFunctions (val), u55 (val)
    local v1
    local assetInfo = self.props.assetInfo
    local detailsInformation = self.props.detailsInformation
    local bundles = self.props.bundles
    local v2 = UtilityFunctions.getBundleId(assetInfo)

    if not assetInfo then
        v1 = false
    else
        v1 = true

        if assetInfo.parentBundleId == nil then
            v1 = false
        end
    end

    if v1 and bundles[v2] and bundles[v2].costumeId then
        if u55 then
            return "rbxthumb://type=BundleThumbnail&id=" .. (tostring(v2)) .. "&w=420&h=420"
        end

        return "rbxthumb://type=Outfit&id=" .. bundles[v2].costumeId .. "&w=420&h=420"
    end

    return "rbxthumb://type=Asset&id=" .. detailsInformation.assetId .. "&w=420&h=420"
end

function v1.render(a1)
    -- Line: 53
    -- upvalues: Images (val), Roact (val), InspectAndBuyContext (val), GetFFlagDisplayCollectiblesIcon (val)
    -- upvalues: UtilityFunctions (val), GetFFlagIBEnableCollectiblesSystemSupport (val), Constants (val)
    -- upvalues: RobloxTranslator (val), LimitedLabel (val)
    local u20
    local view = a1.props.view
    local detailsInformation = a1.props.detailsInformation
    local tryingOnInfo = a1.props.tryingOnInfo
    local locale = a1.props.locale
    local assetInfo = a1.props.assetInfo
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
                -- Line: 63
                -- upvalues: view (val), GetFFlagDisplayCollectiblesIcon (upval), UtilityFunctions (upval)
                -- upvalues: assetInfo (val), GetFFlagIBEnableCollectiblesSystemSupport (upval), Constants (upval)
                -- upvalues: u20 (val), RobloxTranslator (upval), locale (val), Roact (upval), tryingOnInfo (val)
                -- upvalues: detailsInformation (val), a1 (val), LimitedLabel (upval)
                local v1 = a1_2[view]
                local v2 = GetFFlagDisplayCollectiblesIcon()
                    and UtilityFunctions.isCollectibles(assetInfo)
                local v3 = nil
                local v4 = nil
                local v5 = nil

                if GetFFlagIBEnableCollectiblesSystemSupport() and assetInfo then
                    v3 = UtilityFunctions.hasLimitedQuantity(assetInfo)
                    local v6 = UtilityFunctions.isLimited1Point0_LimitedUnique(assetInfo)
                        or UtilityFunctions.isLimited2Point0_Or_LimitedCollectible(assetInfo)
                    v4 = UDim2.new(0, u20.X + (if not v6 then Constants.LimitedIconFrameSizeXOffset else Constants.LimitedIconFrameSizeXOffset * 2), 0, u20.Y + Constants.LimitedIconFrameSizeYOffset)
                    v5 = if not v6 then
                        "    "
                            .. RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Label.LimitedItems", locale)
                    else
                        "#"
                            .. "    "
                                .. RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Label.LimitedItems", locale)
                end

                local createElement = Roact.createElement
                local v7 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Position = v1.DetailsThumbnailFramePosition,
                }
                local new_2 = UDim2.new
                local v8 = 0
                v7.Size = new_2(1, 0, v8, GetFFlagDisplayCollectiblesIcon() and Constants.DetailsThumbnailFrameHeight or 300)
                v7.Visible = not tryingOnInfo.tryingOn
                local v9 = {}
                local viewingDetails = detailsInformation.viewingDetails
                    and Roact.createElement(
                        "ImageLabel",
                        {
                            BackgroundTransparency = 1,
                            Position = v1.DetailsThumbnailPosition,
                            AnchorPoint = v1.DetailsThumbnailAnchorPoint,
                            Size = UDim2.new(1, 0, 1, 0),
                            Image = a1:getUrl(),
                        },
                        {
                            AspectRatioConstraint = Roact.createElement(
                                "UIAspectRatioConstraint",
                                {
                                    AspectRatio = 1,
                                    AspectType = Enum.AspectType.FitWithinMaxSize,
                                    DominantAxis = v1.DetailsThumbnailARDominantAxis,
                                }
                            ),
                        }
                    )
                v9.Thumbnail = viewingDetails
                local v10 = if not GetFFlagIBEnableCollectiblesSystemSupport() then v2 else v3

                if v10 then
                    local createElement_4 = Roact.createElement
                    v8 = {
                        frameSize = if not GetFFlagIBEnableCollectiblesSystemSupport() then
                            UDim2.new(0, u20.X + 18, 0, u20.Y + 6)
                        else
                            v4,
                        framePosition = UDim2.new(0, 0, 0, Constants.DetailsThumbnailFrameHeight - u20.Y - 8),
                        imageSize = UDim2.new(0, u20.X, 0, u20.Y),
                        imagePosition = UDim2.new(0, 4, 0, 3),
                        textSize = UDim2.new(0, 4 + u20.X, 0, u20.Y),
                        textPosition = UDim2.new(0, 5 + u20.X, 0, 3),
                        text = if not GetFFlagIBEnableCollectiblesSystemSupport() then
                            "#"
                                .. "    "
                                    .. RobloxTranslator:FormatByKeyForLocale("InGame.InspectMenu.Label.LimitedItems", locale)
                        else
                            v5,
                    }
                    v10 = createElement_4(LimitedLabel, v8)
                end

                v9.LimitedLabel = v10

                return createElement("Frame", v7, v9)
            end,
        }
    )
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 138
    return {
        view = a1.view,
        tryingOnInfo = a1.tryingOnInfo,
        detailsInformation = a1.detailsInformation,
        assetInfo = a1.assets[a1.detailsInformation.assetId],
        locale = a1.locale,
        bundles = a1.bundles,
    }
end)(v1)