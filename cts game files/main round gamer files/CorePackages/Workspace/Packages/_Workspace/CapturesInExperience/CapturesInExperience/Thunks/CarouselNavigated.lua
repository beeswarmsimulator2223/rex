-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.CarouselNavigated
-- Decompile time: 1.22 ms

local Parent = script.Parent.Parent
local CarouselIndexSelected = require(Parent.Actions.CarouselIndexSelected)
local Constants = require(Parent.Constants)

return function(a1) -- Line: 6; upvalues: Constants (val), CarouselIndexSelected (val)
    return function(a1_2) -- Line: 7; upvalues: Constants (upval), a1 (val), CarouselIndexSelected (upval)
        local Captures = (a1_2:getState())[Constants.RoduxKey].Captures
        local v1 = math.clamp((a1_2:getState())[Constants.RoduxKey].Carousel.SelectedCaptureIndex + (if a1 ~= Constants.CarouselDirection.Left then 1 else -1), 1, #Captures)

        a1_2:dispatch((CarouselIndexSelected(v1)))
    end
end