-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.getUserInputIsSelectionOnly
-- Decompile time: 0.38 ms

local UserInputService = game:GetService("UserInputService")
return function() -- Line: 3; upvalues: UserInputService (val)
    return not UserInputService.TouchEnabled and not UserInputService.MouseEnabled
end