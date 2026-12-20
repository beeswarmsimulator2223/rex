-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Hooks.useFormFactor
-- Decompile time: 1.71 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local useScreenSize = require(script.Parent.useScreenSize)
local FormFactor = require(MomentsCommon.Enums.FormFactor)

return function() -- Line: 27; upvalues: useScreenSize (val), React (val), FormFactor (val)
    local u1 = useScreenSize()
    return (React.useMemo(
        function() -- Line: 32; upvalues: u1 (val), FormFactor (upval)
            if u1.X < 600 then
                return FormFactor.MobilePortrait
            end

            if u1.Y < 480 then
                return FormFactor.MobileLandscape
            end

            return FormFactor.Wide
        end,
        {u1}
    ))
end