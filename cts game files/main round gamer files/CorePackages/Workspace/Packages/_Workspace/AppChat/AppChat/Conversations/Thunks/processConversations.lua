-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.processConversations
-- Decompile time: 4.23 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local UserModel = require(Parent.UserLib).Models.UserModel
local AddUsers = (require(Parent.UserLib)).Actions.AddUsers

local function extractConversationsAndUsers(a1, a2) -- Line: 7; upvalues: UserModel (val)
    local displayName, fromDataTable, user_data, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}
    local v10 = {}
    local v11 = nil
    local v12 = nil
    local v13 = a2

    for i, j in a1, v11, v12 do
        table.insert(v9, j.id)

        if not j.participant_user_ids then
            for i2, v in ipairs(j.participants) do
                if not v10[tostring(v.targetId)] then
                    v4 = v13[tostring(v.targetId)]
                        or UserModel.fromDataTable({
                            isFriend = false,
                            id = v.targetId,
                            name = v.name,
                            displayName = v.displayName,
                        })
                    v10[v4.id] = v4
                end
            end
        else
            v1 = nil
            v2 = nil

            for k, n in j.participant_user_ids, v1, v2 do
                v3 = tostring(n)

                if not v10[v3] then
                    user_data = j.user_data

                    if user_data then
                        v5 = user_data[v3]

                        if v5 then
                            v6 = v13[v3]
                            fromDataTable = UserModel.fromDataTable
                            v8 = {id = v5.id, name = v5.name}
                            displayName = if not v6 then v5.display_name else v6.displayName
                            v8.displayName = displayName
                            v8.isFriend = if not v6 then false else v6.isFriend
                            v7 = fromDataTable(v8)
                            v10[v7.id] = v7
                        end
                    end
                end
            end
        end
    end

    return v9, v10
end

return function(a1) -- Line: 59; upvalues: extractConversationsAndUsers (val), AddUsers (val)
    return function(a1_2) -- Line: 60; upvalues: a1 (val), extractConversationsAndUsers (upval), AddUsers (upval)
        local v1

        if not a1 then
            return
        end

        _, v1 = extractConversationsAndUsers(
            a1,
            (a1_2:getState()).Users or {}
        )
        a1_2:dispatch((AddUsers(v1)))
    end
end