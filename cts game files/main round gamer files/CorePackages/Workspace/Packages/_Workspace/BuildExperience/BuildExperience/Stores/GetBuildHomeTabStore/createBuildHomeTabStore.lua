-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildHomeTabStore.createBuildHomeTabStore
-- Decompile time: 0.99 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local u12 = {Games = "Games", Previews = "Previews", Inspiration = "Inspiration"}

return {
    BUILD_HOME_TAB = u12,
    createBuildHomeTabStore = function() -- Line: 21; upvalues: Signals (val), u12 (val), SignalsReact (val)
        local u4, v1 = Signals.createSignal(u12.Games)
        return {
            getTab = u4,
            useTab = function() -- Line: 24; upvalues: SignalsReact (upval), u4 (val)
                return SignalsReact.useSignalState(u4)
            end,
            setTab = v1,
        }
    end,
}