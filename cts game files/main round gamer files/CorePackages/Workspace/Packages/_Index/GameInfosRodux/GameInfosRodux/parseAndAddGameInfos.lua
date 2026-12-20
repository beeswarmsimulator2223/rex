-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameInfosRodux.GameInfosRodux.parseAndAddGameInfos
-- Decompile time: 1.61 ms

local GameInfosRodux = script:FindFirstAncestor("GameInfosRodux")
local GameInfosReducer = require(GameInfosRodux.GameInfosReducer)
local AddGames = require(GameInfosRodux.AddGames)
local syncGameInfosToStore = require(GameInfosRodux.syncGameInfosToStore)
local Parent = GameInfosRodux.Parent
local tutils = require(Parent.tutils)
local DataHydration = require(Parent.DataHydration)

require(Parent.DiscoveryTypes)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 11
    -- upvalues: GameInfosReducer (val), tutils (val), AddGames (val), syncGameInfosToStore (val), DataHydration (val)
    -- types: a5: function?, a6: function?
    local u12 = a2:getState().Personalization[GameInfosReducer.key]
    local u13 = {}
    local u14 = {}
    local u15 = {}

    for i, j in a3 do
        ((a4(j)):match(function(a1)
            -- Line: 30
            -- upvalues: u15 (val), tutils (upval), u12 (val), u13 (val), a6 (val), u14 (val), a5 (val), j (val)
            local universeId = a1.universeId
            u15[universeId] = a1

            if not tutils.shallowEqual(a1, u12[universeId]) then
                u13[universeId] = a1

                if not a6 or a6(universeId) then
                    table.insert(u14, universeId)
                end
            end

            if a5 then
                a5(j, a1)
            end
        end)):matchError(function(a1) -- Line: 46
            warn((("parseAndAddGameInfos could not parse gameInfo: %*"):format(a1)))
        end)
    end

    if next(u13) then
        a2:dispatch((AddGames(u13)))
    end

    if next(u15) then
        syncGameInfosToStore(u15)
    end

    if #u14 > 0 then
        DataHydration.Game.getGameIconStore(false).getAndFetchGameIcons(u14)
    end
end