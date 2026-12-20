-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.AssetDetails
-- Decompile time: 17.51 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local DetailsText = require(Parent.Components.DetailsText)
local DetailsThumbnail = require(Parent.Components.DetailsThumbnail)
local DetailsDescription = require(Parent.Components.DetailsDescription)
local DetailsButtons = require(Parent.Components.DetailsButtons)
local TryOnViewport = require(Parent.Components.TryOnViewport)
local OpenOverlay = require(Parent.Actions.OpenOverlay)
local Overlay = require(Parent.Enums.Overlay)
local GetAssetBundles = require(Parent.Thunks.GetAssetBundles)
local ReportOpenDetailsPage = require(Parent.Thunks.ReportOpenDetailsPage)
local GetEconomyProductInfo = require(Parent.Thunks.GetEconomyProductInfo)
local GetCollectibleResellableInstances = require(Parent.Thunks.GetCollectibleResellableInstances)
local Colors = require(Parent.Colors)
local Constants = require(Parent.Constants)
local UtilityFunctions = require(Parent.UtilityFunctions)
local tutils = require(CorePackages.Packages.tutils)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local ItemInfoList = require(CorePackages.Workspace.Packages.ItemDetails).ItemInfoList
local AttributionConstants = require(Parent.AttributionConstants)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local GetFFlagDisplayCollectiblesIcon = require(Parent.Flags.GetFFlagDisplayCollectiblesIcon)
local GetItemDetails = require(Parent.Thunks.GetItemDetails)
local SetAssetFromBundleInfo = require(Parent.Actions.SetAssetFromBundleInfo)
local Modules = CoreGui.RobloxGui.Modules
local Theme = require(Modules.Settings.Theme)
local ControllerBarHeight = require(CoreGui.RobloxGui.Modules.InGameMenuConstants).ControllerBarHeight
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local v1 = Roact.PureComponent:extend("AssetDetails")

function v1:setScrollingEnabled(a2) -- Line: 48
    if self.state.scrollingEnabled ~= a2 then
        self:setState({scrollingEnabled = a2})
    end
end

function v1:getInfoRowProps()
    -- Line: 58
    -- upvalues: RobloxTranslator (val), AttributionConstants (val), Overlay (val), Roact (val), Constants (val)
    local v1, v2
    local assetInfo = self.props.assetInfo or {}
    local locale = self.props.locale
    local v3 = assetInfo.parentBundleId ~= nil
    local v4 = {
        LayoutOrder = 1,
        Selectable = false,
        infoName = RobloxTranslator:FormatByKeyForLocale("Feature.Catalog.Label.Filter.Creator", locale),
        infoData = assetInfo.creatorName or "",
        hasVerifiedBadge = assetInfo.creatorHasVerifiedBadge,
    }
    local v5 = nil
    local creatingUniverseId = assetInfo.creatingUniverseId

    if creatingUniverseId then
        local u28 = self.props.creatingExperiences[creatingUniverseId]

        if u28 and AttributionConstants.ShowPlayableAttributionMapper[u28.playabilityStatus] then
            v2 = u28.name or ""
            v1 = {
                infoName = RobloxTranslator:FormatByKeyForLocale("Feature.Catalog.Label.Attribution", locale),
                infoData = v2,
                onActivate = function() -- Line: 91; upvalues: self (val), Overlay (upval), u28 (val)
                    self.props.openOverlay(Overlay.AttributionTraversal, u28)
                end,
                LayoutOrder = 2,
            }
            v1[Roact.Ref] = self.attributionRef
            v1.Selectable = true
            v5 = v1
        end
    end

    local v6 = nil

    if not v3 then
        v2 = Constants.AssetCategoriesLocalized[Constants.AssetTypeIdToCategory[assetInfo.assetTypeId]]
        v1 = Constants.AssetTypeIdToTypeLocalized[assetInfo.assetTypeId]

        if v2 and v1 then
            v6 = (RobloxTranslator:FormatByKeyForLocale(v2, locale))
                .. " | " .. (RobloxTranslator:FormatByKeyForLocale(v1, locale))
        end
    else
        v6 = RobloxTranslator:FormatByKeyForLocale("Feature.Catalog.Label.Bundle", locale)
    end

    return {
        v4,
        v5,
        {
            LayoutOrder = 3,
            Selectable = false,
            infoName = RobloxTranslator:FormatByKeyForLocale("Feature.Catalog.Label.CategoryType", locale),
            infoData = v6,
        },
    }
