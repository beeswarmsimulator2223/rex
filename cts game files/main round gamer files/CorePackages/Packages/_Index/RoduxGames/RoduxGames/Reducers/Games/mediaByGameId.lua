-- Script path: game:GetService("CorePackages").Packages._Index.RoduxGames.RoduxGames.Reducers.Games.mediaByGameId
-- Decompile time: 1.69 ms

local RoduxGames = script:FindFirstAncestor("RoduxGames")
local Parent = RoduxGames.Parent
local Rodux = require(Parent.Rodux)
local Dash = require(Parent.Dash)
local GameMediaModel = require(RoduxGames.Models.GameMediaModel)
local u16 = {}

return function(a1) -- Line: 13; upvalues: Rodux (val), u16 (val), Dash (val), GameMediaModel (val)
    local networkingGames = a1.networkingGames
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[networkingGames.GetExperienceMedia.Succeeded.name] = function(a1, a2)
        -- Line: 16
        -- upvalues: Dash (upval), GameMediaModel (upval)
        local v1 = tostring(a2.ids[1])
        local join = Dash.join
        local v2 = {}
        v2[v1] = (Dash.map(
            a2.responseBody.data,
            function(a1) -- Line: 19; upvalues: GameMediaModel (upval)
                return GameMediaModel.format(a1)
            end
        ))

        return join(a1, v2)
    end

    return createReducer(u16, v1)
end