-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.getRestrictedUserTable
-- Decompile time: 0.82 ms

local success, err = pcall(function() -- Line: 1
    return game:GetService("StudioService")
end)
local u5 = if not success then nil else err
local Parent_2 = script.Parent.Parent

require(Parent_2.util.Types)

return function() -- Line: 10; upvalues: u5 (val)
    if u5 then
        return {{creatorType = "User", id = u5:GetUserId()}}
    end

    return {}
end