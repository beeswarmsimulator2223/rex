-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameProductInfoRodux.GameProductInfoRodux
-- Decompile time: 0.42 ms

local GameProductInfo = require(script.GameProductInfo)
return {
    FetchGamesProductInfo = require(script.FetchGamesProductInfo),
    GameProductInfo = GameProductInfo,
    GamesProductInfoReducer = require(script.GamesProductInfoReducer),
    useGameProductInfoSelector = require(script.useGameProductInfoSelector),
    ["jest.config"] = script["jest.config"],
}