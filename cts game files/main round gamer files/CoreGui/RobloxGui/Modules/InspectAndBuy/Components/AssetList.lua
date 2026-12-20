-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.AssetList
-- Decompile time: 12.91 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local Cryo = require(CorePackages.Packages.Cryo)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Skeleton = (require(CorePackages.Packages.Foundation)).Skeleton
local AssetCard = require(Parent.Components.AssetCard)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local SetAssetFromBundleInfo = require(Parent.Actions.SetAssetFromBundleInfo)
local u46 = Roact.PureComponent:extend("AssetList")

function u46:calculateCanvasSize(a2, a3, a4) -- Line: 22
    local current = self.gridFrameRef.current
    local v1 = self.props.views[self.props.view]

    if current then
        local v2 = v1.TopSizeY + 15
        local v3 = (math.ceil(a3 / a2)) * (a4 + 10) + v2
        current.Parent.CanvasSize = UDim2.new(1, 0, 0, v3)
    end
end

function u46.init(a1) -- Line: 35; upvalues: Roact (val)
    local v1 = a1.props.views[a1.props.view]
    a1.gridFrameRef = Roact.createRef()
    a1.state = {
        assetCardsLoaded = false,
        assetCardSizeX = v1.AssetCardMaxSizeX,
        assetCardSizeY = v1.AssetCardMaxSizeY,
    }
end

function u46.render(a1) -- Line: 49; upvalues: Roact (val), AssetCard (val), Skeleton (val)
    local v1 = a1.props.views[a1.props.view]
    local assets = a1.props.assets
    local MaxAssetCardsPerRow = v1.MaxAssetCardsPerRow
    local assetCardSizeX = a1.state.assetCardSizeX
    local assetCardSizeY = a1.state.assetCardSizeY
    local v2 = {}
    local v3 = 0
    v2.UIGridLayout = Roact.createElement(
        "UIGridLayout",
        {
            CellPadding = UDim2.new(0, 10, 0, 10),
            CellSize = UDim2.new(0, assetCardSizeX, 0, assetCardSizeY),
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            FillDirectionMaxCells = MaxAssetCardsPerRow,
        }
    )

    for k, v in pairs(assets) do
        v3 = v3 + 1
        v2[v.assetId] = (Roact.createElement(
            AssetCard,
            {assetInfo = v, assetCardSizeX = assetCardSizeX}
        ))
    end

    if v3 ~= 0 then
        a1:setState({assetCardsLoaded = true})
    else
        local createElement_2, v4

        for i = 1, 30 do
            createElement_2 = Roact.createElement
            v4 = {Size = UDim2.new(1, 0, 0, assetCardSizeX)}
            v2[i] = (createElement_2(Skeleton, v4))
        end
    end

    a1:calculateCanvasSize(MaxAssetCardsPerRow, v3, assetCardSizeY)

    local createElement_3 = Roact.createElement
    local v5 = {
        Size = UDim2.new(1, -(2 * v1.BorderPaddingSize), 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = 3,
    }
    v5[Roact.Ref] = a1.gridFrameRef

    v5[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 99; upvalues: a1 (val)
        spawn(function() -- Line: 100; upvalues: a1 (upval)
            a1:resize()
        end)
    end

    return createElement_3("Frame", v5, v2)
end

function u46.didMount(a1) -- Line: 107
    a1:resize()

    a1.mounted = true
end

function u46:updateAssetsFromBundles() -- Line: 121; upvalues: Cryo (val)
    local bundles = self.props.bundles
    local assetBundles = self.props.assetBundles
    local assets = self.props.assets
    local v1 = Cryo.Dictionary.keys(assets)

    if bundles and not Cryo.isEmpty(bundles) then
        local assetIds, v2, v3, v4
        local v5 = 1

        for k, v in pairs(bundles) do
            assetIds = v.assetIds
            v2 = #assetIds

            for i = 1, v2 do
                v3 = tostring(assetIds[i])

                if table.find(v1, v3) then
                    v4 = assetBundles[v3] or {}

                    if #v4 == 1
                        or v5 == 1
                            and #v4 > 1 and assets[v3] and assets[v3].parentBundleId == nil then
                        self.props.dispatchSetAssetFromBundleInfo(v3, v)
                    end
                end
            end

            v5 = v5 + 1
        end
    end
end

function u46.didUpdate(a1, a2) -- Line: 161; upvalues: GuiService (val)
    if a1.props.view ~= a2.view then
        a1:resize()
    end

    if a1.mounted
        and a1.props.gamepadEnabled
        and not a1.props.detailsInformation.viewingDetails
        and a1.props.visible
        and a1.state.assetCardsLoaded then
        GuiService.SelectedCoreObject = a1.gridFrameRef.current:FindFirstChildWhichIsA("GuiObject")
    end

    if a1.props.assetBundles ~= a2.assetBundles
        or a1.props.bundles ~= a2.bundles then
        a1:updateAssetsFromBundles()
    end
end

function u46.willUnmount(a1) -- Line: 181
    a1.mounted = false
end

function u46:resize() -- Line: 185
    local current = self.gridFrameRef.current
    local v1 = self.props.views[self.props.view]

    if current then
        local MaxAssetCardsPerRow = v1.MaxAssetCardsPerRow
        local v2 = math.floor((current.AbsoluteSize.X - 10 * (MaxAssetCardsPerRow - 1)) / MaxAssetCardsPerRow)
        local v3 = math.min(v2, v1.AssetCardMaxSizeX)
        local v4 = math.min(v2 / 0.68, v1.AssetCardMaxSizeY)

        if self.state.assetCardSizeX ~= v3 or self.state.assetCardSizeY ~= v4 then
            self:setState({assetCardSizeX = v3, assetCardSizeY = v4})
        end
    end
end

return RoactRodux.connect(
    function(a1, a2) -- Line: 216
        return {
            view = a1.view,
            visible = a1.visible,
            assets = a1.assets,
            bundles = a1.bundles,
            assetBundles = a1.assetBundles,
            detailsInformation = a1.detailsInformation,
            gamepadEnabled = a1.gamepadEnabled,
        }
    end,
    function(a1) -- Line: 226; upvalues: SetAssetFromBundleInfo (val)
        return {
            dispatchSetAssetFromBundleInfo = function(a1_2, a2) -- Line: 228; upvalues: a1 (val), SetAssetFromBundleInfo (upval)
                a1(SetAssetFromBundleInfo(a1_2, a2))
            end,
        }
    end
)(function(a1) -- Line: 207; upvalues: Roact (val), InspectAndBuyContext (val), Cryo (val), u46 (val)
    return Roact.createElement(
        InspectAndBuyContext.Consumer,
        {
            render = function(a1_2) -- Line: 209; upvalues: Cryo (upval), a1 (val), Roact (upval), u46 (upval)
                return Roact.createElement(
                    u46,
                    (Cryo.Dictionary.join(
                        a1,
                        {views = a1_2}
                    ))
                )
            end,
        }
    )
end)