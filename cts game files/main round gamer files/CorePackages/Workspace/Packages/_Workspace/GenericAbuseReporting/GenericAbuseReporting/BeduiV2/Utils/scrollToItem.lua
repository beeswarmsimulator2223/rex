-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Utils.scrollToItem
-- Decompile time: 2.81 ms

local Parent = (script:FindFirstAncestor("GenericAbuseReporting")).Parent
local TweenService = game:GetService("TweenService")

require(Parent.React)

return function(a1, a2) -- Line: 13; upvalues: TweenService (val)
    if a1 and a1.current and a2 then
        local ScrollingFrame = a1.current:FindFirstChildWhichIsA("ScrollingFrame", true)

        if not ScrollingFrame then
            return
        end

        task.wait()

        local current = a2.current

        if not current then
            return
        end

        local Y = current.AbsolutePosition.Y
        local v1 = Y + current.AbsoluteSize.Y
        local Y_2 = ScrollingFrame.AbsolutePosition.Y
        local v2 = Y_2 + ScrollingFrame.AbsoluteWindowSize.Y

        if Y_2 <= Y and v1 <= v2 then
            return
        end

        local v3 = Y - ScrollingFrame.AbsolutePosition.Y + ScrollingFrame.CanvasPosition.Y
        local v4 = v1 - ScrollingFrame.AbsolutePosition.Y
            + ScrollingFrame.CanvasPosition.Y
        local Y_3 = ScrollingFrame.CanvasPosition.Y

        if Y < Y_2 then
            Y_3 = v3
        elseif v2 < v1 then
            Y_3 = v4 - ScrollingFrame.AbsoluteWindowSize.Y
        end

        local v5 = math.max(0, (math.min(Y_3, ScrollingFrame.AbsoluteCanvasSize.Y - ScrollingFrame.AbsoluteWindowSize.Y)))
        TweenService:Create(
            ScrollingFrame,
            TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            {CanvasPosition = Vector2.new(0, v5)}
        ):Play()
    end
end