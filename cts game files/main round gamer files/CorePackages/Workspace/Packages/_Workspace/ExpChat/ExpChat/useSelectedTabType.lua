-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.useSelectedTabType
-- Decompile time: 2.96 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent

require(Parent.ExpChatShared)

local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useSignalState = SignalsReact.useSignalState
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore

local function selectRoduxTabType(a1) -- Line: 32
    local ChannelTabs = a1.ChannelTabs

    if ChannelTabs ~= nil
        and ChannelTabs.allChannelTabs ~= nil
        and ChannelTabs.selectedTabName ~= nil then
        local v1 = ChannelTabs.allChannelTabs[ChannelTabs.selectedTabName]
        return v1 and v1.Type or nil
    end

    return nil
end

if FFlagExpChatUseChannelTabsStore then
    return function()
        -- Line: 41
        -- upvalues: React (val), Signals (val), GetChannelTabsStore (val), useSignalState (val)
        return useSignalState(
            (React.useMemo(
                function() -- Line: 44; upvalues: Signals (upval), GetChannelTabsStore (upval)
                    return Signals.createComputed(function(a1) -- Line: 45; upvalues: GetChannelTabsStore (upval)
                        local v1 = GetChannelTabsStore(false).getChannelTabsState(a1)
                        local selectedTabName = v1.selectedTabName

                        if selectedTabName == nil then
                            return nil
                        end

                        local v2 = v1.allChannelTabs[selectedTabName]

                        return v2 and v2.type or nil
                    end)
                end,
                {}
            ))
        )
    end
end

return function() -- Line: 59; upvalues: useSelector (val), selectRoduxTabType (val)
    return useSelector(selectRoduxTabType)
end