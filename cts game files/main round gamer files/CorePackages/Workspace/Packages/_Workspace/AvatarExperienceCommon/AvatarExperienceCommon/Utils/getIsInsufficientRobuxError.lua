-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.getIsInsufficientRobuxError
-- Decompile time: 0.95 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.Parent.Types.PurchaseItemsTypes)

return function(a1) -- Line: 8; upvalues: HttpService (val)
    local success, err = pcall(function() -- Line: 9; upvalues: HttpService (upval), a1 (val)
        return string.find((HttpService:JSONDecode(a1.Body)).message or "", "InsufficientTotalBalance")
            ~= nil
    end)

    if not success then
        return false
    end

    return err
end