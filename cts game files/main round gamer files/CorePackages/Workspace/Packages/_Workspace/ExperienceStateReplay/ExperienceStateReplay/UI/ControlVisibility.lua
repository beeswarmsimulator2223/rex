-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.ControlVisibility
-- Decompile time: 3.16 ms

local v1 = {}
local Mouse = game:GetService("Players").LocalPlayer:GetMouse()
local TweenService = game:GetService("TweenService")

function v1.setupControl(a1) -- Line: 10; upvalues: Mouse (val), TweenService (val)
    local createTween
    local u2 = os.time()
    local u3 = false
    local u4 = false

    Mouse.Move:Connect(function() -- Line: 15; upvalues: u2 (ref)
        u2 = os.time()
    end)

    a1.ControlBarContainer.MouseEnter:Connect(function() -- Line: 19; upvalues: u3 (ref)
        u3 = true
    end)

    a1.ControlBarContainer.MouseLeave:Connect(function() -- Line: 23; upvalues: u3 (ref)
        u3 = false
    end)

    local u23 = nil

    function createTween() -- Line: 29; upvalues: u23 (ref), TweenService (upval), a1 (val), createTween (val)
        u23 = TweenService:Create(
            a1.ControlBarContainer,
            TweenInfo.new(2),
            {Position = a1.ControlBarContainerNonVisiblePosition}
        )

        if u23 then
            u23.Completed:Connect(function() -- Line: 36; upvalues: createTween (upval)
                createTween()
            end)
            return
        end

        error("Failed to create tween for control visibility")
    end

    createTween()

    task.spawn(function() -- Line: 45; upvalues: u23 (ref), u3 (ref), u2 (ref), u4 (ref), a1 (val)
        while true do
            if not u23 then
                error("No current tween for control visibility")
            end

            if u3 or not (2 < os.time() - u2) then
                if u4 then
                    u4 = false
                    u23:Cancel()

                    a1.ControlBarContainer.Position = a1.ControlBarContainerVisiblePosition
                end
            elseif not u4 then
                u4 = true
                u23:Play()
            end

            task.wait(0.1)
        end
    end)
end

return v1