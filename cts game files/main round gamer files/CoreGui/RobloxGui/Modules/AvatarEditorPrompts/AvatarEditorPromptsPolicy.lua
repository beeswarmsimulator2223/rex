-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.AvatarEditorPromptsPolicy
-- Decompile time: 0.79 ms

local CorePackages = game:GetService("CorePackages")
local PolicyProvider = require(CorePackages.Packages.PolicyProvider)
local v1 = PolicyProvider.withGetPolicyImplementation((PolicyProvider.GetPolicyImplementations.MemStorageService("app-policy")))

function v1.Mapper(a1) -- Line: 11
    return {
        getCustomOutfitNames = function() -- Line: 13; upvalues: a1 (val)
            if a1.CustomCostumeNames ~= nil then
                return a1.CustomCostumeNames
            end

            return true
        end,
    }
end

return v1