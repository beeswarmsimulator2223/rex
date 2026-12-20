-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialReducerAdaptors.SocialReducerAdaptors.usersActionAdaptor
-- Decompile time: 1.05 ms

local SocialReducerAdaptors = script:FindFirstAncestor("SocialReducerAdaptors")
local llama = require(SocialReducerAdaptors.dependencies).llama

return function(a1) -- Line: 16; upvalues: llama (val)
    local function userUpdatedFromUser(a1_2) -- Line: 17; upvalues: a1 (val); types: a1_2: table
        return a1.Actions.UserUpdated({
            id = a1_2.id,
            username = a1_2.name,
            displayName = a1_2.displayName,
            hasVerifiedBadge = a1_2.hasVerifiedBadge,
            created = a1_2.created,
        })
    end

    return {
        AddUser = function(a1) -- Line: 28; upvalues: userUpdatedFromUser (val)
            return {userUpdatedFromUser(a1.user)}
        end,
        AddUsers = function(a1) -- Line: 32; upvalues: llama (upval), userUpdatedFromUser (val)
            return llama.Dictionary.values(llama.Dictionary.map(a1.users, userUpdatedFromUser))
        end,
    }
end