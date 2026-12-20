-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.waitForFlashOverlay
-- Decompile time: 0.75 ms

local Parent_2 = script.Parent.Parent
local Constants = require(Parent_2.Constants)

return function(a1) -- Line: 5; upvalues: Constants (val)
    if not a1:getState()[Constants.RoduxKey].IsOverlayFlashActive then
        return
    end

    local v1 = tick()

    while true do
        if not (a1:getState())[Constants.RoduxKey].IsOverlayFlashActive
            or Constants.FlashTimeout < tick() - v1 then
            break
        end

        task.wait()
    end
end