-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.CreateTemporaryOverlay
-- Decompile time: 2.50 ms

local u0 = {}
local u1 = nil

function u0.hideOverlay() -- Line: 12; upvalues: u1 (ref)
    if u1 then
        u1:Destroy()

        u1 = nil
    end
end

function u0.showOverlay(a1, a2, a3) -- Line: 25; upvalues: u0 (val), u1 (ref)
    u0.hideOverlay()

    local Frame = Instance.new("Frame")
    Frame.Name = "TextOverlay"
    Frame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
    Frame.BackgroundTransparency = 0.5
    Frame.Size = UDim2.new(0.7, 0, 0.1, 0)
    Frame.Position = UDim2.new(0.5, 0, 0.8, 0)
    Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    Frame.ZIndex = 100
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Name = "OverlayLabel"
    TextLabel.Text = a1
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.TextScaled = true
    TextLabel.TextWrapped = true
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(0.8, 0, 0.8, 0)
    TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    TextLabel.Font = Enum.Font.SourceSans
    TextLabel.Parent = Frame
    TextLabel.ZIndex = 200
    Frame.Parent = a3
    u1 = Frame

    task.spawn(function() -- Line: 66; upvalues: a2 (val), u1 (upval), Frame (val), u0 (upval)
        task.wait(a2)

        if u1 == Frame then
            u0.hideOverlay()
        end
    end)
end

return u0