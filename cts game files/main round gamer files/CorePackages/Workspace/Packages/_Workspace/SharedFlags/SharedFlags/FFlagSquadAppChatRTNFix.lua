-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagSquadAppChatRTNFix
-- Decompile time: 2.42 ms

local GetFFlagIsSquadEnabled = require(script.Parent.GetFFlagIsSquadEnabled)

if game:DefineFastFlag("SquadAppChatRTNFixWithSquadMainFlag", false) then
    return (GetFFlagIsSquadEnabled())
end

return (game:DefineFastFlag("SquadAppChatRTNFix", false))