end

function v1.init(a1) -- Line: 135; upvalues: Roact (val)
    a1.state = {scrollingEnabled = true}
    a1.attributionRef = Roact.createRef()
end

function v1.willUpdate(a1, a2) -- Line: 143; upvalues: UtilityFunctions (val), tutils (val)
    if UtilityFunctions.isCollectibles(a1.props.assetInfo) then
        local collectibleItemId = a1.props.assetInfo.collectibleItemId
        local resellableInstances = a1.props.resellableInstances
        local resellableInstances_2 = a2.resellableInstances

        if resellableInstances
            and resellableInstances[collectibleItemId]
            and resellableInstances_2
            and resellableInstances_2[collectibleItemId]
            and (tutils.fieldCount(resellableInstances[collectibleItemId]))
                ~= tutils.fieldCount(resellableInstances_2[collectibleItemId]) then
            a1:setState({})
        end
    end

    local assetInfo = a1.props.assetInfo and a1.props.assetInfo.parentBundleId
    local bundles = a1.props.bundles
    local bundles_2 = a2.bundles

    if assetInfo
        and bundles
        and bundles[assetInfo]
        and bundles_2
        and bundles_2[assetInfo]
        and bundles_2[assetInfo] ~= bundles[assetInfo] then
        a1.props.setAssetFromBundleInfo(a1.props.assetInfo.assetId, bundles_2[assetInfo])
    end
end

function v1.didUpdate(a1, a2) -- Line: 176; upvalues: UtilityFunctions (val)
    local reportOpenDetailsPage = a1.props.reportOpenDetailsPage
    local assetInfo_2 = a1.props.assetInfo
    local assetInfo = a2.assetInfo

    if assetInfo_2 and assetInfo_2 ~= assetInfo then
        local Asset, assetId, v1
        local bundles = a1.props.bundles
        local v2 = assetInfo_2.parentBundleId ~= nil and UtilityFunctions.getBundleId(assetInfo_2)

        if v1 then
            if v1 and bundles[v2].owned == nil then
                assetId = assetInfo_2.assetId
                Asset = Enum.AvatarItemType.Asset

                if v1 then
                    assetId = v2
                    Asset = Enum.AvatarItemType.Bundle
                end

                a1.props.getItemDetails(assetId, Asset)
            end
        elseif assetInfo_2.owned == nil or v1 and bundles[v2].owned == nil then
            assetId = assetInfo_2.assetId
            Asset = Enum.AvatarItemType.Asset

            if v1 then
                assetId = v2
                Asset = Enum.AvatarItemType.Bundle
            end

            a1.props.getItemDetails(assetId, Asset)
        end
    end

    local viewingDetails = a1.props.detailsInformation.viewingDetails
        and not a2.detailsInformation.viewingDetails

    if viewingDetails then
        reportOpenDetailsPage(assetInfo_2)
    end
end

