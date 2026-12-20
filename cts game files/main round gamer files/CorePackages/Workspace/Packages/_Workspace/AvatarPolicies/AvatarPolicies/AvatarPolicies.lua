-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarPolicies.AvatarPolicies.AvatarPolicies
-- Decompile time: 0.68 ms

return function(a1) -- Line: 1
    return {
        getAvatarHeaderIcon = function() -- Line: 3; upvalues: a1 (val)
            return a1.AvatarHeaderIcon or "LuaApp/icons/ic-back"
        end,
        getAvatarEditorShowBuyRobuxOnTopBar = function() -- Line: 6; upvalues: a1 (val)
            return a1.AvatarEditorShowBuyRobuxOnTopBar or false
        end,
        getCustomOutfitNames = function() -- Line: 9; upvalues: a1 (val)
            if a1.CustomCostumeNames ~= nil then
                return a1.CustomCostumeNames
            end

            return true
        end,
    }
end