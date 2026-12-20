-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Ingestion.buildValidMessages
-- Decompile time: 0.84 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)

require(Parent.AppChatNetworking)

local buildConversationMessageFromApi = require(script.Parent.buildConversationMessageFromApi)

return function(a1, a2)
    -- Line: 17
    -- upvalues: Cryo (val), buildConversationMessageFromApi (val)
    -- types: a1: string, a2: table
    return Cryo.List.filterMap(
        a2,
        function(a1_2) -- Line: 18; upvalues: buildConversationMessageFromApi (upval), a1 (val)
            if a1_2 and a1_2.id then
                return buildConversationMessageFromApi(a1_2, a1)
            end

            return nil
        end
    )
end