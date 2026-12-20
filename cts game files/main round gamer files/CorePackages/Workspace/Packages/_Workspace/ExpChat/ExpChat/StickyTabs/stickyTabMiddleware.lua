-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.StickyTabs.stickyTabMiddleware
-- Decompile time: 2.58 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local FriendsChatChannelAdded = require(ExpChat.Actions.FriendsChatChannelAdded)
local LocalTextChannelParticipantAdded = require(ExpChat.Actions.LocalTextChannelParticipantAdded)
local UniverseChatChannelAdded = require(ExpChat.Actions.UniverseChatChannelAdded)
local StickyTabObserver = require(script.Parent.StickyTabObserver)

require(script.Parent.StickyTabsStore)

local u27 = {}

u27[LocalTextChannelParticipantAdded.name] = function(a1) -- Line: 12
    return a1.textChannel.Name
end

u27[UniverseChatChannelAdded.name] = function(a1) -- Line: 15
    return a1.channelName
end

u27[FriendsChatChannelAdded.name] = function(a1) -- Line: 18
    return a1.channelName
end

return function(a1, a2) -- Line: 23; upvalues: u27 (val), StickyTabObserver (val); types: a1: function
    return function(a1_2) -- Line: 27; upvalues: a1 (val), u27 (upval), a2 (val), StickyTabObserver (upval)
        local v1 = a1(a1_2)
        local type_2 = if type(a1_2) ~= "table" then nil else a1_2.type
        local v2 = if type(type_2) ~= "string" then nil else u27[type_2]

        if v2 then
            local v3 = v2(a1_2)
            local ChannelTabs = a2:getState().ChannelTabs

            if ChannelTabs and ChannelTabs.allChannelTabs[v3] then
                StickyTabObserver:goToStickyTab(v3)
            end
        end

        return v1
    end
end