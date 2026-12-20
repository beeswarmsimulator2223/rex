-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.constructGameThumbnailUrl
-- Decompile time: 0.50 ms

return function(a1, a2, a3) -- Line: 9; types: a1: string, a2: number, a3: number
    return (("rbxthumb://type=GameThumbnail&id=%*&w=%*&h=%*"):format(a1, a2, a3))
end