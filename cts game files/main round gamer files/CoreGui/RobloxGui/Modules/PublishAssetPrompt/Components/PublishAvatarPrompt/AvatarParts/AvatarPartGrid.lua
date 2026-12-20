-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.PublishAvatarPrompt.AvatarParts.AvatarPartGrid
-- Decompile time: 8.55 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local GridMetrics = UIBlox.App.Grid.GridMetrics
local DefaultMetricsGridView = UIBlox.App.Grid.DefaultMetricsGridView
local Constants = require(script.Parent.Parent.Parent.Parent.Constants)
local AvatarItemCard = require(script.Parent.AvatarItemCard)
local ItemTile = UIBlox.Tile.ItemTile
local u37 = Vector2.new(20, 20)

local function createObjectsFolder(a1) -- Line: 33; types: a1: table
    local Folder = Instance.new("Folder")
    Folder.Name = "R15ArtistIntent"

    for i, j in a1 do
        j.Parent = Folder
    end

    return {Folder}
end

local function getPart(a1, a2) -- Line: 43; types: a1: userdata, a2: string
    return (a1:FindFirstChild(a2))
end

local function getItems(a1, a2) -- Line: 47; types: a1: userdata, a2: string
    local v1 = nil
    local v2 = nil
    local v3 = nil

    for i, v in ipairs(a1:GetChildren()) do
        if v:IsA("Accessory") then
            if v.AccessoryType == Enum.AccessoryType.Eyebrow then
                v2 = v
            elseif v.AccessoryType == Enum.AccessoryType.Eyelash then
                v1 = v
            elseif v.AccessoryType == Enum.AccessoryType.Hair then
                v3 = v
            end
        end
    end

    local v4 = {}
    local v5 = {partName = "Head", asset = a1:FindFirstChild("Head")}
    local v6 = {partName = "Torso"}
    local v7 = {a1:FindFirstChild("UpperTorso"), (a1:FindFirstChild("LowerTorso"))}
    local Folder = Instance.new("Folder")
    Folder.Name = "R15ArtistIntent"

    for i2, j in v7 do
        j.Parent = Folder
    end

    v6.asset = {Folder}
    local v8 = {partName = "Left Arm"}
    local v9 = {
        a1:FindFirstChild("LeftUpperArm"),
        a1:FindFirstChild("LeftLowerArm"),
        (a1:FindFirstChild("LeftHand")),
    }
    local Folder_2 = Instance.new("Folder")
    Folder_2.Name = "R15ArtistIntent"

    for k, n in v9 do
        n.Parent = Folder_2
    end

    v8.asset = {Folder_2}
    v7 = {partName = "Left Leg"}
    local v10 = {
        a1:FindFirstChild("LeftUpperLeg"),
        a1:FindFirstChild("LeftLowerLeg"),
        (a1:FindFirstChild("LeftFoot")),
    }
    local Folder_3 = Instance.new("Folder")
    Folder_3.Name = "R15ArtistIntent"

    for m, i5 in v10 do
        i5.Parent = Folder_3
    end

    v7.asset = {Folder_3}
    v9 = {partName = "Right Arm"}
    local v11 = {
        a1:FindFirstChild("RightUpperArm"),
        a1:FindFirstChild("RightLowerArm"),
        (a1:FindFirstChild("RightHand")),
    }
    local Folder_4 = Instance.new("Folder")
    Folder_4.Name = "R15ArtistIntent"

    for i6, i7 in v11 do
        i7.Parent = Folder_4
    end

    v9.asset = {Folder_4}
    v10 = {partName = "Right Leg"}
    local v12 = {
        a1:FindFirstChild("RightUpperLeg"),
        a1:FindFirstChild("RightLowerLeg"),
        (a1:FindFirstChild("RightFoot")),
    }
    local Folder_5 = Instance.new("Folder")
    Folder_5.Name = "R15ArtistIntent"

    for i8, i9 in v12 do
        i9.Parent = Folder_5
    end

    v10.asset = {Folder_5}
    v4[1] = v5
    v4[2] = v6
    v4[3] = v8
    v4[4] = v7
    v4[5] = v9
    v4[6] = v10

    if v2 then
        table.insert(
            v4,
            {partName = "Eyebrows", asset = v2}
        )
    end

    if v1 then
        table.insert(
            v4,
            {partName = "Eyelashes", asset = v1}
        )
    end

    if v3 then
        table.insert(
            v4,
            {partName = "Hair", asset = v3}
        )
    end

    return v4
end

return function(a1)
    -- Line: 132
    -- upvalues: React (val), getItems (val), Constants (val), AvatarItemCard (val), ItemTile (val)
    -- upvalues: DefaultMetricsGridView (val), GridMetrics (val), u37 (val)
    -- types: a1: table
    local u4, u5 = React.useState({})
    local useEffect = React.useEffect
    local v1 = {a1.humanoidModel}

    useEffect(
        function() -- Line: 134; upvalues: a1 (val), u5 (val), getItems (upval)
            local v1

            if a1.humanoidModel then
                v1 = a1.humanoidModel:Clone()
                u5((getItems(v1, a1.name)))

                return
            end

            v1 = {}

            for i = 1, 6 do
                v1[i] = {}
            end

            u5(v1)
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {a1.name}

    useEffect_2(
        function() -- Line: 150; upvalues: u4 (val), u5 (val)
            if u4[1] and u4[1].asset then
                local v1
                local v2 = {}

                for i, j in u4 do
                    v1 = {asset = j.asset, partName = j.partName}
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
                    getItemHeight = function(a1) -- Line: 190; types: a1: number
                        return a1 * 1.3333333333333333
                    end,
                    getItemMetrics = GridMetrics.makeCustomMetricsGetter({minimumItemsPerRow = 2, minimumItemWidth = ItemCardWidthPortrait}),
                    renderItem = React.useCallback(
                        function(a1_2)
                            -- Line: 168
                            -- upvalues: React (upval), AvatarItemCard (upval), a1 (val), ItemCardWidthPortrait (val)
                            -- upvalues: ItemTile (upval)
                            if a1_2.asset then
                                return React.createElement(
                                    AvatarItemCard,
                                    {
                                        asset = a1_2.asset,
                                        bodyName = a1.name,
                                        partName = a1_2.partName,
                                        viewportSize = ItemCardWidthPortrait,
                                    }
                                )
                            end

                            return React.createElement(ItemTile)
                        end,
                        {ItemCardWidthPortrait, a1.name}
                    ),
                    itemPadding = u37,
                    items = u4,
                }
            ),
        }
    )
end