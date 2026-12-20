-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Contexts.ChatPlacementContext
-- Decompile time: 1.73 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local React = require(Parent.React)
local u9 = {
    Unknown = "Unknown",
    ConnectTab = "ConnectTab",
    ChatTab = "ChatTab",
    InExperienceDefault = "InExperienceDefault",
    InExperienceFriendsTab = "InExperienceFriendsTab",
}
local u13 = React.createContext({chatPlacement = u9.Unknown})
local Provider = u13.Provider
local Consumer = u13.Consumer

return {
    Provider = Provider,
    Consumer = Consumer,
    Context = u13,
    Enum = u9,
    useChatPlacementContext = function() -- Line: 40; upvalues: React (val), u13 (val)
        return React.useContext(u13)
    end,
    withChatPlacementContext = function(a1) -- Line: 43; upvalues: React (val), Consumer (val); types: a1: function
        return React.createElement(
            Consumer,
            {
                render = function(a1_2) -- Line: 45; upvalues: a1 (val)
                    return a1(a1_2)
                end,
            }
        )
    end,
    isPlacementInExperience = function(a1) -- Line: 50; upvalues: u9 (val)
        if a1 == u9.InExperienceFriendsTab then
            return true
        end

        return a1 == u9.InExperienceDefault
    end,
}