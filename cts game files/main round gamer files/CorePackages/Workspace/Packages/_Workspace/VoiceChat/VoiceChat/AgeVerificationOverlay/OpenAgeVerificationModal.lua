-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChat.VoiceChat.AgeVerificationOverlay.OpenAgeVerificationModal
-- Decompile time: 6.04 ms

local Parent = script:FindFirstAncestor("VoiceChat").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return function(a1)
    -- Line: 14
    -- upvalues: AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- types: a1: string
    return function(a1_2)
        -- Line: 15
        -- upvalues: AppPage (upval), a1 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
        -- upvalues: NavigateDown (upval)
        local v1 = {name = AppPage.AgeVerificationRequired, detail = a1}

        if FFlagSignalsNavP3Dispatch then
            NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
            return
        end

        a1_2:dispatch((NavigateDown(v1)))
    end
end