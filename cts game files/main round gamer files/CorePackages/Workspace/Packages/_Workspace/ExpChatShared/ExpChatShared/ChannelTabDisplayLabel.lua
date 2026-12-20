-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChatShared.ExpChatShared.ChannelTabDisplayLabel
-- Decompile time: 2.33 ms

local TabTypes = require(script.Parent.TabTypes)
local getOtherDisplayNameInWhisperChannel = require(script.Parent.getOtherDisplayNameInWhisperChannel)

return {
    LocalizationKeys = {
        yourServer = "CoreScripts.TextChat.ChannelTabs.Here",
        moreServers = "CoreScripts.TextChat.ChannelTabs.Global2",
        friends = "CoreScripts.TextChat.ChannelTabs.Friends",
        system = "CoreScripts.TextChat.ChannelTabs.System",
        team = "CoreScripts.TextChat.ChannelTabs.Team",
    },
    getDisplayLabel = function(a1, a2, a3, a4, a5)
        -- Line: 23
        -- upvalues: getOtherDisplayNameInWhisperChannel (val), TabTypes (val)
        -- types: a2: string, a3: userdata?, a4: userdata?, a5: table
        if a1 ~= "TextChat" then
            if a1 == "UniverseChat" then
                if string.find(a2, "RBXGlobal") then
                    return a5.moreServers
                end

                return a2
            end

            if a1 == "FriendsChat" then
                return a5.friends
            end

            TabTypes.unreachable(a1)

            return a2
        end

        if string.find(a2, "RBXGeneral") then
            return a5.yourServer
        end

        if string.find(a2, "RBXSystem") then
            return a5.system
        end

        if string.find(a2, "^RBXTeam") then
            return a5.team
        end

        if string.find(a2, "^RBXWhisper") and a3 and a4 then
            return getOtherDisplayNameInWhisperChannel(a3, a4) or a2
        end

        return a2
    end,
}