-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DiscoveryTypes.DiscoveryTypes.GameCollectionItemTypes
-- Decompile time: 1.30 ms

local Parent = script:FindFirstAncestor("DiscoveryTypes").Parent
require(Parent.React)

local FFlagLuaAppEnableNxMRoduxApportioning = require(Parent.SharedFlags).FFlagLuaAppEnableNxMRoduxApportioning

return {
    GameCollectionItemType = {
        GameTile = "GameTile",
        SeeAllTile = "SeeAllTile",
        EmphasisTile = "EmphasisTile",
        TwoByOneTile = "TwoByOneTile",
        Blank = "Blank",
        OneByTwoTile = if not FFlagLuaAppEnableNxMRoduxApportioning then nil else "OneByTwoTile",
    },
    AlignmentType = {RightPin = "RightPin", LeftPin = "LeftPin", Default = "Default"},
    SpanForItemType = if not FFlagLuaAppEnableNxMRoduxApportioning then
        nil
    else
        {
            EmphasisTile = {colSpan = 2, rowSpan = 2},
            TwoByOneTile = {colSpan = 2, rowSpan = 1},
            OneByTwoTile = {colSpan = 1, rowSpan = 2},
        },
}