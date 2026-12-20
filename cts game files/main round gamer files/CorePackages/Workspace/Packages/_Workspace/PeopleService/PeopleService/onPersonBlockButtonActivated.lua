-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.onPersonBlockButtonActivated
-- Decompile time: 1.92 ms

local Parent = (script:FindFirstAncestor("PeopleService")).Parent
local Promise = require(Parent.Promise)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 36
    -- upvalues: Promise (val)
    -- types: a1: userdata, a3: number, a4: string, a5: table
    a2:trackBlockUserButtonClick(a1.UserId, a3, a4)

    local v1 = {
        action = function(a1_2, a2_2, a3_2, a4_2)
            -- Line: 46
            -- upvalues: a2 (val), a1 (val), a3 (val), a4 (val)
            -- types: a2_2: string, a3_2: string
            if a3_2 == "blockUser" then
                a2:trackBlockUser(a1.UserId, a3, a4)
                return
            end

            if a3_2 == "unblockUser" then
                a2:trackUnblockUser(a1.UserId, a3, a4)
                return
            end

            if a3_2 == "blockUserButtonClick" then
                a2:trackBlockUserButtonClick(a1.UserId, a3, a4)
            end
        end,
    }
    local v2 = {
        player = a1,
        closeModal = function() -- Line: 61
        end,
        analytics = v1,
        source = a4,
    }
    v2.onBlockingSuccess = a6 and a6.onBlockingSuccess or nil
    local u21 = nil

    return {
        useToastFlow = true,
        modalProps = v2,
        promise = Promise.new(function(a1) -- Line: 69; upvalues: u21 (ref)
            u21 = a1
        end),
        resolvePromise = u21,
    }
end