function v1.render(a1)
    -- Line: 214
    -- upvalues: Images (val), Roact (val), InspectAndBuyContext (val), GetFFlagDisplayCollectiblesIcon (val)
    -- upvalues: UtilityFunctions (val), Players (val), tutils (val), ControllerBarHeight (val), Theme (val)
    -- upvalues: Colors (val), DetailsButtons (val), DetailsThumbnail (val), isInExperienceUIVREnabled (val)
    -- upvalues: TryOnViewport (val), DetailsText (val), ImageSetLabel (val), RobloxTranslator (val), AppFonts (val)
    -- upvalues: DetailsDescription (val), ItemInfoList (val)
    local u24
    local view = a1.props.view
    local detailsInformation = a1.props.detailsInformation
    local assetInfo = a1.props.assetInfo

    if not assetInfo then
        assetInfo = {}
    end

    local localPlayerModel = a1.props.localPlayerModel
    local scrollingEnabled = a1.state.scrollingEnabled
    local locale = a1.props.locale
    local u16 = Images["icons/status/item/owned"]

    if not u16 then
        u24 = Vector2.new(0, 0)
    else
        u24 = u16.ImageRectSize / Images.ImagesResolutionScale

        if not u24 then
            u24 = Vector2.new(0, 0)
        end
    end

    return Roact.createElement(
        InspectAndBuyContext.Consumer,
        {
            render = function(a1_2)
                -- Line: 225
                -- upvalues: view (val), GetFFlagDisplayCollectiblesIcon (upval), UtilityFunctions (upval)
                -- upvalues: assetInfo (val), a1 (val), Players (upval), tutils (upval), ControllerBarHeight (upval)
                -- upvalues: Theme (upval), Roact (upval), Colors (upval), detailsInformation (val)
                -- upvalues: DetailsButtons (upval), localPlayerModel (val), scrollingEnabled (val)
                -- upvalues: DetailsThumbnail (upval), isInExperienceUIVREnabled (upval), TryOnViewport (upval)
                -- upvalues: DetailsText (upval), u24 (val), ImageSetLabel (upval), u16 (val), RobloxTranslator (upval)
                -- upvalues: locale (val), AppFonts (upval), DetailsDescription (upval), ItemInfoList (upval)
                local v1 = a1_2[view]
                local v2 = 0
                local v3 = GetFFlagDisplayCollectiblesIcon()
                    and UtilityFunctions.isCollectibles(assetInfo)
                local v4 = 0

                if v3 then
                    local getCollectibleResellableInstances = a1.props.getCollectibleResellableInstances
                    local resellableInstances = a1.props.resellableInstances

                    getCollectibleResellableInstances(assetInfo.collectibleItemId, Players.LocalPlayer and Players.LocalPlayer.UserId)

                    v4 = resellableInstances
                        and resellableInstances[assetInfo.collectibleItemId]
                            and tutils.fieldCount(resellableInstances[assetInfo.collectibleItemId])
                        or 0
                end

                local v5 = UtilityFunctions.isLimited2Point0_Or_LimitedCollectible(assetInfo)

                if a1.props.gamepadEnabled then
                    v2 = -1 * ControllerBarHeight
                end

                v2 = v2 + -Theme.DefaultCornerRadius.Offset
                local createElement = Roact.createElement
                local v6 = {
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Position = UDim2.new(0, v1.BorderPaddingSize, 0, 0),
                }
                v6.Size = UDim2.new(1, -(2 * v1.BorderPaddingSize), 1, v2)
                v6.BackgroundColor3 = Colors.Carbon
                v6.Visible = detailsInformation.viewingDetails
                local v7 = {
                    DetailsButtons = Roact.createElement(
                        DetailsButtons,
                        {localPlayerModel = localPlayerModel}
                    ),
                }
                local createElement_3 = Roact.createElement
                local v8 = {
                    BackgroundTransparency = 1,
                    ScrollBarThickness = 0,
                    Selectable = false,
                    Size = UDim2.new(1, 0, 1, -55),
                    ScrollingEnabled = scrollingEnabled,
                    CanvasSize = UDim2.new(1, 0, 0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                }
                local v9 = {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Padding = UDim.new(0, 10),
                        }
                    ),
                    DetailsThumbnail = Roact.createElement(DetailsThumbnail),
                }
                v9.TryOnViewport = if not isInExperienceUIVREnabled then
                    localPlayerModel
                        and Roact.createElement(
                            TryOnViewport,
                            {
                                localPlayerModel = localPlayerModel,
                                setScrollingEnabled = function(a1_2) -- Line: 286; upvalues: a1 (upval)
                                    a1:setScrollingEnabled(a1_2)
                                end,
                            }
                        )
                else
                    if not detailsInformation.viewingDetails or not localPlayerModel then
                        nil
                    else
                        Roact.createElement(
                            TryOnViewport,
                            {
                                localPlayerModel = localPlayerModel,
                                setScrollingEnabled = function(a1_2) -- Line: 279; upvalues: a1 (upval)
                                    a1:setScrollingEnabled(a1_2)
                                end,
                            }
                        )
                v9.DetailsText = Roact.createElement(
                    DetailsText,
                    {localPlayerModel = localPlayerModel}
                )
                v9.ItemOwnedLabelContainer = v5
                    and Roact.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            LayoutOrder = 3,
                            Size = UDim2.new(1, 0, 0, u24.Y + 20),
                            BackgroundColor3 = Color3.fromRGB(57, 59, 61),
                        },
                        {
                            Corner = Roact.createElement(
                                "UICorner",
                                {CornerRadius = UDim.new(0, 8)}
                            ),
                            OwnedIcon = Roact.createElement(
                                ImageSetLabel,
                                {
                                    BackgroundTransparency = 1,
                                    BorderSizePixel = 0,
                                    Size = UDim2.new(0, u24.X, 0, u24.Y),
                                    Position = UDim2.new(0, 12, 0, 10),
                                    Image = u16,
                                }
                            ),
                            ItemOwnedLabel = Roact.createElement(
                                "TextLabel",
                                {
                                    TextSize = 12,
                                    BackgroundTransparency = 1,
                                    Size = UDim2.new(0, u24.X, 0, u24.Y),
                                    Position = UDim2.new(0, u24.X + 60, 0, 10),
                                    Text = RobloxTranslator:FormatByKeyForLocale(
                                        "InGame.InspectMenu.Label.OwnedItems",
                                        locale,
                                        {QUANTITY = tostring(v4)}
                                    ),
                                    Font = AppFonts.default:getDefault(),
                                    TextColor3 = Color3.new(1, 1, 1),
                                }
                            ),
                        }
                    )
                v9.DetailsDescription = Roact.createElement(DetailsDescription)
                v9.ItemInfoList = Roact.createElement(
                    ItemInfoList,
                    {LayoutOrder = 5, rowData = a1:getInfoRowProps()}
                )
                v7.Container = createElement_3("ScrollingFrame", v8, v9)

                return createElement("Frame", v6, v7)
            end,
        }
    )
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 335
        return {
            view = a1.view,
            detailsInformation = a1.detailsInformation,
            assetInfo = a1.assets[a1.detailsInformation.assetId],
            bundles = a1.bundles,
            gamepadEnabled = a1.gamepadEnabled,
            locale = a1.locale,
            resellableInstances = a1.collectibleResellableInstances,
            creatingExperiences = a1.creatingExperiences,
        }
    end,
    function(a1)
        -- Line: 348
        -- upvalues: GetAssetBundles (val), GetEconomyProductInfo (val), ReportOpenDetailsPage (val)
        -- upvalues: GetCollectibleResellableInstances (val), OpenOverlay (val), GetItemDetails (val)
        -- upvalues: SetAssetFromBundleInfo (val)
        return {
            getAssetBundles = function(a1_2) -- Line: 350; upvalues: a1 (val), GetAssetBundles (upval)
                a1(GetAssetBundles(a1_2))
            end,
            getEconomyProductInfo = function(a1_2, a2, a3) -- Line: 353; upvalues: a1 (val), GetEconomyProductInfo (upval)
                a1(GetEconomyProductInfo(a1_2, a2, a3))
            end,
            reportOpenDetailsPage = function(a1_2) -- Line: 356; upvalues: a1 (val), ReportOpenDetailsPage (upval)
                a1(ReportOpenDetailsPage(a1_2))
            end,
            getCollectibleResellableInstances = function(a1_2, a2) -- Line: 359; upvalues: a1 (val), GetCollectibleResellableInstances (upval)
                a1(GetCollectibleResellableInstances(a1_2, a2))
            end,
            openOverlay = function(a1_2, a2) -- Line: 362; upvalues: a1 (val), OpenOverlay (upval)
                a1(OpenOverlay(a1_2, a2))
            end,
            getItemDetails = function(a1_2, a2) -- Line: 365; upvalues: a1 (val), GetItemDetails (upval)
                a1(GetItemDetails(a1_2, a2))
            end,
            setAssetFromBundleInfo = function(a1_2, a2) -- Line: 368; upvalues: a1 (val), SetAssetFromBundleInfo (upval)
                a1(SetAssetFromBundleInfo(a1_2, a2))
            end,
        }
    end
)(v1)