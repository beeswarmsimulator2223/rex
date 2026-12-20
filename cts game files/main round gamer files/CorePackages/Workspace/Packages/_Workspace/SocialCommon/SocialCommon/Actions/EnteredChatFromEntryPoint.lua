-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Actions.EnteredChatFromEntryPoint
-- Decompile time: 0.59 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local Rodux = require(Parent.Rodux)

require(SocialCommon.Enums.ChatEntryPointNames)

return Rodux.makeActionCreator(
    script.Name,
    function(a1) -- Line: 22
        return {entryPoint = a1}
    end
)