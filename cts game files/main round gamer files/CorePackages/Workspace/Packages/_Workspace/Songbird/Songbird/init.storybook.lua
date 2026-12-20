-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird["init.storybook"]
-- Decompile time: 1.29 ms

local Songbird = script:FindFirstAncestor("Songbird")
local RoactCompat = require(Songbird.Parent.Dev.RoactCompat)
local MusicTestingUtils = require(Songbird.Parent.Dev.MusicTestingUtils)

return {
    name = Songbird.Name,
    roact = RoactCompat,
    storyRoots = {Songbird.Components},
    mapStory = function(a1) -- Line: 12; upvalues: RoactCompat (val), MusicTestingUtils (val)
        return function(a1_2) -- Line: 13; upvalues: RoactCompat (upval), MusicTestingUtils (upval), a1 (val)
            return RoactCompat.createElement(
                MusicTestingUtils.ContextProviders,
                {theme = a1_2.theme, overlayGui = a1_2.focus, host = a1_2.host},
                RoactCompat.createElement(a1, a1_2)
            )
        end
    end,
}