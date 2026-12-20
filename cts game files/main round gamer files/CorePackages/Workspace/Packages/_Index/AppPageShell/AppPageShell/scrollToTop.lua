-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.scrollToTop
-- Decompile time: 2.05 ms

local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Parent = (script:FindFirstAncestor("AppPageShell")).Parent
local Responsive = require(Parent.Responsive)

return function(a1)
    -- Line: 18
    -- upvalues: UserGameSettings (val), Responsive (val), TweenService (val), GuiService (val)
    -- types: a1: userdata
    if UserGameSettings.ReducedMotion then
        a1.CanvasPosition = Vector2.new(0, 0)
        return
    end

    if (Responsive.GetInputModeStore(false).getLastInputType(false))
        ~= Responsive.Input.Directional then
        a1:ScrollToTop()
        return
    end

    local v1 = TweenService:Create(
        a1,
        TweenInfo.new(0.3),
        {CanvasPosition = Vector2.new(0, 0)}
    )
    v1:Play()

    v1.Completed:Connect(function() -- Line: 26; upvalues: GuiService (upval), a1 (val)
        GuiService:Select(a1)

        task.defer(function() -- Line: 29; upvalues: a1 (upval), GuiService (upval)
            if a1.Parent ~= nil then
                GuiService:Select(a1)
            end
        end)
    end)
end