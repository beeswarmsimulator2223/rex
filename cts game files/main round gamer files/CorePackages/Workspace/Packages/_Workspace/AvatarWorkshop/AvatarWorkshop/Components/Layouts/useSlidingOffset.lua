-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.Layouts.useSlidingOffset
-- Decompile time: 3.42 ms

local TweenService = game:GetService("TweenService")
local Parent = script:FindFirstAncestor("AvatarWorkshop").Parent
local React = require(Parent.React)
local usePreferences = require(Parent.Foundation).Hooks.usePreferences
local u23 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: usePreferences (val), React (val), TweenService (val), u23 (val)
    -- types: a1: table, a2: number, a3: boolean
    local reducedMotion = usePreferences().reducedMotion
    local u9 = React.useRef(a3)
    local v1 = {a1, a2, a3, reducedMotion}

    React.useEffect(
        function()
            -- Line: 20
            -- upvalues: a1 (val), a2 (val), u9 (val), a3 (val), reducedMotion (val), TweenService (upval), u23 (upval)
            local current = a1.current

            if current == nil then
                return
            end

            local v1 = UDim2.fromOffset(0, a2)
            local v2 = false

            if u9.current ~= a3 then
                v2 = not reducedMotion
            end

            u9.current = a3

            if not v2 then
                current.Position = v1
                return
            end

            local u23_2 = TweenService:Create(
                current,
                u23,
                {Position = v1}
            )
            u23_2:Play()

            return function() -- Line: 37; upvalues: u23_2 (val)
                u23_2:Cancel()
            end
        end,
        v1
    )
end