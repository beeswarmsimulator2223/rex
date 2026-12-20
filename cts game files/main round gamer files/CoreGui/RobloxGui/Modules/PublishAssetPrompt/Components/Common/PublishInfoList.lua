-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Components.Common.PublishInfoList
-- Decompile time: 3.24 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ItemInfoList = require(CorePackages.Workspace.Packages.ItemDetails).ItemInfoList
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local u43 = require(RobloxGui.Modules.Common.httpRequest)(HttpRbxApiService)
local GetGameNameAndDescription = require(CorePackages.Workspace.Packages.GameDetailRodux).GetGameNameAndDescription
local LocalPlayer = (game:GetService("Players")).LocalPlayer

return function(a1)
    -- Line: 27
    -- upvalues: React (val), LocalPlayer (val), useLocalization (val), GetGameNameAndDescription (val), u43 (val)
    -- upvalues: ItemInfoList (val)
    -- types: a1: table
    local u4 = React.useRef(false)
    assert(LocalPlayer, "LocalPlayer must not be nil")

    local Name = LocalPlayer.Name
    local v1, u15 = React.useState(nil)
    local typeName = a1.typeName
    local LayoutOrder = a1.LayoutOrder
    local v2 = useLocalization({
        creatorText = "Feature.Catalog.Label.Filter.Creator",
        attributionText = "Feature.Catalog.Label.Attribution",
        typeText = "Feature.Catalog.Label.CategoryType",
    })

    React.useEffect(
        function() -- Line: 43; upvalues: u4 (val), GetGameNameAndDescription (upval), u43 (upval), u15 (val)
            u4.current = true
            ;(GetGameNameAndDescription(u43, game.GameId)):andThen(function(a1)
                -- Line: 45
                -- upvalues: u4 (upval), u15 (upval)
                if u4.current and a1.Name then
                    u15(a1.Name)
                end
            end)

            return function() -- Line: 50; upvalues: u4 (upval)
                u4.current = false
            end
        end,
        {}
    )

    return React.createElement(
        ItemInfoList,
        {
            rowData = {
                {
                    Selectable = false,
                    infoName = v2.creatorText,
                    infoData = Name,
                    hasVerifiedBadge = LocalPlayer.HasVerifiedBadge,
                    isLoading = Name == nil,
                },
                {
                    Selectable = false,
                    infoName = v2.attributionText,
                    infoData = v1,
                    isLoading = v1 == nil,
                },
                {
                    Selectable = false,
                    infoName = v2.typeText,
                    infoData = typeName,
                    isLoading = typeName == nil,
                },
            },
            LayoutOrder = LayoutOrder,
        }
    )
end