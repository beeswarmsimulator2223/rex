-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.Favorites
-- Decompile time: 4.42 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts
local UtilityFunctions = require(Parent.UtilityFunctions)
local GetAssetFavoriteCount = require(Parent.Thunks.GetAssetFavoriteCount)
local GetBundleFavoriteCount = require(Parent.Thunks.GetBundleFavoriteCount)
local GotCurrentFavoriteCount = require(Parent.Selectors.GotCurrentFavoriteCount)
local getSelectionImageObjectRegular = require(Parent.getSelectionImageObjectRegular)
local v1 = Roact.PureComponent:extend("Favorites")

function v1:setText() -- Line: 22; upvalues: UtilityFunctions (val)
    local assetInfo = self.props.assetInfo or {}
    local v1 = assetInfo.parentBundleId ~= nil
    local bundleInfo = self.props.bundleInfo

    if not v1 then
        if assetInfo then
            self.numFavorites = assetInfo.numFavorites
        end

        return
    end

    local v2 = UtilityFunctions.getBundleId(assetInfo)

    if not bundleInfo[v2] then
        return
    end

    self.numFavorites = bundleInfo[v2].numFavorites
end

function v1.init(a1) -- Line: 38; upvalues: getSelectionImageObjectRegular (val)
    a1.numFavorites = ""
    a1.selectionImageObject = getSelectionImageObjectRegular()
end

function v1.willUpdate(a1, a2) -- Line: 43; upvalues: UtilityFunctions (val)
    local getAssetFavoriteCount = a1.props.getAssetFavoriteCount
    local getBundleFavoriteCount = a1.props.getBundleFavoriteCount

    if a2.assetInfo then
        local assetInfo = a2.assetInfo
        local u10 = assetInfo.parentBundleId ~= nil

        if not a2.gotCurrentFavoriteCount then
            coroutine.wrap(function()
                -- Line: 58
                -- upvalues: u10 (val), getAssetFavoriteCount (val), assetInfo (val), UtilityFunctions (upval)
                -- upvalues: getBundleFavoriteCount (val)
                if not u10 then
                    getAssetFavoriteCount(assetInfo.assetId)
                    return
                end

                getBundleFavoriteCount((UtilityFunctions.getBundleId(assetInfo)))
            end)()
        end
    end
end

function v1.render(a1) -- Line: 70; upvalues: Roact (val), AppFonts (val)
    a1:setText()
    return Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 16)},
        {
            FavoriteIcon = Roact.createElement(
                "ImageButton",
                {
                    Selectable = false,
                    BackgroundTransparency = 1,
                    Image = "rbxasset://textures/ui/InspectMenu/ico_favorite.png",
                    Size = UDim2.new(0, 16, 0, 16),
                    SelectionImageObject = a1.selectionImageObject,
                }
            ),
            FavoriteText = Roact.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    TextSize = 12,
                    Size = UDim2.new(1, -16, 1, 0),
                    Position = UDim2.new(0, 21, 0, 0),
                    Text = a1.numFavorites or "",
                    Font = AppFonts.default:getDefault(),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = Color3.new(1, 1, 1),
                }
            ),
        }
    )
end

function v1.shouldUpdate(a1, a2) -- Line: 98
    if not a2.detailsInformation.viewingDetails then
        return false
    end

    return true
end

return RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 106; upvalues: GotCurrentFavoriteCount (val)
        return {
            detailsInformation = a1.detailsInformation,
            assetInfo = a1.assets[a1.detailsInformation.assetId],
            bundleInfo = a1.bundles,
            gotCurrentFavoriteCount = GotCurrentFavoriteCount(a1),
        }
    end,
    function(a1) -- Line: 115; upvalues: GetAssetFavoriteCount (val), GetBundleFavoriteCount (val)
        return {
            getAssetFavoriteCount = function(a1_2) -- Line: 117; upvalues: a1 (val), GetAssetFavoriteCount (upval)
                a1(GetAssetFavoriteCount(a1_2))
            end,
            getBundleFavoriteCount = function(a1_2) -- Line: 120; upvalues: a1 (val), GetBundleFavoriteCount (upval)
                a1(GetBundleFavoriteCount(a1_2))
            end,
        }
    end
)(v1)