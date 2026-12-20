-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameMenu.Utility.constructGameLinkUrl
-- Decompile time: 0.41 ms

local Parent_2 = script.Parent.Parent
local Url = require(Parent_2.Network.Url)

return function(a1) -- Line: 4; upvalues: Url (val); types: a1: number
    return (("%*games/%*"):format(Url.DOMAIN, a1))
end