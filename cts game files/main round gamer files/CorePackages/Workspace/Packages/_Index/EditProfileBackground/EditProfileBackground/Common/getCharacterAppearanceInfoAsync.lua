-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Common.getCharacterAppearanceInfoAsync
-- Decompile time: 0.39 ms

local Players = game:GetService("Players")
return function(a1) -- Line: 3; upvalues: Players (val); types: a1: number
    return Players:GetCharacterAppearanceInfoAsync(a1)
end