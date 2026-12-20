-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Components.getPresenceIcon
-- Decompile time: 0.76 ms

local Parent = (script:FindFirstAncestor("PlayerContextualMenu")).Parent
local Images = require(Parent.UIBlox).App.ImageSet.Images

require(script.Parent.Types)

return function(a1, a2) -- Line: 9; upvalues: Images (val); types: a2: table
    if not a1 then
        return nil, nil
    end

    if a1.status == "InGame" then
        return Images["icons/menu/games_small"], a2.iconEmphasis
    end

    if a1.status ~= "Online" and a1.status ~= "InStudio" then
        return nil, nil
    end

    return Images["component_assets/circle_16"], a2.onlinePresence
end