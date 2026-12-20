-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.Common.MakeupPartGrid
-- Decompile time: 8.24 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local GridMetrics = UIBlox.App.Grid.GridMetrics
local DefaultMetricsGridView = UIBlox.App.Grid.DefaultMetricsGridView
local ItemTile = UIBlox.Tile.ItemTile
local Constants = require(script.Parent.Parent.Parent.Constants)
local AvatarItemCard = require(script.Parent.Parent.PublishAvatarPrompt.AvatarParts.AvatarItemCard)
local u39 = Vector2.new(20, 20)
local u40 = {
    [Enum.AvatarAssetType.FaceMakeup] = "Face Makeup",
    [Enum.AvatarAssetType.LipMakeup] = "Lip Makeup",
    [Enum.AvatarAssetType.EyeMakeup] = "Eye Makeup",
    [Enum.AvatarAssetType.EyebrowAccessory] = "Eyebrow",
    [Enum.AvatarAssetType.EyelashAccessory] = "Eyelash",
}

local function getItemsFromFolder(a1, a2, a3, a4)
    -- Line: 40
    -- upvalues: u40 (val)
    -- types: a1: userdata, a2: string, a3: table?, a4: boolean
    local Name, assetType, sortOrder, v1
    local v2 = {}
    local v3, v4, v5 = a2, a3, a4

    for i, v in ipairs((a1:GetChildren())) do
        if v:IsA("Decal") or v:IsA("Accessory") then
            v1 = v3
            assetType = nil

            if v4 and v4[i] then
                assetType = v4[i].assetType
            end

            if v5 then
                Name = v.Name

                if assetType and u40[assetType] then
                    Name = u40[assetType]
                end

                v1 = v3 .. " - " .. Name
            end

            sortOrder = i

            if v4 and v4[i] and v4[i].sortOrder then
                sortOrder = v4[i].sortOrder
            end

            table.insert(
                v2,
                {asset = v, assetType = assetType, partName = v1, LayoutOrder = sortOrder}
            )
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 82
            return (a1.LayoutOrder or 0) < (a2.LayoutOrder or 0)
        end
    )

    return v2
end

return function(a1)
    -- Line: 89
    -- upvalues: React (val), getItemsFromFolder (val), u40 (val), Constants (val), AvatarItemCard (val), ItemTile (val)
    -- upvalues: DefaultMetricsGridView (val), GridMetrics (val), u39 (val)
    -- types: a1: table
    local u4, u5 = React.useState({})
    local showAssetTypeInLabel = if a1.showAssetTypeInLabel ~= nil then
        a1.showAssetTypeInLabel
    else
        true
    local useEffect = React.useEffect
    local v1 = {a1.makeupFolder, a1.singleDecal}

    useEffect(
        function()
            -- Line: 94
            -- upvalues: a1 (val), u5 (val), getItemsFromFolder (upval), showAssetTypeInLabel (val), u40 (upval)
            if a1.makeupFolder then
                u5((getItemsFromFolder(a1.makeupFolder, a1.name, a1.makeupEntries, showAssetTypeInLabel)))
                return
            end

            if not a1.singleDecal then
                u5({{}, {}})
                return
            end

            local name_2 = nil
            local name = a1.name
            local singleAssetType = a1.singleAssetType

            if showAssetTypeInLabel then
                name_2 = a1.name
                name = a1.singleDecal.Name

                if singleAssetType and u40[singleAssetType] then
                    name = u40[singleAssetType]
                end
            end

            u5({
                {
                    LayoutOrder = 1,
                    asset = a1.singleDecal,
                    assetType = singleAssetType,
                    bodyName = name_2,
                    partName = name,
                },
            })
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {a1.name}

    useEffect_2(
        function() -- Line: 129; upvalues: u4 (val), showAssetTypeInLabel (val), u40 (upval), a1 (val), u5 (val)
            if u4[1] and u4[1].asset then
                local bodyName, name, partName, v1
                local v2 = {}
                local v3 = nil
                local v4 = nil

                for i, j in u4, v3, v4 do
                    bodyName = j.bodyName
                    partName = j.partName
                    name = if not showAssetTypeInLabel then
                        a1.name
                    else
                        a1.name .. " - " .. (j.assetType and u40[j.assetType] or "")
                    v1 = {
                        asset = j.asset,
                        assetType = j.assetType,
                        bodyName = nil,
                        partName = name,
                        LayoutOrder = j.LayoutOrder,
                    }
                    v2[i] = v1
                end

                u5(v2)
            end
        end,
        v1
    )

    local ItemCardWidthPortrait = if not (a1.screenSize.X < a1.screenSize.Y) then
        Constants.ItemCardWidthLandscape
    else
        Constants.ItemCardWidthPortrait

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Grid = React.createElement(
                DefaultMetricsGridView,
                {
                    getItemHeight = function(a1) -- Line: 180; types: a1: number
                        return a1 * 1.3333333333333333
                    end,
                    getItemMetrics = GridMetrics.makeCustomMetricsGetter({minimumItemsPerRow = 2, minimumItemWidth = ItemCardWidthPortrait}),
                    renderItem = React.useCallback(
                        function(a1)
                            -- Line: 159
                            -- upvalues: React (upval), AvatarItemCard (upval), ItemCardWidthPortrait (val)
                            -- upvalues: ItemTile (upval)
                            if a1.asset then
                                return React.createElement(
                                    AvatarItemCard,
                                    {
                                        asset = a1.asset,
                                        assetType = a1.assetType,
                                        bodyName = a1.bodyName,
                                        partName = a1.partName,
                                        viewportSize = ItemCardWidthPortrait,
                                    }
                                )
                            end

                            return React.createElement(ItemTile)
                        end,
                        {ItemCardWidthPortrait, a1.name}
                    ),
                    itemPadding = u39,
                    items = u4,
                }
            ),
        }
    )
end