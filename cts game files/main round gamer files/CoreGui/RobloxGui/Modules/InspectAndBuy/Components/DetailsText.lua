-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.DetailsText
-- Decompile time: 6.71 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Cryo = require(CorePackages.Packages.Cryo)
local UIBlox = require(CorePackages.Packages.UIBlox)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local Images = UIBlox.App.ImageSet.Images
local IconSize = UIBlox.App.Constant.IconSize
local Notification = require(Parent.Components.Notification)
local Favorites = require(Parent.Components.Favorites)
local UtilityFunctions = require(Parent.UtilityFunctions)
local Colors = require(Parent.Colors)
local Constants = require(Parent.Constants)
local getSelectionImageObjectRegular = require(Parent.getSelectionImageObjectRegular)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local u60 = Images["icons/status/premium"]
local v1 = Roact.PureComponent:extend("DetailsText")

function v1.init(a1) -- Line: 29; upvalues: getSelectionImageObjectRegular (val)
    a1.name = ""
    a1.creator = ""
    a1.selectedImage = getSelectionImageObjectRegular()
end

function v1:setText() -- Line: 39; upvalues: UtilityFunctions (val)
    local assetInfo = self.props.assetInfo or {}
    local v1 = assetInfo.parentBundleId ~= nil
    local bundleInfo = self.props.bundleInfo or {}

    if not v1 then
        if assetInfo then
            self.name = assetInfo.name or ""
            self.creator = assetInfo.creatorName or ""
        end

        return
    end

    local v2 = UtilityFunctions.getBundleId(assetInfo)

    if not bundleInfo[v2] then
        return
    end

    self.name = bundleInfo[v2].name or ""
    self.creator = bundleInfo[v2].creatorName or ""
end

function v1.render(a1)
    -- Line: 58
    -- upvalues: IconSize (val), Constants (val), UtilityFunctions (val), Roact (val), InspectAndBuyContext (val)
    -- upvalues: Notification (val), Cryo (val), u60 (val), AppFonts (val), Colors (val), Favorites (val)
    local u36
    a1:setText()

    local view = a1.props.view
    local showFavoritesCount = a1.props.showFavoritesCount
    local assetInfo = a1.props.assetInfo or {}
    local v1 = assetInfo.parentBundleId ~= nil
    local v2 = a1.props.assetBundles[assetInfo.assetId]
    local v3 = v1 and #v2 > 1
    local u31 = assetInfo.premiumPricing ~= nil

    if not u31 then
        u36 = 0
    else
        u36 = IconSize.Regular + 5

        if not u36 then
            u36 = 0
        end
    end

    local localPlayerModel = false

    if Constants.LayeredAssetTypes[assetInfo.assetTypeId] ~= nil then
        localPlayerModel = a1.props.localPlayerModel
            and a1.props.localPlayerModel.Humanoid.RigType
                == Enum.HumanoidRigType.R6
    end

    local v4 = UtilityFunctions.isLimited1Point0(assetInfo)
    local MultipleBundleNoticeKey = nil

    if v3 then
        MultipleBundleNoticeKey = Constants.NotificationKeys.MultipleBundleNoticeKey
    elseif v1 then
        MultipleBundleNoticeKey = Constants.NotificationKeys.SingleBundleNoticeKey
    elseif v4 then
        MultipleBundleNoticeKey = Constants.NotificationKeys.LimitedItemNoticeKey
    elseif localPlayerModel then
        MultipleBundleNoticeKey = Constants.NotificationKeys.LayeredClothingOnR6Key
    end

    return (Roact.createElement(
        InspectAndBuyContext.Consumer,
        {
            render = function(a1_2)
                -- Line: 87
                -- upvalues: view (val), Roact (upval), MultipleBundleNoticeKey (ref), Notification (upval), u31 (val)
                -- upvalues: Cryo (upval), u60 (upval), IconSize (upval), u36 (val), a1 (val), AppFonts (upval)
                -- upvalues: Colors (upval), showFavoritesCount (val), Favorites (upval)
                local v1 = a1_2[view]
                local createElement = Roact.createElement
                local v2 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Position = v1.DetailsFramePosition,
                    Size = UDim2.new(1, 0, 0, 131),
                }
                local v3 = {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            VerticalAlignment = Enum.VerticalAlignment.Top,
                            FillDirection = Enum.FillDirection.Vertical,
                        }
                    ),
                }
                v3.Notification = MultipleBundleNoticeKey
                    and Roact.createElement(
                        Notification,
                        {noticeKey = MultipleBundleNoticeKey}
                    )
                local createElement_4 = Roact.createElement
                local v4 = {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, -10, 0, 50)}
                local v5 = {}
                local v6 = u31
                    and Roact.createElement(
                        "ImageLabel",
                        Cryo.Dictionary.join(
                            u60,
                            {
                                BackgroundTransparency = 1,
                                AnchorPoint = Vector2.new(0, 0.5),
                                Position = UDim2.new(0, 0, 0.5, 0),
                                Size = UDim2.new(0, IconSize.Regular, 0, IconSize.Regular),
                                ImageColor3 = Color3.new(1, 1, 1),
                            }
                        )
                    )
                    or nil
                v5.PremiumIcon = v6
                v5.PlayerName = Roact.createElement(
                    "TextLabel",
                    {
                        BackgroundTransparency = 1,
                        LayoutOrder = 1,
                        TextScaled = true,
                        TextSize = 20,
                        Position = UDim2.new(0, u36, 0, 0),
                        Size = UDim2.new(1, u36, 0, 50),
                        Text = a1.name or "",
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Center,
                        Font = AppFonts.default:getBold(),
                        TextColor3 = Colors.White,
                    },
                    {
                        UITextSizeConstraint = Roact.createElement(
                            "UITextSizeConstraint",
                            {MaxTextSize = 32}
                        ),
                    }
                )
                local v7 = createElement_4("Frame", v4, v5)
                    or Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            TextScaled = true,
                            TextSize = 20,
                            Size = UDim2.new(1, -10, 0, 50),
                            Text = a1.name or "",
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Center,
                            Font = AppFonts.default:getBold(),
                            TextColor3 = Colors.White,
                        },
                        {
                            UITextSizeConstraint = Roact.createElement(
                                "UITextSizeConstraint",
                                {MaxTextSize = 32}
                            ),
                        }
                    )
                v3.AssetName = v7
                v3.FavoriteContainer = showFavoritesCount and Roact.createElement(Favorites)

                return createElement("Frame", v2, v3)
            end,
        }
    ))
end

return RoactRodux.connect(function(a1, a2) -- Line: 158
    return {
        view = a1.view,
        locale = a1.locale,
        assetInfo = a1.assets[a1.detailsInformation.assetId],
        bundleInfo = a1.bundles,
        assetBundles = a1.assetBundles,
        showFavoritesCount = not a1.isSubjectToChinaPolicies,
    }
end)(v1)