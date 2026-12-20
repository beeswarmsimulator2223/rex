-- Script path: game:GetService("CorePackages").Packages._Index.RoduxAliases.RoduxAliases.Reducers.Aliases.byUserId
-- Decompile time: 3.89 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Rodux = require(Parent.Rodux)
local llama = require(Parent.llama)
local Actions = Parent_2.Actions
local AliasUpdated = require(Actions.AliasUpdated)
local AliasRemoved = require(Actions.AliasRemoved)
local ReceivedCanShowUserAlias = require(Actions.ReceivedCanShowUserAlias)

require(Parent_2.RoduxAliasesTypes)

local function addUserIdsToState(a1, a2) -- Line: 17; upvalues: llama (val)
    return llama.Dictionary.join(a1, a2)
end

local function addUsersIdsToInternalState(a1, a2) -- Line: 21; upvalues: llama (val)
    return llama.Dictionary.join(
        a1,
        {
            _INTERNAL_HIDDEN_DATA = llama.Dictionary.join(a1._INTERNAL_HIDDEN_DATA, a2),
        }
    )
end

local u26 = {ShowUserAlias = true}

return function(a1)
    -- Line: 33
    -- upvalues: Rodux (val), u26 (val), AliasUpdated (val), addUserIdsToState (val), addUsersIdsToInternalState (val)
    -- upvalues: AliasRemoved (val), llama (val), ReceivedCanShowUserAlias (val)
    local aliasNetworking = a1.aliasNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[AliasUpdated.name] = function(a1, a2)
        -- Line: 37
        -- upvalues: addUserIdsToState (upval), addUsersIdsToInternalState (upval)
        assert(type(a2.payload.userId) == "string", "Expected userId to be a string")
        assert(type(a2.payload.newAlias) == "string", "Expected newAlias to be a string")

        local v1 = {}
        v1[a2.payload.userId] = a2.payload.newAlias

        if not a1.ShowUserAlias and a1.ShowUserAlias ~= nil then
            return addUsersIdsToInternalState(a1, v1)
        end

        return addUserIdsToState(a1, v1)
    end

    v1[AliasRemoved.name] = function(a1, a2)
        -- Line: 51
        -- upvalues: llama (upval), addUserIdsToState (upval), addUsersIdsToInternalState (upval)
        assert(type(a2.payload.userId) == "string", "Expected userId to be a string")

        local v1 = {}
        v1[a2.payload.userId] = llama.None

        if not a1.ShowUserAlias and a1.ShowUserAlias ~= nil then
            return addUsersIdsToInternalState(a1, v1)
        end

        return addUserIdsToState(a1, v1)
    end

    v1[ReceivedCanShowUserAlias.name] = function(a1, a2) -- Line: 64; upvalues: llama (upval)
        assert(type(a2.payload.showUserAlias) == "boolean", "Expected showUserAlias to be a boolean")

        if a2.payload.showUserAlias == a1.ShowUserAlias then
            return a1
        end

        if a2.payload.showUserAlias then
            return llama.Dictionary.join(
                a1._INTERNAL_HIDDEN_DATA or {},
                {
                    ShowUserAlias = a2.payload.showUserAlias,
                    _INTERNAL_HIDDEN_DATA = llama.None,
                }
            )
        end

        return {
            ShowUserAlias = a2.payload.showUserAlias,
            _INTERNAL_HIDDEN_DATA = llama.Dictionary.join(
                a1,
                {ShowUserAlias = llama.None, _INTERNAL_HIDDEN_DATA = llama.None}
            ),
        }
    end

    v1[aliasNetworking.GetTagsFromUserIds.Succeeded.name] = function(a1, a2)
        -- Line: 88
        -- upvalues: addUserIdsToState (upval), addUsersIdsToInternalState (upval)
        local v1
        local v2 = {}

        for i, v in ipairs(a2.responseBody) do
            v1 = tostring(v.targetUserId)
            v2[v1] = v.targetUserTag
        end

        if not a1.ShowUserAlias and a1.ShowUserAlias ~= nil then
            return addUsersIdsToInternalState(a1, v2)
        end

        return addUserIdsToState(a1, v2)
    end

    v1[aliasNetworking.SetUserTag.Succeeded.name] = function(a1, a2) -- Line: 102; upvalues: llama (upval)
        return llama.Dictionary.join(
            a1,
            {[tostring(a2.postBody.targetUserId)] = a2.postBody.userTag}
        )
    end

    return createReducer(u26, v1)
end