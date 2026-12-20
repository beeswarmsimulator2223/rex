-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.recommendations.bySource
-- Decompile time: 1.44 ms

local Parent_2 = script.Parent.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local llama = require(Parent.llama)
local Actions = Parent_2.Actions
local RecommendationSourceCreated = require(Actions.RecommendationSourceCreated)

require(Parent_2.roduxFriendsTypes)

local u19 = {}

return function(a1) -- Line: 13; upvalues: Rodux (val), u19 (val), RecommendationSourceCreated (val), llama (val)
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[RecommendationSourceCreated.name] = function(a1, a2) -- Line: 15; upvalues: llama (upval)
        return llama.Dictionary.join(
            a1,
            {
                [a2.payload.source] = llama.List.reduce(
                    a2.payload.recommendationIds or {},
                    function(a1, a2) -- Line: 22
                        a1[(tostring(a2))] = true
                        return a1
                    end,
                    {}
                ),
            }
        )
    end

    return createReducer(u19, v1)
end