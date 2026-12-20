-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Actions.UniverseChatSystemMessageAdded
-- Decompile time: 2.35 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local Rodux = require(Parent.Rodux)
local FFlagExpChatDictation = (require(Parent.SharedFlags)).FFlagExpChatDictation

return Rodux.makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4, a5)
        -- Line: 18
        -- upvalues: FFlagExpChatDictation (val)
        -- types: a1: string, a2: string, a3: string?, a4: boolean?, a5: function?
        return {
            text = a1,
            channelNameOverride = a2,
            metadata = a3,
            isError = if not FFlagExpChatDictation then nil else a4,
            postProcessMessage = a5,
        }
    end
)