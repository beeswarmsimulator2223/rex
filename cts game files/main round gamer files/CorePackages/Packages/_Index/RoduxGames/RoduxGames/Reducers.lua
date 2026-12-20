-- Script path: game:GetService("CorePackages").Packages._Index.RoduxGames.RoduxGames.Reducers
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("RoduxGames")).Parent
local Rodux = require(Parent.Rodux)
local playabilityByGameId = require(script.Games.playabilityByGameId)
local productInfoByGameId = require(script.Games.productInfoByGameId)
local byGameId = require(script.Games.byGameId)
local mediaByGameId = require(script.Games.mediaByGameId)

return function(a1)
    -- Line: 9
    -- upvalues: Rodux (val), playabilityByGameId (val), productInfoByGameId (val), byGameId (val), mediaByGameId (val)
    return Rodux.combineReducers({
        playabilityByGameId = playabilityByGameId(a1),
        productInfoByGameId = productInfoByGameId(a1),
        byGameId = byGameId(a1),
        mediaByGameId = mediaByGameId(a1),
    })
end