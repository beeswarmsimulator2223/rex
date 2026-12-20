-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsRodux.FriendsRodux.Reducers.Friends.friendsRankByUserId
-- Decompile time: 1.50 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local llama = require(Parent.llama)

require(Parent_2.roduxFriendsTypes)

local u14 = {}

return function(a1) -- Line: 10; upvalues: Rodux (val), u14 (val), llama (val)
    local friendsNetworking = a1.friendsNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[friendsNetworking.GetFriendsFromUserId.Succeeded.name] = function(a1, a2) -- Line: 14; upvalues: llama (upval)
        if a2.queryArgs and a2.queryArgs.userSort then
            return llama.Dictionary.join(
                a1,
                {
                    [(tostring(a2.namedIds.users))] = llama.Dictionary.map(
                        a2.responseBody.data or {},
                        function(a1, a2) -- Line: 25
                            return a2, (tostring(a1.id))
                        end
                    ),
                }
            )
        end

        return a1
    end

    return createReducer(u14, v1)
end