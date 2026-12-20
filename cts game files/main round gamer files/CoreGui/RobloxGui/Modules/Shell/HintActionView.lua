-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Shell.HintActionView
-- Decompile time: 5.75 ms

local CorePackages = game:GetService("CorePackages")
local Shell = game:GetService("CoreGui"):FindFirstChild("RobloxGui"):FindFirstChild("Modules"):FindFirstChild("Shell")
local ContextActionService = game:GetService("ContextActionService")
local TextService = game:GetService("TextService")
local GlobalSettings = require(Shell:FindFirstChild("GlobalSettings"))
local Utility = require(Shell:FindFirstChild("Utility"))
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local getFFlagDebugLuaAppAlwaysUseGamepad = (require(CorePackages.Workspace.Packages.SharedFlags)).getFFlagDebugLuaAppAlwaysUseGamepad

return function(a1, a2, a3)
    -- Line: 26
    -- upvalues: Create (val), GlobalSettings (val), TextService (val), Utility (val), ContextActionService (val)
    -- upvalues: getFFlagDebugLuaAppAlwaysUseGamepad (val), RoactGamepad (val)
    if a3 == nil then
        a3 = UDim2.new(1, -1, 1, -1)
    end

    local v1 = {}

    if a2 == nil or #a2 == 0 then
        a2 = "DefaultHintAction"
    end

    local u27 = Create("Frame")({
        Name = "HintActionContainer",
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 0, 0, 0),
        Parent = a1,
    })
    local u39 = Create("TextLabel")({
        Name = "HintActionText",
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 10,
        Font = GlobalSettings.RegularFont,
        FontSize = GlobalSettings.TitleSize,
        TextColor3 = GlobalSettings.WhiteTextColor,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = u27,
    })
    local u50 = Create("ImageLabel")({
        Name = "HintActionImage",
        BackgroundTransparency = 1,
        Image = "",
        ZIndex = 10,
        Size = UDim2.new(0, 83, 0, 83),
        Parent = u27,
    })

    local function updateLayout()
        -- Line: 69
        -- upvalues: TextService (upval), u39 (val), Utility (upval), u50 (val), u27 (val), a3 (ref)
        local TextSize = TextService:GetTextSize(u39.Text, Utility.ConvertFontSizeEnumToInt(u39.FontSize), u39.Font, (Vector2.new(0, 0)))
        u39.Size = UDim2.new(0, TextSize.x, 0, u50.Size.Y.Offset)
        u39.Position = UDim2.new(1, -TextSize.x, 0, -4)
        u27.Size = UDim2.new(0, TextSize.x + u50.Size.X.Offset + 8, 0, u50.Size.Y.Offset)
        u27.Position = UDim2.new(a3.X.Scale, a3.X.Offset * u27.Size.X.Offset, a3.Y.Scale, a3.Y.Offset * u27.Size.Y.Offset)
    end

    function v1.BindAction(a1, a2_2, a3)
        -- Line: 86
        -- upvalues: ContextActionService (upval), a2 (ref), getFFlagDebugLuaAppAlwaysUseGamepad (upval)
        -- upvalues: RoactGamepad (upval)
        if not a2_2 then
            return
        end

        ContextActionService:UnbindCoreAction(a2)

        if getFFlagDebugLuaAppAlwaysUseGamepad() and RoactGamepad.Config.DebugKeyboardBindings then
            local v1 = RoactGamepad.Config.DebugKeyboardBindings[a3] or {}
            ContextActionService:BindCoreAction(a2, a2_2, false, a3, (table.unpack(v1)))

            return
        end

        ContextActionService:BindCoreAction(a2, a2_2, false, a3)
    end

    function v1.UnbindAction(a1) -- Line: 100; upvalues: ContextActionService (upval), a2 (ref)
        ContextActionService:UnbindCoreAction(a2)
    end

    function v1.SetParent(a1, a2) -- Line: 104; upvalues: u27 (val)
        u27.Parent = a2
    end

    function v1.SetVisible(a1, a2) -- Line: 108; upvalues: u27 (val)
        u27.Visible = a2
    end

    function v1.SetTransparency(a1, a2) -- Line: 112; upvalues: u39 (val), u50 (val)
        u39.TextTransparency = a2
        u50.ImageTransparency = a2
    end

    function v1.SetVisibleWithTween(a1, a2) -- Line: 117; upvalues: Utility (upval), u39 (val), u50 (val)
        Utility.PropertyTweener(u39, "TextTransparency", u39.TextTransparency, a2, 0.25, Utility.EaseOutQuad, true)
        Utility.PropertyTweener(u50, "ImageTransparency", u50.ImageTransparency, a2, 0.25, Utility.EaseOutQuad, true)
    end

    function v1.SetText(a1, a2) -- Line: 122; upvalues: u39 (val), updateLayout (val)
        if a2 == u39.Text then
            return
        end

        u39.Text = a2
        updateLayout()
    end

    function v1.SetImage(a1, a2) -- Line: 131; upvalues: u50 (val)
        if a2 == u50.Image then
            return
        end

        u50.Image = a2
    end

    return v1
end