-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.Hooks.useTouchDragScroll
-- Decompile time: 2.37 ms

local UserInputService = game:GetService("UserInputService")
local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local React = require(Parent.React)

require(MediaGallery.MediaGalleryTypes)

return function(a1, a2) -- Line: 15; upvalues: React (val), UserInputService (val); types: a1: table, a2: function
    local v1 = {a2, a1}
    React.useEffect(
        function() -- Line: 19; upvalues: UserInputService (upval), a1 (val), a2 (val)
            local u0 = false
            local u6 = UserInputService.TouchStarted:Connect(function(a1_2)
                -- Line: 22
                -- upvalues: a1 (upval), u0 (ref)
                -- types: a1_2: userdata
                local current = a1.current

                if current then
                    local AbsolutePosition = current.AbsolutePosition
                    local AbsoluteSize = current.AbsoluteSize

                    if AbsolutePosition.X <= a1_2.Position.X
                        and a1_2.Position.X <= AbsolutePosition.X + AbsoluteSize.X
                        and AbsolutePosition.Y <= a1_2.Position.Y
                        and a1_2.Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y then
                        u0 = true
                    end
                end
            end)
            local u12 = UserInputService.TouchEnded:Connect(function() -- Line: 38; upvalues: u0 (ref)
                u0 = false
            end)
            local u18 = UserInputService.TouchDrag:Connect(function(a1) -- Line: 42; upvalues: u0 (ref), a2 (upval)
                if u0 then
                    if a1 == Enum.SwipeDirection.Right then
                        a2("Left")
                        return
                    end

                    if a1 == Enum.SwipeDirection.Left then
                        a2("Right")
                    end
                end
            end)

            return function() -- Line: 52; upvalues: u6 (val), u12 (val), u18 (val)
                u6:Disconnect()
                u12:Disconnect()
                u18:Disconnect()
            end
        end,
        v1
    )
end