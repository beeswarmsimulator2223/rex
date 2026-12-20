-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useFormFactor
-- Decompile time: 0.67 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local React = require(Parent.React)
local useScreenSize = require(MomentsCommon.Hooks.useScreenSize)
local FormFactor = require(MomentsCommon.Enums.FormFactor)

return function() -- Line: 13; upvalues: useScreenSize (val), React (val), FormFactor (val)
    local u1 = useScreenSize()
    return (React.useMemo(
        function() -- Line: 16; upvalues: u1 (val), FormFactor (upval)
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