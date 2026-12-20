-- Script path: game:GetService("ReplicatedStorage").TextButtonTurrets.ConfirmPurchase.TextButton.InspectTurrets
-- Decompile time: 1.77 ms

repeat
    wait()
until script.Parent.Parent.Parent.Name ~= "TextButton"

local Name = script.Parent.Parent.Parent.Name
local Position = (workspace.SpawnNode2.CFrame * CFrame.Angles(0.5235987755982988, 3.6651914291880923, 0) * CFrame.new(0, 0, 35)).Position
local u36, u37 = CFrame.new(Position, workspace.SpawnNode2.Position):ToOrientation()

script.Parent.MouseButton1Click:Connect(function()
    -- Line: 7
    -- upvalues: Position (val), u37 (val), u36 (val), Name (val)
    shared.closeBtnClicked()

    shared.xPos = Position.X
    shared.yPos = Position.Y
    shared.zPos = Position.Z
    shared.xAngle = math.deg(u37)
    shared.yAngle = math.deg(u36)
    workspace.CurrentCamera.FieldOfView = 48
    _G.inspectmodel = Name

    ;(game:GetService("TweenService")):Create(
        script.Parent.Parent,
        TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, 0),
        {Position = UDim2.new(1, 0, 0, 0)}
    ):Play()

    game.ReplicatedStorage.CloneModules:FireServer(Name, "Turret")
end)