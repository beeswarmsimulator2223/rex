-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.PropBuilder.parsePymkItems
-- Decompile time: 1.71 ms

return function(a1) -- Line: 7
    local item_id

    if typeof(a1) ~= "table" then
        return nil
    end

    local v1 = a1.items or a1

    if typeof(v1) ~= "table" then
        return nil
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in v1, v3, v4 do
        if typeof(j) == "table" then
            item_id = j.item_id

            if item_id ~= nil and item_id ~= "" then
                table.insert(
                    v2,
                    {
                        id = tostring(item_id),
                        rank = i,
                        hasPendingFriendRequest = j.has_pending_friend_request == true,
                    }
                )
            end
        end
    end

    return v2
end