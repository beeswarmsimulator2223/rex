-- Script path: game:GetService("CorePackages").Packages._Index.RoduxGames.RoduxGames.Reducers.Games.playabilityByGameId
-- Decompile time: 1.75 ms

local RoduxGames = script:FindFirstAncestor("RoduxGames")
local Parent = RoduxGames.Parent
local Rodux = require(Parent.Rodux)
local Dash = require(Parent.Dash)
local PlayabilityStatus = require(RoduxGames.Enums.PlayabilityStatus)
local u16 = {}

return function(a1) -- Line: 13; upvalues: Rodux (val), u16 (val), Dash (val), PlayabilityStatus (val)
    local networkingGames = a1.networkingGames
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[networkingGames.GetExperiencesPlayabilityStatus.Succeeded.name] = function(a1, a2)
        -- Line: 17
        -- upvalues: Dash (upval), PlayabilityStatus (upval)
        return Dash.reduce(
            a2.responseBody,
            function(a1, a2) -- Line: 18; upvalues: Dash (upval), PlayabilityStatus (upval)
                local universeId = a2.universeId
                local playabilityStatus = a2.playabilityStatus
                local join = Dash.join
                local v1 = {}
                v1[universeId] = (PlayabilityStatus.fromRawValue(playabilityStatus))

                return join(a1, v1)
            end,
            a1
        )
    end

    return createReducer(u16, v1)
end