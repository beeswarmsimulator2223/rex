-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ReactionsUserList.ReactionsUserList.Components.ReactionsUserList
-- Decompile time: 4.16 ms

local Parent = script:FindFirstAncestor("ReactionsUserList").Parent
local React = require(Parent.React)
local Reactions = require(Parent.Reactions)
local UserList = require(Parent.UserList)
local Reaction = Reactions.Reaction
local ReactionSize = Reactions.Enums.ReactionSize
local VerticalUserList = UserList.VerticalUserList.VerticalUserList
local EntityType = UserList.Enums.EntityType
local u22 = {showPresence = false, showSubtitle = false}

return function(a1)
    -- Line: 41
    -- upvalues: React (val), EntityType (val), Reaction (val), ReactionSize (val), VerticalUserList (val), u22 (val)
    -- types: a1: table
    local localUserId = a1.localUserId
    local useMemo = React.useMemo
    local v1 = {a1.userReactions, localUserId}
    local v2, u9 = useMemo(
        function() -- Line: 44; upvalues: a1 (val), EntityType (upval), localUserId (val)
            local userId, v1
            local v2 = {}
            local v3 = {}
            local v4 = nil

            for i, j in a1.userReactions do
                userId = j.userId

                if v3[userId] == nil then
                    v3[userId] = j.reactionType
                    v1 = {id = userId, type = EntityType.User}

                    if userId ~= localUserId then
                        table.insert(v2, v1)
                    else
                        v4 = v1
                    end
                end
            end

            if v4 then
                table.insert(v2, 1, v4)
            end

            return v2, v3
        end,
        v1
    )
    local useCallback = React.useCallback
    local v3 = {u9, localUserId, a1.tapToRemoveText, a1.onRemoveReaction}
    v1 = useCallback(
        function(a1_2, a2)
            -- Line: 69
            -- upvalues: localUserId (val), React (upval), Reaction (upval), u9 (val), ReactionSize (upval), a1 (val)
            local v1 = a2.id == localUserId
            return a1_2({
                trailingContent = React.createElement(
                    Reaction,
                    {reactionType = u9[a2.id], size = ReactionSize.Medium}
                ),
                contextualInfo = if not v1 then nil else {text = a1.tapToRemoveText},
                onRowActivated = if not v1 then
                    nil
                else
                    function() -- Line: 78; upvalues: a1 (upval)
                        a1.onRemoveReaction()
                    end,
            })
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v4 = {a1.onUserSelected}
    local v5 = useCallback_2(
        function(a1_2) -- Line: 86; upvalues: a1 (val); types: a1_2: string
            if a1.onUserSelected then
                a1.onUserSelected(a1_2)
            end
        end,
        v4
    )

    if #v2 == 0 then
        return nil
    end

    return React.createElement(
        VerticalUserList,
        {
            entities = v2,
            renderRow = v1,
            onRowSelected = v5,
            configs = u22,
            isScrollEnabled = a1.isScrollEnabled,
            layoutOrder = a1.layoutOrder,
        }
    )
end