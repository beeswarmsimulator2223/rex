-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Backpack.Backpack.BackpackScript
-- Decompile time: 198.28 ms

local MakeSlot, v1
local Parent = script:FindFirstAncestor("Backpack").Parent
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Modules = RobloxGui.Modules
local Signals = require(Parent.Signals)
local InExperienceTopBar = require(Parent.InExperienceTopBar)
local SettingsShowSignal = require(Parent.CoreScriptsCommon).SettingsShowSignal
local InExperienceAppChatModal = require(Parent.AppChat.InExperienceAppChatModal)
local FFlagMountCoreGuiBackpack = require(Modules.Flags.FFlagMountCoreGuiBackpack)
local isInExperienceUIVREnabled = require(Parent.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(Parent.SharedExperimentDefinition).InExperienceUIVRIXP
local FFlagTopBarSignalizeSetCores = InExperienceTopBar.Flags.FFlagTopBarSignalizeSetCores
local RobloxTranslator = require(Parent.RobloxTranslator)
local Responsive = require(Parent.Responsive)
local FFlagBackpackResponsiveUnits = require(Parent.SharedFlags).FFlagBackpackResponsiveUnits
local System = require(Parent.System)
local u68 = game:DefineFastFlag("EnableHotbarHide", false)
local FFlagStudioDeviceSimVRSwitchFixes = require(Parent.SharedFlags).FFlagStudioDeviceSimVRSwitchFixes
local u73 = {OpenClose = nil, IsHotbarVisible = false, IsOpen = false}
u73.StateChanged = Instance.new("BindableEvent")
u73.ModuleName = "Backpack"
u73.KeepVRTopbarOpen = true
u73.VRIsExclusive = true
u73.VRClosesNonExclusive = true
local u226 = 60
local Size14 = Enum.FontSize.Size14
local u88 = 0.5 * UserGameSettings.PreferredTransparency
local u93 = Color3.new(0.12156862745098039, 0.12156862745098039, 0.12156862745098039)
local u98 = Color3.new(0.19215686274509805, 0.19215686274509805, 0.19215686274509805)
local u103 = Color3.new(0.35294117647058826, 0.5568627450980392, 0.9137254901960784)
local u106 = 0.5 * UserGameSettings.PreferredTransparency
local u111 = Color3.new(1, 1, 1)

UDim2.new(0, 14, 0, 9)

local Value = Enum.KeyCode.Backquote.Value
local u124 = Color3.new(0, 0.6352941176470588, 1)
local u125 = "   Search"
local u130 = Color3.new(0.37, 0.37, 0.37)
local u133 = 0.15 * UserGameSettings.PreferredTransparency
local Value_2 = Enum.KeyCode.Zero.Value
local Value_3 = Enum.KeyCode.Backspace.Value
local u138 = {
    [Enum.UserInputType.Gamepad1] = true,
    [Enum.UserInputType.Gamepad2] = true,
    [Enum.UserInputType.Gamepad3] = true,
    [Enum.UserInputType.Gamepad4] = true,
    [Enum.UserInputType.Gamepad5] = true,
    [Enum.UserInputType.Gamepad6] = true,
    [Enum.UserInputType.Gamepad7] = true,
    [Enum.UserInputType.Gamepad8] = true,
}
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local VRService = game:GetService("VRService")
local GamepadService = game:GetService("GamepadService")

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local FFlagResponsiveUnitsDeprecateTenFoot = (require(Parent.SharedFlags)).FFlagResponsiveUnitsDeprecateTenFoot
local u209 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()

if u209 then
    u209 = not FFlagResponsiveUnitsDeprecateTenFoot
end

local Create = require(Parent.AppCommonLib).Create
local GameTranslator = require(Modules.GameTranslator)

pcall(function() -- Line: 126; upvalues: u125 (ref), RobloxTranslator (val)
    u125 = RobloxTranslator:FormatByKey("InGame.UnknownNamespace.BACKPACK_SEARCH")
end)

local u224 = true

if u209 then
    u226 = 100
    Size14 = Enum.FontSize.Size24
end

local u228 = false

if not FFlagBackpackResponsiveUnits then
    v1 = UserInputService.TouchEnabled and GuiService:GetScreenResolution().X < 1024
else
    local v2 = false

    if Responsive.GetInputModeStore().getPreferredInputType() == Responsive.Input.Touch then
        v2 = GuiService:GetScreenResolution().X < 1024
    end

    v1 = v2
end

local LocalPlayer = Players.LocalPlayer
local u270 = nil
local u271 = nil
local u272 = nil
local u273 = nil
local u274 = nil
local u275 = nil
local u276 = nil
local u277 = nil
local u278 = nil
local u279 = nil
local u280 = nil
local u281 = nil
local u282 = nil
local u283 = nil
local u284 = {}
local u285 = nil
local u286 = {}
local u287 = {}
local u288 = {}
local u289 = 0
local u290 = nil
local u291 = false
local u292 = false
local u293 = false
local u294 = false
local u295 = {}
local u296 = {}
local u297 = {}
local u298 = false
local u299 = 0
local u302 = if not v1 then 10 else 3
local u305 = if not v1 then 4 else 2
local u306 = nil
local u307 = nil
u73.BackpackEmpty = Create("BindableEvent")({Name = "BackpackEmpty"})
u73.BackpackItemAdded = Create("BindableEvent")({Name = "BackpackAdded"})
u73.BackpackItemRemoved = Create("BindableEvent")({Name = "BackpackRemoved"})

local function NewGui(a1, a2) -- Line: 202; upvalues: Size14 (ref)
    local v1 = Instance.new(a1)
    v1.Name = a2
    v1.BackgroundColor3 = Color3.new(0, 0, 0)
    v1.BackgroundTransparency = 1
    v1.BorderColor3 = Color3.new(0, 0, 0)
    v1.BorderSizePixel = 0
    v1.Size = UDim2.new(1, 0, 1, 0)

    if a1:match("Text") then
        v1.TextColor3 = Color3.new(1, 1, 1)
        v1.Text = ""
        v1.Font = Enum.Font.SourceSans
        v1.FontSize = Size14
        v1.TextWrapped = true

        if a1 == "TextButton" then
            v1.Font = Enum.Font.SourceSansBold
            v1.BorderSizePixel = 1
        end
    end

    return v1
end

local function FindLowestEmpty() -- Line: 224; upvalues: u302 (ref), u284 (val)
    local v1
    local v2 = u302

    for i = 1, v2 do
        v1 = u284[i]

        if not v1.Tool then
            return v1
        end
    end

    return nil
end

function u73.IsInventoryEmpty() -- Line: 234; upvalues: u302 (ref), u284 (val)
    local v1
    local v2 = u302 + 1
    local v3 = #u284

    for i = v2, v3 do
        v1 = u284[i]

        if v1 and v1.Tool then
            return false
        end
    end

    return true
end

local function UseGazeSelection() -- Line: 246
    return false
end

local function AdjustHotbarFrames(a1)
    -- Line: 250
    -- upvalues: u274 (ref), u302 (ref), u289 (ref), u68 (val), u284 (val), u272 (ref), u73 (val)
    local Tool, v1, v2

    if not u274 then
        return
    end

    local Visible = u274.Visible
    local v3 = Visible and u302 or u289
    local v4 = 0

    if not u68 then
        v1 = v3 >= 1
    else
        v1 = false

        if v3 >= 1 then
            v1 = not a1
        end
    end

    local v5 = u302

    for i = 1, v5 do
        v2 = u284[i]
        Tool = if not u68 then v2.Tool else v2.Tool and not a1

        if Tool then
            v4 = v4 + 1
            v2:Readjust(v4, v3)

            v2.Frame.Visible = true
        elseif not Visible then
            v2.Frame.Visible = false
        else
            v4 = v4 + 1
            v2:Readjust(v4, v3)

            v2.Frame.Visible = true
        end
    end

    if u272 then
        v5 = u272
        local v6 = not Visible

        if v6 then
            v6 = v1

            if not v6 then
                local v7
                local v8 = u302 + 1
                v2 = #u284

                for j = v8, v2 do
                    v7 = u284[j]

                    if v7 and v7.Tool then
                        v5.Visible = true
                        u272.Position = UDim2.new(0.5, -15, 1, if not v1 then -50 else -110)
                        u73.IsHotbarVisible = v1

                        return
                    end
                end

                v6 = false
            end
        end

        v5.Visible = v6
        u272.Position = UDim2.new(0.5, -15, 1, if not v1 then -50 else -110)
    end

    u73.IsHotbarVisible = v1
end

local function UpdateScrollingFrameCanvasSize() -- Line: 278; upvalues: u276 (ref), u277 (ref), u226 (ref)
    if u276 and u277 then
        local v1 = math.floor(u276.AbsoluteSize.X / (u226 + 5))
        local v2 = math.ceil((#(u277:GetChildren()) - 1) / v1) * (u226 + 5) + 5
        u276.CanvasSize = UDim2.new(0, 0, 0, v2)
    end
end

local function AdjustInventoryFrames()
    -- Line: 288
    -- upvalues: u302 (ref), u284 (val), UpdateScrollingFrameCanvasSize (val)
    local v1
    local v2 = u302 + 1
    local v3 = #u284

    for i = v2, v3 do
        v1 = u284[i]
        v1.Frame.LayoutOrder = v1.Index
        v1.Frame.Visible = v1.Tool ~= nil
    end

    UpdateScrollingFrameCanvasSize()
end

local function UpdateBackpackLayout()
    -- Line: 297
    -- upvalues: u271 (ref), u274 (ref), u302 (ref), u226 (ref), u305 (val), u276 (ref), AdjustHotbarFrames (val)
    -- upvalues: AdjustInventoryFrames (val)
    if u271 and u274 then
        u271.Size = UDim2.new(0, 5 + u302 * (u226 + 5), 0, u226 + 5 + 5)
        u271.Position = UDim2.new(0.5, -u271.Size.X.Offset / 2, 1, -u271.Size.Y.Offset)
        u274.Size = UDim2.new(0, u271.Size.X.Offset, 0, u271.Size.Y.Offset * u305 + 40)
        u274.Position = UDim2.new(0.5, -u274.Size.X.Offset / 2, 1, u271.Position.Y.Offset - u274.Size.Y.Offset)

        if u276 then
            u276.Size = UDim2.new(1, u276.ScrollBarThickness + 1, 1, -40)
            u276.Position = UDim2.new(0, 0, 0, 40)
        end

        AdjustHotbarFrames()
        AdjustInventoryFrames()
    end
end

local function Clamp(a1, a2, a3) -- Line: 329
    return (math.min(a2, (math.max(a1, a3))))
end

local function CheckBounds(a1, a2, a3) -- Line: 333
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X < a2 then
        v1 = false

        if a2 <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y < a3 then
                v1 = a3 <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

local function GetOffset(a1, a2) -- Line: 339
    return (a1.AbsolutePosition + a1.AbsoluteSize / 2 - a2).magnitude
end

local function DisableActiveHopper() -- Line: 344; upvalues: u290 (ref), u286 (val)
    u290:ToggleSelect()
    u286[u290]:UpdateEquipView()

    u290 = nil
end

local function UnequipAllTools() -- Line: 350; upvalues: u282 (ref), u290 (ref), u286 (val)
    if u282 then
        u282:UnequipTools()

        if u290 then
            u290:ToggleSelect()
            u286[u290]:UpdateEquipView()

            u290 = nil
        end
    end
end

local function EquipNewTool(a1) -- Line: 359; upvalues: u282 (ref), u290 (ref), u286 (val), u281 (ref)
    if u282 then
        u282:UnequipTools()

        if u290 then
            u290:ToggleSelect()
            u286[u290]:UpdateEquipView()

            u290 = nil
        end
    end

    if not a1:IsA("HopperBin") then
        a1.Parent = u281
        return
    end

    a1:ToggleSelect()
    u286[a1]:UpdateEquipView()

    u290 = a1
end

local function IsEquipped(a1) -- Line: 371; upvalues: u281 (ref)
    return a1 and (a1:IsA("HopperBin") and a1.Active or a1.Parent == u281)
end

function MakeSlot(a1, a2)
    -- Line: 375
    -- upvalues: u284 (val), u106 (ref), u98 (val), u93 (val), u271 (ref), u226 (ref), GameTranslator (val), u302 (ref)
    -- upvalues: u274 (ref), u289 (ref), u292 (ref), u228 (ref), ContextActionService (val), u307 (ref), u286 (val)
    -- upvalues: u285 (ref), u281 (ref), u306 (ref), NewGui (val), u103 (val), u288 (val)
    -- upvalues: UpdateScrollingFrameCanvasSize (val), u282 (ref), u290 (ref), u283 (ref), u111 (val), MakeSlot (val)
    -- upvalues: u277 (ref), u294 (ref), u287 (val), Value_2 (val), u276 (ref)
    local v1 = a2 or #u284 + 1
    local u8 = {Tool = nil, Index = v1, Frame = nil}
    local u11 = nil
    local u12 = nil
    local u13 = nil
    local u14 = nil
    local u15 = nil
    local u16 = nil
    local u18 = nil
    local u153 = nil

    local function UpdateSlotFading() -- Line: 400; upvalues: u11 (ref), u106 (upval), u98 (upval), u93 (upval)
        u11.SelectionImageObject = nil
        u11.BackgroundTransparency = if not u11.Draggable then u106 else 0
        u11.BackgroundColor3 = u11.Draggable and u98 or u93
    end

    function u8.Readjust(a1, a2, a3) -- Line: 406; upvalues: u271 (upval), u226 (upval), u11 (ref)
        local v1 = u271.Size.X.Offset / 2
        local v2 = u226 + 5
        local v3 = a2 - (a3 / 2 + 0.5)
        u11.Position = UDim2.new(0, v1 - u226 / 2 + v2 * v3, 0, 5)
    end

    function u8:Fill(a2)
        -- Line: 414
        -- upvalues: u13 (ref), u14 (ref), GameTranslator (upval), u18 (ref), u15 (ref), u302 (upval), u274 (upval)
        -- upvalues: u11 (ref), u289 (upval), u292 (upval), u228 (upval), ContextActionService (upval), u307 (upval)
        -- upvalues: u286 (upval), u285 (upval), u284 (upval)
        local v1

        if not a2 then
            return self:Clear()
        end

        self.Tool = a2

        local function assignToolData()
            -- Line: 421
            -- upvalues: a2 (val), u13 (upval), u14 (upval), GameTranslator (upval), u18 (upval)
            local TextureId = a2.TextureId
            u13.Image = TextureId

            if TextureId == "" then
                u14.Visible = true
            else
                u14.Visible = false
            end

            GameTranslator:TranslateAndRegister(u14, a2, a2.Name)

            if u18 and a2:IsA("Tool") then
                GameTranslator:TranslateAndRegister(u18, a2, a2.ToolTip)

                local v1 = u18.TextBounds.X + 6
                u18.Size = UDim2.new(0, v1, 0, 16)
                u18.Position = UDim2.new(0.5, -v1 / 2, 0, -25)
            end
        end

        assignToolData()

        if u15 then
            u15:disconnect()

            u15 = nil
        end

        u15 = a2.Changed:connect(function(a1) -- Line: 447; upvalues: assignToolData (val)
            if a1 == "TextureId" or a1 == "Name" or a1 == "ToolTip" then
                assignToolData()
            end
        end)
        local v2 = self.Index <= u302
        local Visible = u274.Visible

        if not v2 or Visible then
            u11.Draggable = true
        end

        self:UpdateEquipView()

        if v2 then
            u289 = u289 + 1

            if u292 and u289 >= 1 and not u228 then
                u228 = true
                ContextActionService:BindAction("RBXHotbarEquip", u307, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
            end
        end

        u286[a2] = self
        local v3 = u302

        for i = 1, v3 do
            v1 = u284[i]

            if not v1.Tool then
                u285 = v1
                return
            end
        end

        u285 = nil
    end

    function u8:Clear()
        -- Line: 484
        -- upvalues: u15 (ref), u13 (ref), u14 (ref), u18 (ref), u11 (ref), u302 (upval), u289 (upval), u228 (upval)
        -- upvalues: ContextActionService (upval), u286 (upval), u285 (upval), u284 (upval)
        local v1

        if not self.Tool then
            return
        end

        if u15 then
            u15:disconnect()

            u15 = nil
        end

        u13.Image = ""
        u14.Text = ""

        if u18 then
            u18.Text = ""
            u18.Visible = false
        end

        u11.Draggable = false
        self:UpdateEquipView(true)

        if self.Index <= u302 then
            u289 = u289 - 1

            if u289 < 1 then
                u228 = false
                ContextActionService:UnbindAction("RBXHotbarEquip")
            end
        end

        u286[self.Tool] = nil
        self.Tool = nil
        local v2 = u302

        for i = 1, v2 do
            v1 = u284[i]

            if not v1.Tool then
                u285 = v1
                return
            end
        end

        u285 = nil
    end

    function u8:UpdateEquipView(a2)
        -- Line: 517
        -- upvalues: u281 (upval), u306 (upval), u8 (val), u16 (ref), NewGui (upval), u11 (ref), u103 (upval)
        -- upvalues: u106 (upval), u98 (upval), u93 (upval)
        if not a2 then
            local Tool = self.Tool

            if Tool and (Tool:IsA("HopperBin") and Tool.Active or Tool.Parent == u281) then
                u306 = u8

                if not u16 then
                    local v1
                    u16 = NewGui("Frame", "Equipped")
                    u16.ZIndex = u11.ZIndex

                    for k, v in pairs({{0.1, 1, 0, 0}, {0.8, 0.1, 0.1, 0}, {0.1, 1, 0.9, 0}, {0.8, 0.1, 0.1, 0.9}}) do
                        v1 = NewGui("Frame", "Edge")
                        v1.BackgroundTransparency = 0
                        v1.BackgroundColor3 = u103
                        v1.Size = UDim2.new(v[1], 0, v[2], 0)
                        v1.Position = UDim2.new(v[3], 0, v[4], 0)
                        v1.ZIndex = u16.ZIndex
                        v1.Parent = u16
                    end
                end

                u16.Parent = u11
            elseif u16 then
                u16.Parent = nil
            end
        elseif u16 then
            u16.Parent = nil
        end

        u11.SelectionImageObject = nil
        u11.BackgroundTransparency = if not u11.Draggable then u106 else 0
        u11.BackgroundColor3 = u11.Draggable and u98 or u93
    end

    function u8:IsEquipped() -- Line: 549; upvalues: u281 (upval)
        local Tool = self.Tool
        return Tool and (Tool:IsA("HopperBin") and Tool.Active or Tool.Parent == u281)
    end

    function u8:Delete()
        -- Line: 553
        -- upvalues: u288 (upval), u11 (ref), u284 (upval), UpdateScrollingFrameCanvasSize (upval)
        u288[u11] = nil
        u11:Destroy()
        table.remove(u284, self.Index)

        local v1 = #u284

        for i = self.Index, v1 do
            u284[i]:SlideBack()
        end

        UpdateScrollingFrameCanvasSize()
    end

    function u8:Swap(a2) -- Line: 567
        local Tool = self.Tool
        local Tool_2 = a2.Tool

        self:Clear()

        if Tool_2 then
            a2:Clear()
            self:Fill(Tool_2)
        end

        if Tool then
            a2:Fill(Tool)
            return
        end

        a2:Clear()
    end

    function u8:SlideBack() -- Line: 581; upvalues: u11 (ref)
        self.Index = self.Index - 1
        u11.Name = self.Index
        u11.LayoutOrder = self.Index
    end

    function u8.TurnNumber(a1, a2) -- Line: 587; upvalues: u153 (ref)
        if u153 then
            u153.Visible = a2
        end
    end

    function u8:SetClickability(a2) -- Line: 593; upvalues: u11 (ref), u106 (upval), u98 (upval), u93 (upval)
        if self.Tool then
            u11.Draggable = not a2
            u11.SelectionImageObject = nil
            u11.BackgroundTransparency = if not u11.Draggable then u106 else 0
            u11.BackgroundColor3 = u11.Draggable and u98 or u93
        end
    end

    function u8:CheckTerms(a2) -- Line: 600; upvalues: u14 (ref), u18 (ref)
        local u52 = 0

        local function checkEm(a1, a2) -- Line: 602; upvalues: u52 (ref)
            local v1
            _, v1 = a1:lower():gsub(a2, "")
            u52 = u52 + v1
        end

        local Tool = self.Tool

        if Tool then
            local v1

            for k in pairs(a2) do
                _, v1 = u14.Text:lower():gsub(k, "")
                u52 = u52 + v1

                if Tool:IsA("Tool") then
                    _, v1 = (u18 and u18.Text or ""):lower():gsub(k, "")
                    u52 = u52 + v1
                end
            end
        end

        return u52
    end

    function u8.Select(a1, a2)
        -- Line: 620
        -- upvalues: u8 (val), u281 (upval), u282 (upval), u290 (upval), u286 (upval), u283 (upval)
        if a2 then
            return
        end

        local Tool = u8.Tool

        if Tool then
            if not Tool
                or (not Tool:IsA("HopperBin") or not Tool.Active) and not (Tool.Parent == u281) then
                if Tool.Parent == u283 then
                    if u282 then
                        u282:UnequipTools()

                        if u290 then
                            u290:ToggleSelect()
                            u286[u290]:UpdateEquipView()

                            u290 = nil
                        end
                    end

                    if Tool:IsA("HopperBin") then
                        Tool:ToggleSelect()
                        u286[Tool]:UpdateEquipView()

                        u290 = Tool

                        return
                    end

                    Tool.Parent = u281
                end
            elseif u282 then
                u282:UnequipTools()

                if u290 then
                    u290:ToggleSelect()
                    u286[u290]:UpdateEquipView()

                    u290 = nil
                end
            end
        end
    end

    u11 = NewGui("TextButton", v1)
    u11.BackgroundColor3 = u93
    u11.BorderColor3 = u111
    u11.Text = ""
    u11.AutoButtonColor = false
    u11.BorderSizePixel = 0
    u11.Size = UDim2.new(0, u226, 0, u226)
    u11.Active = true
    u11.Draggable = false
    u11.BackgroundTransparency = u106

    u11.MouseButton1Click:connect(function() -- Line: 647; upvalues: u8 (val)
        changeSlot(u8)
    end)

    u8.Frame = u11
    local v2 = NewGui("Frame", "SelectionObjectClipper")
    v2.Visible = false
    v2.Parent = u11
    local v3 = NewGui("ImageLabel", "Selector")
    v3.Size = UDim2.new(1, 0, 1, 0)
    v3.Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png"
    v3.ScaleType = Enum.ScaleType.Slice
    v3.SliceCenter = Rect.new(12, 12, 52, 52)
    v3.Parent = v2
    u13 = NewGui("ImageLabel", "Icon")
    u13.Size = UDim2.new(0.8, 0, 0.8, 0)
    u13.Position = UDim2.new(0.1, 0, 0.1, 0)
    u13.Parent = u11
    u14 = NewGui("TextLabel", "ToolName")
    u14.Size = UDim2.new(1, -2, 1, -2)
    u14.Position = UDim2.new(0, 1, 0, 1)
    u14.Parent = u11
    u8.Frame.LayoutOrder = u8.Index

    if v1 <= u302 then
        u18 = NewGui("TextLabel", "ToolTip")
        u18.TextWrapped = false
        u18.TextYAlignment = Enum.TextYAlignment.Top
        u18.BackgroundColor3 = Color3.new(0.4, 0.4, 0.4)
        u18.BackgroundTransparency = 0
        u18.Visible = false
        u18.Parent = u11

        u11.MouseEnter:connect(function() -- Line: 686; upvalues: u18 (ref)
            if u18.Text ~= "" then
                u18.Visible = true
            end
        end)

        u11.MouseLeave:connect(function() -- Line: 691; upvalues: u18 (ref)
            u18.Visible = false
        end)

        function u8:MoveToInventory()
            -- Line: 695
            -- upvalues: u8 (val), u302 (upval), MakeSlot (upval), u277 (upval), u281 (upval), u282 (upval)
            -- upvalues: u290 (upval), u286 (upval), u294 (upval), u274 (upval)
            if u8.Index <= u302 then
                local Tool = u8.Tool
                self:Clear()

                local v1 = MakeSlot(u277)
                v1:Fill(Tool)

                if Tool
                    and (Tool:IsA("HopperBin") and Tool.Active or Tool.Parent == u281)
                    and u282 then
                    u282:UnequipTools()

                    if u290 then
                        u290:ToggleSelect()
                        u286[u290]:UpdateEquipView()

                        u290 = nil
                    end
                end

                if u294 then
                    v1.Frame.Visible = false
                    v1.Parent = u274
                end
            end
        end

        if v1 < 10 or v1 == u302 then
            v2 = v1 < 10 and v1 or 0
            u153 = NewGui("TextLabel", "Number")
            u153.Text = v2
            u153.Size = UDim2.new(0.15, 0, 0.15, 0)
            u153.Visible = false
            u153.Parent = u11
            local v4 = Value_2 + v2

            u287[v4] = function(a1) -- Line: 721; upvalues: u8 (val)
                u8:Select(a1)
            end
        end
    end

    local Position = u11.Position
    local u174 = 0
    local u175 = nil

    u11.DragBegin:connect(function(a1)
        -- Line: 732
        -- upvalues: u288 (upval), u11 (ref), Position (ref), u13 (ref), u14 (ref), u153 (ref), u16 (ref), u175 (ref)
        -- upvalues: u277 (upval), u274 (upval), u12 (ref), NewGui (upval)
        u288[u11] = true
        Position = a1
        u11.BorderSizePixel = 2
        u11.ZIndex = 2
        u13.ZIndex = 2
        u14.ZIndex = 2
        u11.Parent.ZIndex = 2

        if u153 then
            u153.ZIndex = 2
        end

        if u16 then
            u16.ZIndex = 2

            for k, v in pairs(u16:GetChildren()) do
                v.ZIndex = 2
            end
        end

        u175 = u11.Parent

        if u175 == u277 then
            local AbsolutePosition = u11.AbsolutePosition
            local v1 = UDim2.new(0, u11.AbsolutePosition.X - u274.AbsolutePosition.X, 0, u11.AbsolutePosition.Y - u274.AbsolutePosition.Y)
            u11.Parent = u274
            u11.Position = v1
            u12 = NewGui("Frame", "FakeSlot")
            u12.LayoutOrder = u11.LayoutOrder
            u12.Size = u11.Size
            u12.BackgroundTransparency = 1
            u12.Parent = u277
        end
    end)

    u11.DragStopped:connect(function(a1, a2)
        -- Line: 774
        -- upvalues: u12 (ref), u11 (ref), Position (ref), u175 (ref), u13 (ref), u14 (ref), u153 (ref), u16 (ref)
        -- upvalues: u288 (upval), u8 (val), u274 (upval), u302 (upval), u174 (ref), u285 (upval), u271 (upval)
        -- upvalues: u284 (upval), u281 (upval), u282 (upval), u290 (upval), u286 (upval), u294 (upval)
        if u12 then
            u12:Destroy()
        end

        local v1 = tick()
        u11.Position = Position
        u11.Parent = u175
        u11.BorderSizePixel = 0
        u11.ZIndex = 1
        u13.ZIndex = 1
        u14.ZIndex = 1
        u175.ZIndex = 1

        if u153 then
            u153.ZIndex = 1
        end

        if u16 then
            u16.ZIndex = 1

            for k, v in pairs(u16:GetChildren()) do
                v.ZIndex = 1
            end
        end

        u288[u11] = nil

        if not u8.Tool then
            return
        end

        local v2 = u274
        local AbsolutePosition = v2.AbsolutePosition
        local AbsoluteSize = v2.AbsoluteSize
        local v3 = false

        if AbsolutePosition.X < a1 then
            v3 = false

            if a1 <= AbsolutePosition.X + AbsoluteSize.X then
                v3 = false

                if AbsolutePosition.Y < a2 then
                    v3 = a2 <= AbsolutePosition.Y + AbsoluteSize.Y
                end
            end
        end

        if not v3 then
            v2 = u271
            local AbsolutePosition_2 = v2.AbsolutePosition
            local AbsoluteSize_2 = v2.AbsoluteSize
            v3 = false

            if AbsolutePosition_2.X < a1 then
                v3 = false

                if a1 <= AbsolutePosition_2.X + AbsoluteSize_2.X then
                    v3 = false

                    if AbsolutePosition_2.Y < a2 then
                        v3 = a2 <= AbsolutePosition_2.Y + AbsoluteSize_2.Y
                    end
                end
            end

            if v3 then
                local Frame, magnitude, v4, v5
                v3 = {(1 / 0), nil}
                v2 = u302
                local v6, v7 = a1, a2

                for i = 1, v2 do
                    v5 = u284[i]
                    Frame = v5.Frame
                    v4 = Vector2.new(v6, v7)
                    magnitude = (Frame.AbsolutePosition + Frame.AbsoluteSize / 2 - v4).magnitude

                    if magnitude < v3[1] then
                        v3 = {magnitude, v5}
                    end
                end

                v2 = v3[2]

                if v2 ~= u8 then
                    u8:Swap(v2)

                    local Index_2 = u8.Index

                    if u302 < Index_2 then
                        local Tool_2 = u8.Tool

                        if Tool_2 then
                            if Tool_2
                                and (Tool_2:IsA("HopperBin") and Tool_2.Active
                                    or Tool_2.Parent == u281)
                                and u282 then
                                u282:UnequipTools()

                                if u290 then
                                    u290:ToggleSelect()
                                    u286[u290]:UpdateEquipView()

                                    u290 = nil
                                end
                            end

                            if u294 then
                                u8.Frame.Visible = false
                                u8.Frame.Parent = u274
                            end
                        else
                            u8:Delete()
                        end
                    end
                end
            elseif u8.Index <= u302 then
                u8:MoveToInventory()
            end
        else
            if u8.Index <= u302 then
                u8:MoveToInventory()
            end

            local Index = u8.Index

            if u302 < Index and v1 - u174 < 0.5 then
                if u285 then
                    local Tool = u8.Tool
                    u8:Clear()
                    u285:Fill(Tool)
                    u8:Delete()
                end

                v1 = 0
            end
        end

        u174 = v1
    end)

    u11.Parent = a1
    u284[v1] = u8

    if u302 < v1 then
        UpdateScrollingFrameCanvasSize()

        if u276 and u274.Visible and not u294 then
            v2 = u276.CanvasSize.Y.Offset - u276.AbsoluteSize.Y
            u276.CanvasPosition = Vector2.new(0, (math.max(0, v2)))
        end
    end

    return u8
end

local function SetNumberOfHotbarSlots(a1)
    -- Line: 883
    -- upvalues: u302 (ref), u284 (val), MakeSlot (val), u271 (ref), u285 (ref), u289 (ref), UpdateBackpackLayout (val)
    if u302 ~= a1 then
        local v1
        local v2 = u302

        if not (a1 < v2) then
            local Tool, v3

            for i = v2, a1 do
                u302 = i

                if not u284[i] then
                    v1 = MakeSlot(u271, i)
                    v1.Frame.Visible = false

                    if not u285 then
                        u285 = v1
                    end
                else
                    v1 = u284[i]
                    Tool = u284[i].Tool
                    v3 = MakeSlot(u271, i)

                    if Tool then
                        v3:Fill(Tool)
                    elseif not u285 then
                        u285 = v3
                    end
                end
            end
        else
            local v4 = a1 + 1

            for j = v2, v4, -1 do
                v1 = u284[j]

                if v1 then
                    v1:MoveToInventory()
                    v1:Delete()
                end
            end

            v4 = a1 + 1

            for k = v2, v4, -1 do
                v1 = u284[k]

                if not v1.Tool then
                    v1:Delete()
                end
            end
        end

        u289 = 0

        for n = 1, a1 do
            if u284[n] and u284[n].Tool then
                u289 = u289 + 1
            end
        end

        UpdateBackpackLayout()
    end
end

local function OnChildAdded(a1)
    -- Line: 945
    -- upvalues: u270 (ref), u281 (ref), u282 (ref), u299 (ref), u290 (ref), u286 (val), u291 (ref), LocalPlayer (ref)
    -- upvalues: u285 (ref), MakeSlot (val), u277 (ref), u284 (val), u283 (ref), AdjustHotbarFrames (val), u302 (ref)
    -- upvalues: u274 (ref), u73 (val)
    if not u270 then
        return
    end

    if not a1:IsA("Tool") and not a1:IsA("HopperBin") then
        if a1:IsA("Humanoid") and a1.Parent == u281 then
            u282 = a1
        end

        return
    end

    if a1.Parent == u281 then
        u299 = tick()
    end

    if u290 and a1.Parent == u281 then
        u290:ToggleSelect()
        u286[u290]:UpdateEquipView()

        u290 = nil
    end

    if not u291 and a1.Parent == u281 and not u286[a1] then
        local StarterGear = LocalPlayer:FindFirstChild("StarterGear")

        if StarterGear and StarterGear:FindFirstChild(a1.Name) then
            local v1, v2
            u291 = true
            local v3 = u285 or MakeSlot(u277)
            local v4 = a1

            for i = v3.Index, 1, -1 do
                v1 = u284[i]
                v2 = i - 1

                if not (v2 > 0) then
                    v1:Fill(v4)
                else
                    u284[v2]:Swap(v1)
                end
            end

            for k, v in pairs(u281:GetChildren()) do
                if v:IsA("Tool") and v ~= v4 then
                    v.Parent = u283
                end
            end

            AdjustHotbarFrames()

            return
        end
    end

    local v5 = u286[a1]

    if not v5 then
        v5 = u285 or MakeSlot(u277)
        v5:Fill(a1)

        if v5.Index <= u302 and not u274.Visible then
            AdjustHotbarFrames()
        end

        if a1:IsA("HopperBin") and a1.Active then
            if u282 then
                u282:UnequipTools()

                if u290 then
                    u290:ToggleSelect()
                    u286[u290]:UpdateEquipView()

                    u290 = nil
                end
            end

            u290 = a1
        end
    else
        v5:UpdateEquipView()
    end

    u73.BackpackItemAdded:Fire()
end

local function OnChildRemoved(a1)
    -- Line: 1015
    -- upvalues: u270 (ref), u299 (ref), u281 (ref), u283 (ref), u286 (val), u302 (ref), u274 (ref)
    -- upvalues: AdjustHotbarFrames (val), u290 (ref), u73 (val), u284 (val)
    if not u270 then
        return
    end

    if not a1:IsA("Tool") and not a1:IsA("HopperBin") then
        return
    end

    u299 = tick()
    local Parent = a1.Parent

    if Parent ~= u281 and Parent ~= u283 then
        local v1
        local v2 = u286[a1]

        if v2 then
            v2:Clear()

            local Index = v2.Index

            if u302 < Index then
                v2:Delete()
            elseif not u274.Visible then
                AdjustHotbarFrames()
            end
        end

        if a1 == u290 then
            u290 = nil
        end

        u73.BackpackItemRemoved:Fire()

        local v3 = u302 + 1
        local v4 = #u284

        for i = v3, v4 do
            v1 = u284[i]

            if v1 and v1.Tool then
                if false then
                    u73.BackpackEmpty:Fire()
                end

                return
            end
        end

        if true then
            u73.BackpackEmpty:Fire()
        end
    end
end

local function OnCharacterAdded(a1)
    -- Line: 1052
    -- upvalues: u284 (val), u302 (ref), u290 (ref), u296 (ref), u281 (ref), OnChildRemoved (val), OnChildAdded (val)
    -- upvalues: u283 (ref), LocalPlayer (ref), AdjustHotbarFrames (val)
    local v1

    for i = #u284, 1, -1 do
        v1 = u284[i]

        if v1.Tool then
            v1:Clear()
        end

        if u302 < i then
            v1:Delete()
        end
    end

    u290 = nil

    for k, v in pairs(u296) do
        v:disconnect()
    end

    u296 = {}
    u281 = a1

    table.insert(u296, (a1.ChildRemoved:connect(OnChildRemoved)))
    table.insert(u296, (a1.ChildAdded:connect(OnChildAdded)))

    for k2, j in pairs(a1:GetChildren()) do
        OnChildAdded(j)
    end

    u283 = LocalPlayer:WaitForChild("Backpack")
    table.insert(u296, (u283.ChildRemoved:connect(OnChildRemoved)))
    table.insert(u296, (u283.ChildAdded:connect(OnChildAdded)))

    for k3, k4 in pairs(u283:GetChildren()) do
        OnChildAdded(k4)
    end

    AdjustHotbarFrames()
end

local function OnInputBegan(a1, a2)
    -- Line: 1091
    -- upvalues: u293 (ref), u292 (ref), Value_3 (val), u287 (val), u274 (ref), u73 (val)
    if a1.UserInputType == Enum.UserInputType.Keyboard and not u293 then
        if u292 or a1.KeyCode.Value == Value_3 then
            local v1 = u287[a1.KeyCode.Value]

            if v1 then
                v1(a2)
            end
        end
    end

    local UserInputType = a1.UserInputType

    if not a2 then
        if UserInputType == Enum.UserInputType.MouseButton1 then
            if u274 and u274.Visible then
                u73.OpenClose()
            end
        elseif UserInputType == Enum.UserInputType.Touch and u274 and u274.Visible then
            u73.OpenClose()
        end
    end
end

local function OnUISChanged(a1)
    -- Line: 1114
    -- upvalues: UserInputService (val), VRService (val), u302 (ref), u284 (val)
    local KeyboardEnabled, v1

    if a1 == "KeyboardEnabled" then
        KeyboardEnabled = UserInputService.KeyboardEnabled and not VRService.VREnabled
        v1 = u302

        for i = 1, v1 do
            u284[i]:TurnNumber(KeyboardEnabled)
        end
    elseif a1 == "VREnabled" then
        KeyboardEnabled = UserInputService.KeyboardEnabled and not VRService.VREnabled
        v1 = u302

        for j = 1, v1 do
            u284[j]:TurnNumber(KeyboardEnabled)
        end
    end
end

local u507 = nil
local u508 = nil

local function u509() -- Line: 1126
end

local u513 = Vector2.new(0, 0)

function unbindAllGamepadEquipActions() -- Line: 1130; upvalues: ContextActionService (val)
    ContextActionService:UnbindAction("RBXBackpackHasGamepadFocus")
    ContextActionService:UnbindAction("RBXCloseInventory")
end

local function setHotbarVisibility(a1, a2) -- Line: 1135; upvalues: u302 (ref), u284 (val)
    local v1
    local v2 = u302
    local v3, v4 = a2, a1

    for i = 1, v2 do
        v1 = u284[i]

        if v1 and v1.Frame then
            if v3 or v1.Tool then
                v1.Frame.Visible = v4
            end
        end
    end
end

local function getInputDirection(a1) -- Line: 1144; upvalues: u513 (ref)
    local v1 = 1

    if a1.UserInputState == Enum.UserInputState.End then
        v1 = -1
    end

    if a1.KeyCode == Enum.KeyCode.Thumbstick1 then
        local magnitude = a1.Position.magnitude
        u513 = if not (magnitude > 0.98) then
            Vector2.new(0, 0)
        else
            Vector2.new(a1.Position.x / magnitude, -a1.Position.y / magnitude)
    else
        u513 = if a1.KeyCode == Enum.KeyCode.DPadLeft then
            Vector2.new(u513.x - v1 * 1, u513.y)
        else
            if a1.KeyCode ~= Enum.KeyCode.DPadRight then
                if a1.KeyCode ~= Enum.KeyCode.DPadUp then
                    if a1.KeyCode ~= Enum.KeyCode.DPadDown then
                        Vector2.new(0, 0)
                    else
                        Vector2.new(u513.x, u513.y + v1 * 1)
                else
                    Vector2.new(u513.x, u513.y - v1 * 1)
            else
                Vector2.new(u513.x + v1 * 1, u513.y)
    end

    return u513
end

local function v3(a1, a2, a3)
    -- Line: 1175
    -- upvalues: getInputDirection (val), u302 (ref), u284 (val), u282 (ref), u290 (ref), u286 (val)
    local v1 = getInputDirection(a3)

    if v1 == Vector2.new(0, 0) then
        return
    end

    local v2 = math.atan2(v1.y, v1.x) - -1.5707963267948966

    if v2 < 0 then
        v2 = v2 + 6.283185307179586
    end

    local v3 = math.floor(v2 / 0.7853981633974483 + 1 + 0.5)

    if u302 < v3 then
        v3 = 1
    end

    if v3 > 0 then
        local v4 = u284[v3]

        if v4 and v4.Tool and not v4:IsEquipped() then
            v4:Select()
            return
        end

        return
    end

    if u282 then
        u282:UnequipTools()

        if u290 then
            u290:ToggleSelect()
            u286[u290]:UpdateEquipView()

            u290 = nil
        end
    end
end

function u307(a1, a2, a3)
    -- Line: 1205
    -- upvalues: u507 (ref), u508 (ref), u282 (ref), u290 (ref), u286 (val), u302 (ref), u284 (val), u306 (ref)
    if a2 ~= Enum.UserInputState.Begin then
        return
    end

    if u507 then
        if u507.KeyCode == Enum.KeyCode.ButtonR1
            and a3.KeyCode == Enum.KeyCode.ButtonL1 then
            if not (tick() - u508 <= 0.06) then
                u507 = a3
                u508 = tick()

                delay(
                    0.06,
                    function()
                        -- Line: 1233
                        -- upvalues: u507 (upval), a3 (val), u302 (upval), u284 (upval), u282 (upval), u290 (upval)
                        -- upvalues: u286 (upval), u306 (upval)
                        local v1, v2, v3

                        if u507 ~= a3 then
                            return
                        end

                        local v4 = if a3.KeyCode ~= Enum.KeyCode.ButtonL1 then 1 else -1
                        local v5 = u302

                        for i = 1, v5 do
                            v1 = u284[i]

                            if not v1 then
                                return
                            end

                            if v1:IsEquipped() then
                                v2 = v4 + i
                                v3 = false

                                if u302 < v2 then
                                    v2 = 1
                                    v3 = true
                                elseif v2 < 1 then
                                    v2 = u302
                                    v3 = true
                                end

                                while not u284[v2].Tool do
                                    v2 = v2 + v4

                                    if v2 == v2 then
                                        return
                                    end

                                    if u302 < v2 then
                                        v2 = 1
                                        v3 = true
                                    elseif v2 < 1 then
                                        v2 = u302
                                        v3 = true
                                    end
                                end

                                if not v3 then
                                    u284[v2]:Select()
                                    return
                                end

                                if u282 then
                                    u282:UnequipTools()

                                    if u290 then
                                        u290:ToggleSelect()
                                        u286[u290]:UpdateEquipView()

                                        u290 = nil
                                    end
                                end

                                u306 = nil

                                return
                            end
                        end

                        if u306 and u306.Tool then
                            u306:Select()
                            return
                        end

                        for j = not (v4 ~= -1) and u302 or 1, if v4 ~= -1 then u302 else 1, v4 do
                            if u284[j].Tool then
                                u284[j]:Select()
                                return
                            end
                        end
                    end
                )

                return
            end

            if u282 then
                u282:UnequipTools()

                if u290 then
                    u290:ToggleSelect()
                    u286[u290]:UpdateEquipView()

                    u290 = nil
                end
            end

            u507 = a3
            u508 = tick()

            return
        end

        if u507.KeyCode == Enum.KeyCode.ButtonL1
            and a3.KeyCode == Enum.KeyCode.ButtonR1
            and tick() - u508 <= 0.06 then
            if u282 then
                u282:UnequipTools()

                if u290 then
                    u290:ToggleSelect()
                    u286[u290]:UpdateEquipView()

                    u290 = nil
                end
            end

            u507 = a3
            u508 = tick()

            return
        end
    end

    u507 = a3
    u508 = tick()

    delay(
        0.06,
        function()
            -- Line: 1233
            -- upvalues: u507 (upval), a3 (val), u302 (upval), u284 (upval), u282 (upval), u290 (upval), u286 (upval)
            -- upvalues: u306 (upval)
            local v1, v2, v3

            if u507 ~= a3 then
                return
            end

            local v4 = if a3.KeyCode ~= Enum.KeyCode.ButtonL1 then 1 else -1
            local v5 = u302

            for i = 1, v5 do
                v1 = u284[i]

                if not v1 then
                    return
                end

                if v1:IsEquipped() then
                    v2 = v4 + i
                    v3 = false

                    if u302 < v2 then
                        v2 = 1
                        v3 = true
                    elseif v2 < 1 then
                        v2 = u302
                        v3 = true
                    end

                    while not u284[v2].Tool do
                        v2 = v2 + v4

                        if v2 == v2 then
                            return
                        end

                        if u302 < v2 then
                            v2 = 1
                            v3 = true
                        elseif v2 < 1 then
                            v2 = u302
                            v3 = true
                        end
                    end

                    if not v3 then
                        u284[v2]:Select()
                        return
                    end

                    if u282 then
                        u282:UnequipTools()

                        if u290 then
                            u290:ToggleSelect()
                            u286[u290]:UpdateEquipView()

                            u290 = nil
                        end
                    end

                    u306 = nil

                    return
                end
            end

            if u306 and u306.Tool then
                u306:Select()
                return
            end

            for j = not (v4 ~= -1) and u302 or 1, if v4 ~= -1 then u302 else 1, v4 do
                if u284[j].Tool then
                    u284[j]:Select()
                    return
                end
            end
        end
    )
end

function getGamepadSwapSlot() -- Line: 1303; upvalues: u284 (val)
    local v1 = #u284

    for i = 1, v1 do
        if 0 < u284[i].Frame.BorderSizePixel then
            return u284[i]
        end
    end
end

function changeSlot(a1) -- Line: 1311; upvalues: GamepadService (val), GuiService (val), u275 (ref), u302 (ref)
    local GamepadCursorEnabled = GamepadService.GamepadCursorEnabled

    if a1.Frame == GuiService.SelectedCoreObject and not GamepadCursorEnabled then
        local v1 = getGamepadSwapSlot()

        if not v1 then
            local Size = a1.Frame.Size
            local Position = a1.Frame.Position

            a1.Frame:TweenSizeAndPositionInternal(
                Size + UDim2.new(0, 10, 0, 10),
                Position - UDim2.new(0, 5, 0, 5),
                Enum.EasingDirection.Out,
                Enum.EasingStyle.Quad,
                0.1,
                true,
                function() -- Line: 1349; upvalues: a1 (val), Size (val), Position (val)
                    a1.Frame:TweenSizeAndPositionInternal(Size, Position, Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.1, true)
                end
            )

            a1.Frame.BorderSizePixel = 3

            if u275 and u275.SelectionImageObject then
                u275.SelectionImageObject.Visible = true
                return
            end

            return
        end

        v1.Frame.BorderSizePixel = 0

        if v1 ~= a1 then
            a1:Swap(v1)

            if u275 and u275.SelectionImageObject then
                u275.SelectionImageObject.Visible = false
            end

            local Index = a1.Index

            if u302 < Index and not a1.Tool then
                if GuiService.SelectedCoreObject == a1.Frame then
                    GuiService.SelectedCoreObject = v1.Frame
                end

                a1:Delete()
            end

            local Index_2 = v1.Index

            if u302 < Index_2 and not v1.Tool then
                if GuiService.SelectedCoreObject == v1.Frame then
                    GuiService.SelectedCoreObject = a1.Frame
                end

                v1:Delete()

                return
            end
        end

        return
    end

    a1:Select()

    if u275 and u275.SelectionImageObject then
        u275.SelectionImageObject.Visible = false
    end
end

function enableGamepadInventoryControl()
    -- Line: 1373
    -- upvalues: u274 (ref), u73 (val), ContextActionService (val), u509 (val), u271 (ref), GuiService (val)
    ContextActionService:BindAction("RBXBackpackHasGamepadFocus", u509, false, Enum.UserInputType.Gamepad1)

    local ButtonB = Enum.KeyCode.ButtonB
    local ButtonStart = Enum.KeyCode.ButtonStart

    ContextActionService:BindAction(
        "RBXCloseInventory",
        function(a1, a2, a3) -- Line: 1374; upvalues: u274 (upval), u73 (upval)
            if a2 ~= Enum.UserInputState.Begin then
                return
            end

            if not getGamepadSwapSlot() then
                if u274 and u274.Visible then
                    u73.OpenClose()
                end

                return
            end

            local v1 = getGamepadSwapSlot()

            if not v1 then
                return
            end

            v1.Frame.BorderSizePixel = 0
        end,
        false,
        ButtonB,
        ButtonStart
    )

    if u271 then
        GuiService.SelectedCoreObject = u271:FindFirstChild("1")
    end
end

function disableGamepadInventoryControl()
    -- Line: 1406
    -- upvalues: u302 (ref), u284 (val), u270 (ref), GuiService (val)
    local v1
    unbindAllGamepadEquipActions()

    local v2 = u302

    for i = 1, v2 do
        v1 = u284[i]

        if v1 and v1.Frame then
            v1.Frame.BorderSizePixel = 0
        end
    end

    if u270
        and GuiService.SelectedCoreObject
        and GuiService.SelectedCoreObject:IsDescendantOf(u270) then
        GuiService.SelectedCoreObject = nil
    end
end

local function bindBackpackHotbarAction()
    -- Line: 1421
    -- upvalues: u292 (ref), u228 (ref), ContextActionService (val), u307 (ref)
    if u292 and not u228 then
        u228 = true
        ContextActionService:BindAction("RBXHotbarEquip", u307, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
    end
end

local function unbindBackpackHotbarAction() -- Line: 1434; upvalues: u228 (ref), ContextActionService (val)
    disableGamepadInventoryControl()

    u228 = false
    ContextActionService:UnbindAction("RBXHotbarEquip")
end

function gamepadDisconnected() -- Line: 1440; upvalues: VRService (val), u298 (ref)
    if not VRService.VREnabled then
        u298 = false
        disableGamepadInventoryControl()
    end
end

function gamepadConnected()
    -- Line: 1447
    -- upvalues: VRService (val), u298 (ref), u270 (ref), FFlagStudioDeviceSimVRSwitchFixes (val), GuiService (val)
    -- upvalues: u289 (ref), u292 (ref), u228 (ref), ContextActionService (val), u307 (ref), u274 (ref)
    if not VRService.VREnabled then
        u298 = true

        if u270 then
            if FFlagStudioDeviceSimVRSwitchFixes then
                GuiService:RemoveSelectionGroup("RBXBackpackSelection")
            end

            GuiService:AddSelectionParent("RBXBackpackSelection", u270)
        end

        if u289 >= 1 and u292 and not u228 then
            u228 = true
            ContextActionService:BindAction("RBXHotbarEquip", u307, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
        end

        if u274 and u274.Visible then
            enableGamepadInventoryControl()
        end
    end
end

local function setBackpackEnabled(a1)
    -- Line: 1467
    -- upvalues: u224 (ref), u292 (ref), u270 (ref), FFlagMountCoreGuiBackpack (val), RobloxGui (val), u295 (val)
    -- upvalues: GuiService (val), u289 (ref), u228 (ref), ContextActionService (val), u307 (ref)
    local v1 = a1 and u224

    if u270 then
        if not FFlagMountCoreGuiBackpack then
            u270.Visible = v1
        elseif not v1 then
            u270.Parent = nil
        else
            u270.Parent = RobloxGui
        end
    end

    for k, v in pairs(u295) do
        if not v1 then
            GuiService:RemoveKey(v)
        else
            GuiService:AddKey(v)
        end
    end

    if not v1 then
        disableGamepadInventoryControl()

        u228 = false
        ContextActionService:UnbindAction("RBXHotbarEquip")

        return
    end

    if u289 >= 1 and v1 and not u228 then
        u228 = true
        ContextActionService:BindAction("RBXHotbarEquip", u307, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
    end
end

local function MakeVRRoundButton(a1, a2) -- Line: 1500; upvalues: NewGui (val)
    local v1 = NewGui("ImageButton", a1)
    v1.Size = UDim2.new(0, 40, 0, 40)
    v1.Image = "rbxasset://textures/ui/Keyboard/close_button_background.png"
    local v2 = NewGui("ImageLabel", "Icon")
    v2.Size = UDim2.new(0.5, 0, 0.5, 0)
    v2.Position = UDim2.new(0.25, 0, 0.25, 0)
    v2.Image = a2
    v2.Parent = v1
    local v3 = NewGui("ImageLabel", "Selection")
    v3.Size = UDim2.new(0.9, 0, 0.9, 0)
    v3.Position = UDim2.new(0.05, 0, 0.05, 0)
    v3.Image = "rbxasset://textures/ui/Keyboard/close_button_selection.png"
    v1.SelectionImageObject = v3

    return v1, v2, v3
end

function u73.createGui()
    -- Line: 1520
    -- upvalues: u270 (ref), NewGui (val), FFlagMountCoreGuiBackpack (val), StarterGui (val), RobloxGui (val)
    -- upvalues: u271 (ref), u302 (ref), MakeSlot (val), u285 (ref), u272 (ref), u73 (val), u124 (val), u273 (ref)
    -- upvalues: MakeVRRoundButton (val), u274 (ref), u88 (ref), u93 (val), u275 (ref), u276 (ref), u277 (ref)
    -- upvalues: u278 (ref), u226 (ref), u279 (ref), u280 (ref), UpdateBackpackLayout (val), Create (val), u209 (val)
    -- upvalues: u130 (val), u133 (ref), u125 (ref), u103 (val), u284 (val), u294 (ref)
    -- upvalues: UpdateScrollingFrameCanvasSize (val), u297 (val), u287 (val), VRService (val), UserInputService (val)
    -- upvalues: GuiService (val), u288 (val), AdjustHotbarFrames (val), u298 (ref), u138 (val)
    -- upvalues: ContextActionService (val), Value (val), LocalPlayer (ref), Players (val), OnCharacterAdded (val)
    -- upvalues: u295 (val), OnInputBegan (val), u293 (ref), Value_3 (val), u290 (ref), u282 (ref), u286 (val)
    -- upvalues: OnUISChanged (val), u68 (val), SettingsShowSignal (val), isInExperienceUIVREnabled (val)
    -- upvalues: InExperienceUIVRIXP (val), InExperienceAppChatModal (val), UserGameSettings (val), u106 (ref)
    local v1
    u270 = NewGui("Frame", "Backpack")

    if not FFlagMountCoreGuiBackpack then
        u270.Visible = false
        u270.Parent = RobloxGui
    elseif StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack) then
        u270.Parent = RobloxGui
    end

    u271 = NewGui("Frame", "Hotbar")
    u271.Parent = u270
    local v2 = u302

    for i = 1, v2 do
        v1 = MakeSlot(u271, i)
        v1.Frame.Visible = false

        if not u285 then
            u285 = v1
        end
    end

    u272 = NewGui("ImageButton", "OpenInventory")
    u272.Size = UDim2.new(0, 30, 0, 30)
    u272.Image = "rbxasset://textures/ui/Backpack/ScrollUpArrow.png"

    u272.MouseButton1Click:connect(function() -- Line: 1551; upvalues: u73 (upval)
        u73.OpenClose()
    end)

    u272.SelectionGained:connect(function() -- Line: 1554; upvalues: u272 (upval), u124 (upval)
        u272.ImageColor3 = u124
    end)

    u272.SelectionLost:connect(function() -- Line: 1557; upvalues: u272 (upval)
        u272.ImageColor3 = Color3.new(1, 1, 1)
    end)

    v2 = NewGui("Frame", "Selection")
    v2.Visible = false
    u272.SelectionImageObject = v2
    u273 = MakeVRRoundButton("CloseInventory", "rbxasset://textures/ui/Keyboard/close_button_icon.png")
    u273.Position = UDim2.new(0, 0, 0, -50)

    u273.MouseButton1Click:connect(function() -- Line: 1567; upvalues: u274 (upval), u73 (upval)
        if u274.Visible then
            u73.OpenClose()
        end
    end)

    v2 = NewGui("ImageLabel", "LeftBumper")
    v2.Size = UDim2.new(0, 40, 0, 40)
    v2.Position = UDim2.new(0, -v2.Size.X.Offset, 0.5, -v2.Size.Y.Offset / 2)
    local v3 = NewGui("ImageLabel", "RightBumper")
    v3.Size = UDim2.new(0, 40, 0, 40)
    v3.Position = UDim2.new(1, 0, 0.5, -v3.Size.Y.Offset / 2)
    u274 = NewGui("Frame", "Inventory")
    u274.BackgroundTransparency = u88
    u274.BackgroundColor3 = u93
    u274.Active = true
    u274.Visible = false
    u274.Parent = u270
    u275 = NewGui("TextButton", "VRInventorySelector")
    u275.Position = UDim2.new(0, 0, 0, 0)
    u275.Size = UDim2.new(1, 0, 1, 0)
    u275.BackgroundTransparency = 1
    u275.Text = ""
    u275.Parent = u274
    local v4 = NewGui("ImageLabel", "Selector")
    v4.Size = UDim2.new(1, 0, 1, 0)
    v4.Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png"
    v4.ScaleType = Enum.ScaleType.Slice
    v4.SliceCenter = Rect.new(12, 12, 52, 52)
    v4.Visible = false
    u275.SelectionImageObject = v4
    u276 = NewGui("ScrollingFrame", "ScrollingFrame")
    u276.Selectable = false
    u276.CanvasSize = UDim2.new(0, 0, 0, 0)
    u276.Parent = u274
    u277 = NewGui("Frame", "UIGridFrame")
    u277.Selectable = false
    u277.Size = UDim2.new(1, -10, 1, 0)
    u277.Position = UDim2.new(0, 5, 0, 0)
    u277.Parent = u276
    u278 = Instance.new("UIGridLayout")
    u278.SortOrder = Enum.SortOrder.LayoutOrder
    u278.CellSize = UDim2.new(0, u226, 0, u226)
    u278.CellPadding = UDim2.new(0, 5, 0, 5)
    u278.Parent = u277
    u279 = MakeVRRoundButton("ScrollUpButton", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
    u279.Size = UDim2.new(0, 34, 0, 34)
    u279.Position = UDim2.new(0.5, -u279.Size.X.Offset / 2, 0, 43)
    u279.Icon.Position = u279.Icon.Position - UDim2.new(0, 0, 0, 2)

    u279.MouseButton1Click:connect(function() -- Line: 1627; upvalues: u276 (upval), u226 (upval)
        if not u276 then
            return
        end

        u276.CanvasPosition = Vector2.new(u276.CanvasPosition.X, (math.min(u276.CanvasSize.Y.Offset - u276.AbsoluteWindowSize.Y, (math.max(0, u276.CanvasPosition.Y - (u226 + 5))))))
    end)

    u280 = MakeVRRoundButton("ScrollDownButton", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
    u280.Rotation = 180
    u280.Icon.Position = u280.Icon.Position - UDim2.new(0, 0, 0, 2)
    u280.Size = UDim2.new(0, 34, 0, 34)
    u280.Position = UDim2.new(0.5, -u280.Size.X.Offset / 2, 1, -u280.Size.Y.Offset - 3)

    u280.MouseButton1Click:connect(function() -- Line: 1648; upvalues: u276 (upval), u226 (upval)
        if not u276 then
            return
        end

        u276.CanvasPosition = Vector2.new(u276.CanvasPosition.X, (math.min(u276.CanvasSize.Y.Offset - u276.AbsoluteWindowSize.Y, (math.max(0, u276.CanvasPosition.Y + (u226 + 5))))))
    end)

    u276.Changed:connect(function(a1) -- Line: 1662; upvalues: u276 (upval), u279 (upval), u280 (upval)
        if not u276 then
            return
        end

        if a1 == "AbsoluteWindowSize" or a1 == "CanvasPosition" or a1 == "CanvasSize" then
            local v1 = u276.CanvasPosition.Y ~= 0
            local v2 = u276.CanvasPosition.Y
                < u276.CanvasSize.Y.Offset - u276.AbsoluteWindowSize.Y
            u279.Visible = v1
            u280.Visible = v2
        end
    end)

    UpdateBackpackLayout()

    local Frame = Create("Frame")
    local v5 = {Name = "GamepadHintsFrame", BackgroundTransparency = 1, Visible = false}
    local new_4 = UDim2.new
    local v6 = if not u209 then 60 else 95
    v5.Size = new_4(0, u271.Size.X.Offset, 0, v6)
    v5.Parent = u270
    local u375 = Frame(v5)

    local function addGamepadHint(a1, a2, a3) -- Line: 1688; upvalues: Create (upval), u375 (val), u209 (upval)
        local v1 = Create("Frame")({
            Name = "HintFrame",
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, -5),
            Position = UDim2.new(0, 0, 0, 0),
            Parent = u375,
        })
        local ImageLabel = Create("ImageLabel")
        local v2 = {Name = "HintImage", BackgroundTransparency = 1}
        local v3 = u209 and UDim2.new(0, 90, 0, 90) or UDim2.new(0, 60, 0, 60)
        v2.Size = v3
        v2.Image = u209 and a2 or a1
        v2.Parent = v1

        ImageLabel(v2)

        local TextLabel = Create("TextLabel")
        v3 = {
            Name = "HintText",
            BackgroundTransparency = 1,
            TextWrapped = true,
            Position = UDim2.new(0, if not u209 then 70 else 100, 0, 0),
        }
        v3.Size = UDim2.new(1, -(if not u209 then 70 else 100), 1, 0)
        v3.Font = Enum.Font.SourceSansBold
        v3.FontSize = u209 and Enum.FontSize.Size36 or Enum.FontSize.Size24
        v3.Text = a3
        v3.TextColor3 = Color3.new(1, 1, 1)
        v3.TextXAlignment = Enum.TextXAlignment.Left
        v3.Parent = v1
        v2 = TextLabel(v3)
        local UITextSizeConstraint = Instance.new("UITextSizeConstraint")
        UITextSizeConstraint.Parent = v2
        UITextSizeConstraint.MaxTextSize = v2.TextSize
    end

    local function resizeGamepadHintsFrame()
        -- Line: 1723
        -- upvalues: u271 (upval), u274 (upval), u375 (val), u209 (upval)
        if u271 and u274 then
            local v1, v2
            local new = UDim2.new
            local v3 = if not u209 then 60 else 95
            u375.Size = new(u271.Size.X.Scale, u271.Size.X.Offset, 0, v3)
            u375.Position = UDim2.new(u271.Position.X.Scale, u271.Position.X.Offset, u274.Position.Y.Scale, u274.Position.Y.Offset - u375.Size.Y.Offset)
            local v4 = 0
            local Children = u375:GetChildren()
            local v5 = #Children

            for i = 1, v5 do
                Children[i].Size = UDim2.new(1, 0, 1, -5)
                Children[i].Position = UDim2.new(0, 0, 0, 0)
                v4 = v4
                    + (Children[i].HintText.Position.X.Offset
                        + Children[i].HintText.TextBounds.X)
            end

            v5 = (u375.AbsoluteSize.X - v4) / (#Children - 1)
            local v6 = #Children

            for j = 1, v6 do
                v1 = Children[j]
                v2 = not (j ~= 1) and UDim2.new(0, 0, 0, 0)
                    or UDim2.new(0, Children[j - 1].Position.X.Offset + Children[j - 1].Size.X.Offset + v5, 0, 0)
                v1.Position = v2
                v1 = Children[j]
                v1.Size = UDim2.new(0, Children[j].HintText.Position.X.Offset + Children[j].HintText.TextBounds.X, 1, -5)
            end
        end
    end

    addGamepadHint("rbxasset://textures/ui/Controls/DesignSystem/ButtonX.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonX@2x.png", "Remove From Hotbar")
    addGamepadHint("rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonA@2x.png", "Select/Swap")
    addGamepadHint("rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonB@2x.png", "Close Backpack")

    local u396 = NewGui("Frame", "Search")
    u396.BackgroundColor3 = u130
    u396.BackgroundTransparency = u133
    u396.Size = UDim2.new(0, 190, 0, 30)
    u396.Position = UDim2.new(1, -u396.Size.X.Offset - 5, 0, 5)
    u396.Parent = u274
    local u419 = NewGui("TextBox", "TextBox")
    u419.Text = u125
    u419.ClearTextOnFocus = false
    u419.FontSize = Enum.FontSize.Size24
    u419.TextXAlignment = Enum.TextXAlignment.Left
    u419.Size = u396.Size - UDim2.new(0, 0, 0, 0)
    u419.Position = UDim2.new(0, 0, 0, 0)
    u419.Parent = u396
    local u441 = NewGui("TextButton", "X")
    u441.Text = "x"
    u441.TextColor3 = u103
    u441.FontSize = Enum.FontSize.Size24
    u441.TextYAlignment = Enum.TextYAlignment.Bottom
    u441.BackgroundColor3 = u130
    u441.BackgroundTransparency = 0
    u441.Size = UDim2.new(0, u396.Size.Y.Offset - 10, 0, u396.Size.Y.Offset - 10)
    u441.Position = UDim2.new(1, -u441.Size.X.Offset - 10, 0.5, -u441.Size.Y.Offset / 2)
    u441.ZIndex = 0
    u441.Visible = false
    u441.BorderSizePixel = 0
    u441.Parent = u396

    local function search()
        -- Line: 1821
        -- upvalues: u419 (val), u302 (upval), u284 (upval), u274 (upval), u294 (upval), u277 (upval), u276 (upval)
        -- upvalues: UpdateScrollingFrameCanvasSize (upval), u441 (val)
        local v1, v2
        local v3 = {}

        for i in u419.Text:gmatch("%S+") do
            v3[(i:lower())] = true
        end

        local v4 = {}
        local v5 = u302 + 1
        local v6 = #u284

        for j = v5, v6 do
            v1 = u284[j]
            table.insert(
                v4,
                {v1, (v1:CheckTerms(v3))}
            )

            v1.Frame.Visible = false
            v1.Frame.Parent = u274
        end

        table.sort(
            v4,
            function(a1, a2) -- Line: 1836
                local v1 = a1[2]
                return a2[2] < v1
            end
        )

        u294 = true
        v6 = 0

        for i2, v in ipairs(v4) do
            v2 = v[1]

            if 0 < v[2] then
                v2.Frame.Visible = true
                v2.Frame.Parent = u277
                v2.Frame.LayoutOrder = u302 + v6
                v6 = v6 + 1
            end
        end

        if u276 then
            u276.CanvasPosition = Vector2.new(0, 0)
        end

        UpdateScrollingFrameCanvasSize()

        u441.ZIndex = 3
    end

    local function clearResults()
        -- Line: 1860
        -- upvalues: u441 (val), u294 (upval), u302 (upval), u284 (upval), u277 (upval)
        -- upvalues: UpdateScrollingFrameCanvasSize (upval)
        if 0 < u441.ZIndex then
            local v1
            u294 = false
            local v2 = u302 + 1
            local v3 = #u284

            for i = v2, v3 do
                v1 = u284[i]
                v1.Frame.LayoutOrder = v1.Index
                v1.Frame.Parent = u277
                v1.Frame.Visible = true
            end

            u441.ZIndex = 0
        end

        UpdateScrollingFrameCanvasSize()
    end

    u419.Focused:connect(function() -- Line: 1891; upvalues: u419 (val), u125 (upval)
        if u419.Text == u125 then
            u419.Text = ""
        end
    end)

    u441.MouseButton1Click:connect(function() -- Line: 1874; upvalues: clearResults (val), u419 (val), u125 (upval)
        clearResults()

        u419.Text = u125
    end)

    u419.Changed:connect(function(a1)
        -- Line: 1879
        -- upvalues: u419 (val), clearResults (val), u125 (upval), search (val), u441 (val)
        if a1 == "Text" then
            local Text = u419.Text

            if Text == "" then
                clearResults()
            elseif Text ~= u125 then
                search()
            end

            local v1 = false

            if Text ~= "" then
                v1 = Text ~= u125
            end

            u441.Visible = v1
        end
    end)

    u419.FocusLost:connect(function(a1) -- Line: 1897; upvalues: search (val), u419 (val), u125 (upval)
        if a1 then
            search()
            return
        end

        if u419.Text == "" then
            u419.Text = u125
        end
    end)

    table.insert(
        u297,
        (u73.StateChanged.Event:connect(function(a1)
            -- Line: 1913
            -- upvalues: u441 (val), clearResults (val), u419 (val), u125 (upval)
            u441.Modal = a1

            if not a1 then
                clearResults()

                u419.Text = u125
            end
        end))
    )

    local Value_2 = Enum.KeyCode.Escape.Value

    u287[Value_2] = function(a1)
        -- Line: 1921
        -- upvalues: clearResults (val), u419 (val), u125 (upval), u274 (upval), u73 (upval)
        if a1 then
            clearResults()

            u419.Text = u125

            return
        end

        if u274 and u274.Visible then
            u73.OpenClose()
        end
    end

    table.insert(
        u297,
        (UserInputService.LastInputTypeChanged:connect(function(a1)
            -- Line: 1929
            -- upvalues: VRService (upval), u396 (val)
            if a1 == Enum.UserInputType.Gamepad1 and not VRService.VREnabled then
                u396.Visible = false
                return
            end

            u396.Visible = true
        end))
    )

    local function u527(a1, a2, a3) -- Line: 1940; upvalues: GuiService (upval), u302 (upval), u284 (upval)
        if a2 ~= Enum.UserInputState.Begin or not GuiService.SelectedCoreObject then
            return
        end

        local v1 = u302

        for i = 1, v1 do
            if u284[i].Frame == GuiService.SelectedCoreObject and u284[i].Tool then
                u284[i]:MoveToInventory()
                return
            end
        end
    end

    local function openClose()
        -- Line: 1956
        -- upvalues: u274 (upval), u288 (upval), AdjustHotbarFrames (upval), u271 (upval), u302 (upval), u284 (upval)
        -- upvalues: u298 (upval), u138 (upval), UserInputService (upval), resizeGamepadHintsFrame (val), u375 (val)
        -- upvalues: ContextActionService (upval), u527 (val), u73 (upval)
        if not u274 then
            return
        end

        if not next(u288) then
            u274.Visible = not u274.Visible
            local Visible = u274.Visible

            AdjustHotbarFrames()

            u271.Active = not u271.Active
            local v1 = u302

            for i = 1, v1 do
                u284[i]:SetClickability(not Visible)
            end
        end

        if not u274.Visible then
            if u298 then
                u375.Visible = false
            end

            disableGamepadInventoryControl()
        elseif u298 then
            if u138[UserInputService:GetLastInputType()] then
                resizeGamepadHintsFrame()

                u375.Visible = true
            end

            enableGamepadInventoryControl()
        end

        if not u274.Visible then
            ContextActionService:UnbindAction("RBXRemoveSlot")
        else
            ContextActionService:BindAction("RBXRemoveSlot", u527, false, Enum.KeyCode.ButtonX)
        end

        u73.IsOpen = u274.Visible
        u73.StateChanged:Fire(u274.Visible)
    end

    u287[Value] = function() -- Line: 1995; upvalues: GuiService (upval), openClose (val)
        if GuiService.MenuIsOpen then
            return
        end

        openClose()
    end

    u73.OpenClose = openClose

    while not LocalPlayer do
        wait()

        LocalPlayer = Players.LocalPlayer
    end

    table.insert(u297, (LocalPlayer.CharacterAdded:connect(OnCharacterAdded)))

    if LocalPlayer.Character then
        OnCharacterAdded(LocalPlayer.Character)
    end

    for j = 0, 9 do
        table.insert(u295, (tostring(j)))
    end

    table.insert(u295, "`")
    table.insert(u297, (UserInputService.InputBegan:connect(OnInputBegan)))

    table.insert(
        u297,
        (UserInputService.TextBoxFocused:connect(function() -- Line: 2032; upvalues: u293 (upval)
            u293 = true
        end))
    )

    table.insert(
        u297,
        (UserInputService.TextBoxFocusReleased:connect(function() -- Line: 2038; upvalues: u293 (upval)
            u293 = false
        end))
    )

    u287[Value_3] = function() -- Line: 2044; upvalues: u290 (upval), u282 (upval), u286 (upval)
        if u290 and u282 then
            u282:UnequipTools()

            if u290 then
                u290:ToggleSelect()
                u286[u290]:UpdateEquipView()

                u290 = nil
            end
        end
    end

    table.insert(u297, (UserInputService.Changed:connect(OnUISChanged)))

    local KeyboardEnabled = UserInputService.KeyboardEnabled and not VRService.VREnabled
    local v7 = u302

    for k = 1, v7 do
        u284[k]:TurnNumber(KeyboardEnabled)
    end

    if UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1) then
        gamepadConnected()
    end

    table.insert(
        u297,
        (UserInputService.GamepadConnected:connect(function(a1) -- Line: 2060
            if a1 == Enum.UserInputType.Gamepad1 then
                gamepadConnected()
            end
        end))
    )

    table.insert(
        u297,
        (UserInputService.GamepadDisconnected:connect(function(a1) -- Line: 2068
            if a1 == Enum.UserInputType.Gamepad1 then
                gamepadDisconnected()
            end
        end))
    )

    if u68 then
        table.insert(
            u297,
            (SettingsShowSignal:connect(function(a1) -- Line: 2079; upvalues: u73 (upval), AdjustHotbarFrames (upval)
                if not a1 then
                    AdjustHotbarFrames(false)
                    return
                end

                if not u73.IsHotbarVisible then
                    return
                end

                AdjustHotbarFrames(true)
            end))
        )
    end

    table.insert(
        u297,
        (GuiService.MenuOpened:Connect(function()
            -- Line: 2093
            -- upvalues: u73 (upval), isInExperienceUIVREnabled (upval), InExperienceUIVRIXP (upval), VRService (upval)
            if u73.IsOpen
                and (if not isInExperienceUIVREnabled then
                    true
                else
                    if InExperienceUIVRIXP:isMovePanelToCenter() then true else not VRService.VREnabled) then
                u73.OpenClose()
            end
        end))
    )

    table.insert(
        u297,
        (InExperienceAppChatModal.default.visibilitySignal.Event:Connect(function(a1)
            -- Line: 2109
            -- upvalues: u73 (upval)
            if a1 and u73.IsOpen then
                u73.OpenClose()
            end
        end))
    )

    table.insert(
        u297,
        ((UserGameSettings:GetPropertyChangedSignal("PreferredTransparency")):connect(function()
            -- Line: 2116
            -- upvalues: UserGameSettings (upval), u88 (upval), u274 (upval), u106 (upval), u284 (upval), u133 (upval)
            -- upvalues: u396 (val)
            local PreferredTransparency = UserGameSettings.PreferredTransparency
            u88 = 0.5 * UserGameSettings.PreferredTransparency

            if u274 then
                u274.BackgroundTransparency = u88
            end

            u106 = 0.5 * PreferredTransparency

            for i, v in ipairs(u284) do
                v.Frame.BackgroundTransparency = u106
            end

            u133 = 0.15 * UserGameSettings.PreferredTransparency
            u396.BackgroundTransparency = u133
        end))
    )
end

function u73.destroyGui()
    -- Line: 2138
    -- upvalues: u297 (val), u296 (ref), ContextActionService (val), u284 (val), u286 (val), u287 (val), u288 (val)
    -- upvalues: u295 (val), u270 (ref), u271 (ref), u272 (ref), u273 (ref), u274 (ref), u275 (ref), u276 (ref)
    -- upvalues: u277 (ref), u278 (ref), u279 (ref), u280 (ref), u281 (ref), u282 (ref), u283 (ref), u285 (ref)
    -- upvalues: u289 (ref), u290 (ref), u291 (ref), u292 (ref), u293 (ref), u294 (ref), u298 (ref), u228 (ref)
    -- upvalues: u299 (ref), u306 (ref), u73 (val)
    local v1

    for k, v in pairs(u297) do
        v:disconnect()
    end

    table.clear(u297)

    for k2, i in pairs(u296) do
        i:disconnect()
    end

    table.clear(u296)
    ContextActionService:UnbindAction("RBXHotbarEquip")
    ContextActionService:UnbindAction("RBXRemoveSlot")
    unbindAllGamepadEquipActions()

    for j = #u284, 1, -1 do
        v1 = u284[j]

        if v1.Tool then
            v1:Clear()
        end
    end

    table.clear(u284)
    table.clear(u286)
    table.clear(u287)
    table.clear(u288)
    table.clear(u295)

    if u270 then
        u270:Destroy()

        u270 = nil
    end

    u271 = nil
    u272 = nil
    u273 = nil
    u274 = nil
    u275 = nil
    u276 = nil
    u277 = nil
    u278 = nil
    u279 = nil
    u280 = nil
    u281 = nil
    u282 = nil
    u283 = nil
    u285 = nil
    u289 = 0
    u290 = nil
    u291 = false
    u292 = false
    u293 = false
    u294 = false
    u298 = false
    u228 = false
    u299 = 0
    u306 = nil
    u73.OpenClose = nil
    u73.IsOpen = false
    u73.IsHotbarVisible = false
end

function u73.TopbarEnabledChanged(a1, a2)
    -- Line: 2200
    -- upvalues: u224 (ref), setBackpackEnabled (val), StarterGui (val)
    u224 = a2
    setBackpackEnabled(StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack))
end

if FFlagTopBarSignalizeSetCores then
    u73.disposeEffect = Signals.createEffect(function(a1) -- Line: 2206; upvalues: InExperienceTopBar (val), u73 (val)
        local GetTopBarStore = InExperienceTopBar.Stores.GetTopBarStore

        if GetTopBarStore then
            u73:TopbarEnabledChanged(((GetTopBarStore(a1)).getTopBarCoreGuiEnabled(a1)))
        end
    end)
end

local Features = System.Features
local lifecycle = Features.registerLifecycle(
    Features.FeatureName.Backpack,
    {defaultVisible = false, coreGuiType = Enum.CoreGuiType.Backpack}
).lifecycle

lifecycle:onEnabledChanged(function(a1) -- Line: 2221; upvalues: u73 (val), setBackpackEnabled (val)
    if not a1 then
        u73.destroyGui()
    else
        u73.createGui()
    end

    setBackpackEnabled(a1)
end)

lifecycle:onVisibilityChanged(function(a1) -- Line: 2231; upvalues: u73 (val)
    if u73.OpenClose and u73.IsOpen ~= a1 then
        u73.OpenClose()
    end

    return u73.IsOpen
end)

u73.StateChanged.Event:connect(function(a1) -- Line: 2239; upvalues: lifecycle (val)
    if lifecycle then
        lifecycle.setVisible(a1)
    end
end)

return u73