-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.OpenUnfilteredThreadsLearnMoreLink
-- Decompile time: 1.38 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local u29 = game:DefineFastString("UnfilteredThreadsLearnMoreUrl", "https://en.help.roblox.com/")

return function()
    -- Line: 13
    -- upvalues: AppPage (val), u29 (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    return function(a1)
        -- Line: 14
        -- upvalues: AppPage (upval), u29 (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
        -- upvalues: NavigateDown (upval)
        local v1 = {name = AppPage.GenericWebPage, detail = u29, extraProps = {title = ""}}

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1:dispatch((NavigateDown(v1, nil)))
    end
end