-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.CarouselScrolled
-- Decompile time: 1.18 ms

local Parent = script.Parent.Parent
local CarouselIndexSelected = require(Parent.Actions.CarouselIndexSelected)
local Constants = require(Parent.Constants)

return function(a1) -- Line: 6; upvalues: Constants (val), CarouselIndexSelected (val); types: a1: number
    return function(a1_2) -- Line: 7; upvalues: Constants (upval), a1 (val), CarouselIndexSelected (upval)
        local v1 = math.clamp(a1, 1, #(a1_2:getState())[Constants.RoduxKey].Captures)
        a1_2:dispatch((CarouselIndexSelected(v1)))
    end
end