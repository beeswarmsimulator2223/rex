-- Script path: game:GetService("CorePackages").Packages._Index.RoduxGames.RoduxGames.Reducers.Games.productInfoByGameId
-- Decompile time: 0.97 ms

local RoduxGames = script:FindFirstAncestor("RoduxGames")
local Parent = RoduxGames.Parent
local Rodux = require(Parent.Rodux)
local Dash = require(Parent.Dash)
local ProductModel = require(RoduxGames.Models.ProductModel)
local u16 = {}

return function(a1) -- Line: 13; upvalues: Rodux (val), u16 (val), Dash (val), ProductModel (val)
    local networkingGames = a1.networkingGames
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[networkingGames.GetExperiencesProductInfo.Succeeded.name] = function(a1, a2)
        -- Line: 17
        -- upvalues: Dash (upval), ProductModel (upval)
        return Dash.reduce(
            a2.responseBody.data,
            function(a1, a2) -- Line: 18; upvalues: Dash (upval), ProductModel (upval)
                local v1 = tostring(a2.universeId)
                local join = Dash.join
                local v2 = {}
                v2[v1] = (ProductModel.format(a2))

                return join(a1, v2)
            end,
            a1
        )
    end

    return createReducer(u16, v1)
end