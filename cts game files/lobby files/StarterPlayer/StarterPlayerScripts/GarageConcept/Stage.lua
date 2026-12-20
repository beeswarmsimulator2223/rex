-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts.GarageConcept.Stage
-- Decompile time: 7.87 ms

local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local Ui = require(script.Parent.Ui)
local u15 = {}
u15.__index = u15
u15.DESKTOP = Vector2.new(1600, 900)
u15.COMPACT = Vector2.new(832, 420)
u15.PREVIEW_ATTRIBUTE = "garage_concept_preview"
local u25 = {}
u25.iphone16promax = {
    left = 62,
    top = 0,
    right = 62,
    bottom = 21,
    device = Vector2.new(956, 440),
}

function u15.preview() -- Line: 17; upvalues: u15 (val), u25 (val)
    local Attribute = workspace:GetAttribute(u15.PREVIEW_ATTRIBUTE)
    return not (type(Attribute) ~= "string") and u25[string.lower(Attribute)] or nil
end

function u15.isCompact() -- Line: 22; upvalues: u15 (val), UserInputService (val)
    if u15.preview() then
        return true
    end

    local CurrentCamera = workspace.CurrentCamera
    local ViewportSize = CurrentCamera and CurrentCamera.ViewportSize or u15.DESKTOP
    local TouchEnabled = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

    if ViewportSize.Y < 560 then
        return true
    end

    return TouchEnabled and ViewportSize.Y < 820
end

function u15.new(a1, a2, a3) -- Line: 35; upvalues: u15 (val), Ui (val)
    local u6 = setmetatable(
        {},
        u15
    )
    u6.previewSpec = u15.preview()
    u6.compact = u15.isCompact()
    local new = Ui.new
    local v1 = {ResetOnSpawn = false, IgnoreGuiInset = true, Enabled = true, Name = a1}
    v1.ScreenInsets = u6.compact
        and not u6.previewSpec and Enum.ScreenInsets.DeviceSafeInsets
        or Enum.ScreenInsets.None
    v1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v1.DisplayOrder = a2
    u6.gui = new("ScreenGui", v1)
    local gui = u6.gui

    if u6.previewSpec then
        local previewSpec = u6.previewSpec
        v1 = Ui.frame({
            Name = "Device",
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(previewSpec.device.X, previewSpec.device.Y),
            Parent = u6.gui,
        })

        Ui.stroke(v1, Color3.fromRGB(255, 255, 255), 2, 0.4)

        for i, v in ipairs({
            {0, 0, previewSpec.left, previewSpec.device.Y},
            {
                previewSpec.device.X - previewSpec.right,
                0,
                previewSpec.right,
                previewSpec.device.Y,
            },
        }) do
            Ui.frame({
                BackgroundTransparency = 0.35,
                ZIndex = 100,
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                Position = UDim2.fromOffset(v[1], v[2]),
                Size = UDim2.fromOffset(v[3], v[4]),
                Parent = v1,
            })
        end

        Ui.frame({
            BackgroundTransparency = 0.45,
            ZIndex = 100,
            BackgroundColor3 = Color3.fromRGB(217, 217, 217),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, -6),
            Size = UDim2.fromOffset(160, 5),
            Parent = v1,
        })

        u6.device = v1
        u6.deviceScale = Ui.new(
            "UIScale",
            {Parent = v1}
        )
        gui = v1
    end

    u6.root = Ui.frame({Name = "Root", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = gui})

    if not u6.previewSpec then
        u6.scale = Ui.new(
            "UIScale",
            {Parent = u6.root}
        )
    end

    u6.maid = Ui.maid()
    u6.gui.Parent = a3

    u6:fit()

    u6.maid:give(
        ((u6.gui:GetPropertyChangedSignal("AbsoluteSize")):Connect(function() -- Line: 98; upvalues: u6 (val)
            u6:fit()
        end))
    )

    return u6
end

function u15:fit() -- Line: 104; upvalues: u15 (val)
    local v1
    local AbsoluteSize = self.gui.AbsoluteSize

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        local CurrentCamera = workspace.CurrentCamera
        AbsoluteSize = CurrentCamera and CurrentCamera.ViewportSize or u15.DESKTOP
    end

    if not self.previewSpec then
        local COMPACT = self.compact and u15.COMPACT or u15.DESKTOP
        v1 = math.clamp(math.min(AbsoluteSize.X / COMPACT.X, AbsoluteSize.Y / COMPACT.Y), if not self.compact then 0.5 else 0.7, 1.6)
        self.scale.Scale = v1
        self.root.Size = UDim2.fromOffset(AbsoluteSize.X / v1, AbsoluteSize.Y / v1)
        self.units = v1

        return
    end

    local previewSpec = self.previewSpec
    v1 = math.min(AbsoluteSize.X / previewSpec.device.X, AbsoluteSize.Y / previewSpec.device.Y)
        * 0.96
    self.deviceScale.Scale = v1
    self.root.Position = UDim2.fromOffset(previewSpec.left, previewSpec.top)
    self.root.Size = UDim2.fromOffset(previewSpec.device.X - previewSpec.left - previewSpec.right, previewSpec.device.Y - previewSpec.top - previewSpec.bottom)
    self.units = v1
end

function u15.leftInset(a1) -- Line: 127; upvalues: GuiService (val)
    if a1.previewSpec then
        return 48
    end

    local v1 = a1.units or 1
    local success, err = pcall(function() -- Line: 132; upvalues: GuiService (upval)
        return GuiService.TopbarInset
    end)

    if success and typeof(err) == "Rect" and 0 < err.Min.X then
        return (math.max(0, (err.Min.X - (a1.gui.AbsolutePosition.X or 0)) / v1))
    end

    if a1.compact then
        return 52
    end

    return 140
end

function u15.toDesign(a1, a2, a3) -- Line: 142
    local v1 = a1.units or 1
    local AbsolutePosition = a1.root.AbsolutePosition

    return (a2 - AbsolutePosition.X) / v1, (a3 - AbsolutePosition.Y) / v1
end

function u15.destroy(a1) -- Line: 148
    a1.maid:clean()
    a1.gui:Destroy()
end

return u15