-- Script path: game:GetService("CoreGui").RobloxGui.Modules.BackpackScript
-- Decompile time: 120.71 ms

local MakeSlot, v1, v2
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")
local Modules = RobloxGui.Modules
local Signals = require(CorePackages.Packages.Signals)
local InExperienceTopBar = require(CorePackages.Workspace.Packages.InExperienceTopBar)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local InExperienceAppChatModal = require(CorePackages.Workspace.Packages.AppChat.InExperienceAppChatModal)
local FFlagMountCoreGuiBackpack = require(Modules.Flags.FFlagMountCoreGuiBackpack)
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
local FFlagTopBarSignalizeSetCores = InExperienceTopBar.Flags.FFlagTopBarSignalizeSetCores
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local Responsive = require(CorePackages.Workspace.Packages.Responsive)
local FFlagBackpackResponsiveUnits = require(CorePackages.Workspace.Packages.SharedFlags).FFlagBackpackResponsiveUnits
local u1631 = game:DefineFastFlag("EnableHotbarHide", false)
local FFlagStudioDeviceSimVRSwitchFixes = require(CorePackages.Workspace.Packages.SharedFlags).FFlagStudioDeviceSimVRSwitchFixes

local function featureSAToolEquipEnabled() -- Line: 35
    return workspace.AuthorityMode == Enum.AuthorityMode.Server
end

local u665 = {OpenClose = nil, IsHotbarVisible = false, IsOpen = false}
u665.StateChanged = Instance.new("BindableEvent")
u665.ModuleName = "Backpack"
u665.KeepVRTopbarOpen = true
u665.VRIsExclusive = true
u665.VRClosesNonExclusive = true
local u872 = 60
local Size14 = Enum.FontSize.Size14
local u784 = 0.5 * UserGameSettings.PreferredTransparency
local u788 = Color3.new(0.12156862745098039, 0.12156862745098039, 0.12156862745098039)
local u114 = Color3.new(0.19215686274509805, 0.19215686274509805, 0.19215686274509805)
local u1115 = Color3.new(0.35294117647058826, 0.5568627450980392, 0.9137254901960784)
local u1820 = 0.5 * UserGameSettings.PreferredTransparency
local u127 = Color3.new(1, 1, 1)

UDim2.new(0, 14, 0, 9)

local Value_3 = Enum.KeyCode.Backquote.Value
local u681 = Color3.new(0, 0.6352941176470588, 1)
local u1088 = "   Search"
local v3 = Color3.new(0.37, 0.37, 0.37)
local u1057 = 0.15 * UserGameSettings.PreferredTransparency
local Value = Enum.KeyCode.Zero.Value
local Value_2 = Enum.KeyCode.Backspace.Value
local u1259 = {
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

local FFlagResponsiveUnitsDeprecateTenFoot = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagResponsiveUnitsDeprecateTenFoot
local u995 = require(RobloxGui.Modules.TenFootInterface):IsEnabled()

if u995 then
    u995 = not FFlagResponsiveUnitsDeprecateTenFoot
end

local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local GameTranslator = require(Modules.GameTranslator)

pcall(function() -- Line: 130; upvalues: u1088 (ref), RobloxTranslator (val)
    u1088 = RobloxTranslator:FormatByKey("InGame.UnknownNamespace.BACKPACK_SEARCH")
end)

local u1497 = true

if u995 then
    u872 = 100
    Size14 = Enum.FontSize.Size24
end

local u248 = false

if not FFlagBackpackResponsiveUnits then
    v2 = UserInputService.TouchEnabled and GuiService:GetScreenResolution().X < 1024
else
    local v4 = false

    if Responsive.GetInputModeStore().getPreferredInputType() == Responsive.Input.Touch then
        v4 = GuiService:GetScreenResolution().X < 1024
    end

    v2 = v4
end

local LocalPlayer = Players.LocalPlayer
local u290 = nil
local u291 = nil
local u292 = nil
local u715 = nil
local u295 = nil
local u296 = nil
local u297 = nil
local u301 = nil
local u1393 = nil
local u303 = nil
local u1157 = {}
local u632 = nil
local u1402 = {}
local u1209 = {}
local u1237 = {}
local u309 = 0
local u1384 = nil
local u311 = false
local u312 = false
local u1366 = false
local u1162 = false
local u1333 = {}
local u316 = {}
local u1247 = false
local u318 = 0
local u1152 = if not v2 then 10 else 3
local u324 = if not v2 then 4 else 2
local u325 = nil
u665.BackpackEmpty = Create("BindableEvent")({Name = "BackpackEmpty"})
u665.BackpackItemAdded = Create("BindableEvent")({Name = "BackpackAdded"})
u665.BackpackItemRemoved = Create("BindableEvent")({Name = "BackpackRemoved"})

local function NewGui(a1, a2) -- Line: 203; upvalues: Size14 (ref)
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

local function FindLowestEmpty() -- Line: 225; upvalues: u1152 (ref), u1157 (val)
    local v1
    local v2 = u1152

    for i = 1, v2 do
        v1 = u1157[i]

        if not v1.Tool then
            return v1
        end
    end

    return nil
end

function u665.IsInventoryEmpty() -- Line: 235; upvalues: u1152 (ref), u1157 (val)
    local v1
    local v2 = u1152 + 1
    local v3 = #u1157

    for i = v2, v3 do
        v1 = u1157[i]

        if v1 and v1.Tool then
            return false
        end
    end

    return true
end

local function UseGazeSelection() -- Line: 247
    return false
end

local function AdjustHotbarFrames(a1)
    -- Line: 251
    -- upvalues: u715 (ref), u1152 (ref), u309 (ref), u1631 (val), u1157 (val), u292 (ref), u665 (val)
    local Tool, v1, v2
    local Visible = u715.Visible
    local v3 = Visible and u1152 or u309
    local v4 = 0

    if not u1631 then
        v1 = v3 >= 1
    else
        v1 = false

        if v3 >= 1 then
            v1 = not a1
        end
    end

    local v5 = u1152

    for i = 1, v5 do
        v2 = u1157[i]
        Tool = if not u1631 then v2.Tool else v2.Tool and not a1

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

    v5 = u292
    local v6 = not Visible

    if v6 then
        v6 = v1

        if not v6 then
            local v7
            local v8 = u1152 + 1
            v2 = #u1157

            for j = v8, v2 do
                v7 = u1157[j]

                if v7 and v7.Tool then
                    v5.Visible = true
                    u292.Position = UDim2.new(0.5, -15, 1, if not v1 then -50 else -110)
                    u665.IsHotbarVisible = v1

                    return
                end
            end

            v6 = false
        end
    end

    v5.Visible = v6
    u292.Position = UDim2.new(0.5, -15, 1, if not v1 then -50 else -110)
    u665.IsHotbarVisible = v1
end

local function UpdateScrollingFrameCanvasSize() -- Line: 274; upvalues: u296 (ref), u872 (ref), u297 (ref)
    local v1 = math.floor(u296.AbsoluteSize.X / (u872 + 5))
    local v2 = math.ceil((#(u297:GetChildren()) - 1) / v1) * (u872 + 5) + 5
    u296.CanvasSize = UDim2.new(0, 0, 0, v2)
end

local function AdjustInventoryFrames()
    -- Line: 281
    -- upvalues: u1152 (ref), u1157 (val), UpdateScrollingFrameCanvasSize (val)
    local v1
    local v2 = u1152 + 1
    local v3 = #u1157

    for i = v2, v3 do
        v1 = u1157[i]
        v1.Frame.LayoutOrder = v1.Index
        v1.Frame.Visible = v1.Tool ~= nil
    end

    UpdateScrollingFrameCanvasSize()
end

local function UpdateBackpackLayout()
    -- Line: 290
    -- upvalues: u291 (ref), u1152 (ref), u872 (ref), u715 (ref), u324 (val), u296 (ref), AdjustHotbarFrames (val)
    -- upvalues: AdjustInventoryFrames (val)
    u291.Size = UDim2.new(0, 5 + u1152 * (u872 + 5), 0, u872 + 5 + 5)
    u291.Position = UDim2.new(0.5, -u291.Size.X.Offset / 2, 1, -u291.Size.Y.Offset)
    u715.Size = UDim2.new(0, u291.Size.X.Offset, 0, u291.Size.Y.Offset * u324 + 40)
    u715.Position = UDim2.new(0.5, -u715.Size.X.Offset / 2, 1, u291.Position.Y.Offset - u715.Size.Y.Offset)
    u296.Size = UDim2.new(1, u296.ScrollBarThickness + 1, 1, -40)
    u296.Position = UDim2.new(0, 0, 0, 40)

    AdjustHotbarFrames()
    AdjustInventoryFrames()
end

local function Clamp(a1, a2, a3) -- Line: 302
    return (math.min(a2, (math.max(a1, a3))))
end

local function CheckBounds(a1, a2, a3) -- Line: 306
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

local function GetOffset(a1, a2) -- Line: 312
    return (a1.AbsolutePosition + a1.AbsoluteSize / 2 - a2).magnitude
end

local function DisableActiveHopper() -- Line: 317; upvalues: u1384 (ref), u1402 (val)
    u1384:ToggleSelect()
    u1402[u1384]:UpdateEquipView()

    u1384 = nil
end

local function UnequipAllTools() -- Line: 323; upvalues: u1393 (ref), u1384 (ref), u1402 (val)
    if u1393 then
        u1393:UnequipTools()

        if u1384 then
            u1384:ToggleSelect()
            u1402[u1384]:UpdateEquipView()

            u1384 = nil
        end
    end
end

local function EquipNewTool(a1)
    -- Line: 332
    -- upvalues: u1393 (ref), u1384 (ref), u1402 (val), LocalPlayer (ref), u301 (ref)
    if u1393 then
        u1393:UnequipTools()

        if u1384 then
            u1384:ToggleSelect()
            u1402[u1384]:UpdateEquipView()

            u1384 = nil
        end
    end

    if a1:IsA("HopperBin") then
        a1:ToggleSelect()
        u1402[a1]:UpdateEquipView()

        u1384 = a1

        return
    end

    if workspace.AuthorityMode == Enum.AuthorityMode.Server then
        LocalPlayer:RequestTool(a1)
    end

    a1.Parent = u301
end

local function IsEquipped(a1) -- Line: 348; upvalues: u301 (ref)
    return a1 and (a1:IsA("HopperBin") and a1.Active or a1.Parent == u301)
end

function MakeSlot(a1, a2)
    -- Line: 352
    -- upvalues: u1157 (val), u1820 (ref), u114 (val), u788 (val), u291 (ref), u872 (ref), GameTranslator (val)
    -- upvalues: u1152 (ref), u715 (ref), u309 (ref), u312 (ref), u248 (ref), ContextActionService (val), u1402 (val)
    -- upvalues: u632 (ref), u301 (ref), u325 (ref), NewGui (val), u1115 (val), u1237 (val)
    -- upvalues: UpdateScrollingFrameCanvasSize (val), LocalPlayer (ref), u1393 (ref), u1384 (ref), u303 (ref)
    -- upvalues: EquipNewTool (val), u127 (val), MakeSlot (val), u297 (ref), u1162 (ref), u1209 (val), Value (val)
    -- upvalues: u296 (ref)
    local v1 = a2 or #u1157 + 1
    local u8 = {Tool = nil, Index = v1, Frame = nil}
    local u11 = nil
    local u12 = nil
    local u13 = nil
    local u14 = nil
    local u15 = nil
    local u16 = nil
    local u18 = nil
    local u153 = nil

    local function UpdateSlotFading() -- Line: 377; upvalues: u11 (ref), u1820 (upval), u114 (upval), u788 (upval)
        u11.SelectionImageObject = nil
        u11.BackgroundTransparency = if not u11.Draggable then u1820 else 0
        u11.BackgroundColor3 = u11.Draggable and u114 or u788
    end

    function u8.Readjust(a1, a2, a3) -- Line: 383; upvalues: u291 (upval), u872 (upval), u11 (ref)
        local v1 = u291.Size.X.Offset / 2
        local v2 = u872 + 5
        local v3 = a2 - (a3 / 2 + 0.5)
        u11.Position = UDim2.new(0, v1 - u872 / 2 + v2 * v3, 0, 5)
    end

    function u8:Fill(a2)
        -- Line: 391
        -- upvalues: u13 (ref), u14 (ref), GameTranslator (upval), u18 (ref), u15 (ref), u1152 (upval), u715 (upval)
        -- upvalues: u11 (ref), u309 (upval), u312 (upval), u248 (upval), ContextActionService (upval), u1402 (upval)
        -- upvalues: u632 (upval), u1157 (upval)
        local v1

        if not a2 then
            return self:Clear()
        end

        self.Tool = a2

        local function assignToolData()
            -- Line: 398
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

        u15 = a2.Changed:connect(function(a1) -- Line: 424; upvalues: assignToolData (val)
            if a1 == "TextureId" or a1 == "Name" or a1 == "ToolTip" then
                assignToolData()
            end
        end)
        local v2 = self.Index <= u1152
        local Visible = u715.Visible

        if not v2 or Visible then
            u11.Draggable = true
        end

        self:UpdateEquipView()

        if v2 then
            u309 = u309 + 1

            if u312 and u309 >= 1 and not u248 then
                u248 = true
                ContextActionService:BindAction("RBXHotbarEquip", changeToolFunc, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
            end
        end

        u1402[a2] = self
        local v3 = u1152

        for i = 1, v3 do
            v1 = u1157[i]

            if not v1.Tool then
                u632 = v1
                return
            end
        end

        u632 = nil
    end

    function u8:Clear()
        -- Line: 455
        -- upvalues: u15 (ref), u13 (ref), u14 (ref), u18 (ref), u11 (ref), u1152 (upval), u309 (upval), u248 (upval)
        -- upvalues: ContextActionService (upval), u1402 (upval), u632 (upval), u1157 (upval)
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

        if self.Index <= u1152 then
            u309 = u309 - 1

            if u309 < 1 then
                u248 = false
                ContextActionService:UnbindAction("RBXHotbarEquip")
            end
        end

        u1402[self.Tool] = nil
        self.Tool = nil
        local v2 = u1152

        for i = 1, v2 do
            v1 = u1157[i]

            if not v1.Tool then
                u632 = v1
                return
            end
        end

        u632 = nil
    end

    function u8:UpdateEquipView(a2)
        -- Line: 486
        -- upvalues: u301 (upval), u325 (upval), u8 (val), u16 (ref), NewGui (upval), u11 (ref), u1115 (upval)
        -- upvalues: u1820 (upval), u114 (upval), u788 (upval)
        if not a2 then
            local Tool = self.Tool

            if Tool and (Tool:IsA("HopperBin") and Tool.Active or Tool.Parent == u301) then
                u325 = u8

                if not u16 then
                    local v1
                    u16 = NewGui("Frame", "Equipped")
                    u16.ZIndex = u11.ZIndex

                    for k, v in pairs({{0.1, 1, 0, 0}, {0.8, 0.1, 0.1, 0}, {0.1, 1, 0.9, 0}, {0.8, 0.1, 0.1, 0.9}}) do
                        v1 = NewGui("Frame", "Edge")
                        v1.BackgroundTransparency = 0
                        v1.BackgroundColor3 = u1115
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
        u11.BackgroundTransparency = if not u11.Draggable then u1820 else 0
        u11.BackgroundColor3 = u11.Draggable and u114 or u788
    end

    function u8:IsEquipped() -- Line: 518; upvalues: u301 (upval)
        local Tool = self.Tool
        return Tool and (Tool:IsA("HopperBin") and Tool.Active or Tool.Parent == u301)
    end

    function u8:Delete()
        -- Line: 522
        -- upvalues: u1237 (upval), u11 (ref), u1157 (upval), UpdateScrollingFrameCanvasSize (upval)
        u1237[u11] = nil
        u11:Destroy()
        table.remove(u1157, self.Index)

        local v1 = #u1157

        for i = self.Index, v1 do
            u1157[i]:SlideBack()
        end

        UpdateScrollingFrameCanvasSize()
    end

    function u8:Swap(a2) -- Line: 536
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

    function u8:SlideBack() -- Line: 550; upvalues: u11 (ref)
        self.Index = self.Index - 1
        u11.Name = self.Index
        u11.LayoutOrder = self.Index
    end

    function u8.TurnNumber(a1, a2) -- Line: 556; upvalues: u153 (ref)
        if u153 then
            u153.Visible = a2
        end
    end

    function u8:SetClickability(a2) -- Line: 562; upvalues: u11 (ref), u1820 (upval), u114 (upval), u788 (upval)
        if self.Tool then
            u11.Draggable = not a2
            u11.SelectionImageObject = nil
            u11.BackgroundTransparency = if not u11.Draggable then u1820 else 0
            u11.BackgroundColor3 = u11.Draggable and u114 or u788
        end
    end

    function u8:CheckTerms(a2) -- Line: 569; upvalues: u14 (ref), u18 (ref)
        local u52 = 0

        local function checkEm(a1, a2) -- Line: 571; upvalues: u52 (ref)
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
        -- Line: 589
        -- upvalues: u8 (val), u301 (upval), LocalPlayer (upval), u1393 (upval), u1384 (upval), u1402 (upval)
        -- upvalues: u303 (upval), EquipNewTool (upval)
        if a2 then
            return
        end

        local Tool = u8.Tool

        if Tool then
            if Tool and (Tool:IsA("HopperBin") and Tool.Active or Tool.Parent == u301) then
                if workspace.AuthorityMode == Enum.AuthorityMode.Server
                    and not Tool:IsA("HopperBin") then
                    LocalPlayer:RequestTool(nil)
                end

                if u1393 then
                    u1393:UnequipTools()

                    if u1384 then
                        u1384:ToggleSelect()
                        u1402[u1384]:UpdateEquipView()

                        u1384 = nil
                    end
                end
            elseif Tool.Parent == u303 then
                EquipNewTool(Tool)
            end
        end
    end

    u11 = NewGui("TextButton", v1)
    u11.BackgroundColor3 = u788
    u11.BorderColor3 = u127
    u11.Text = ""
    u11.AutoButtonColor = false
    u11.BorderSizePixel = 0
    u11.Size = UDim2.new(0, u872, 0, u872)
    u11.Active = true
    u11.Draggable = false
    u11.BackgroundTransparency = u1820

    u11.MouseButton1Click:connect(function() -- Line: 619; upvalues: u8 (val)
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

    if v1 <= u1152 then
        u18 = NewGui("TextLabel", "ToolTip")
        u18.TextWrapped = false
        u18.TextYAlignment = Enum.TextYAlignment.Top
        u18.BackgroundColor3 = Color3.new(0.4, 0.4, 0.4)
        u18.BackgroundTransparency = 0
        u18.Visible = false
        u18.Parent = u11

        u11.MouseEnter:connect(function() -- Line: 657; upvalues: u18 (ref)
            if u18.Text ~= "" then
                u18.Visible = true
            end
        end)

        u11.MouseLeave:connect(function() -- Line: 662; upvalues: u18 (ref)
            u18.Visible = false
        end)

        function u8:MoveToInventory()
            -- Line: 664
            -- upvalues: u8 (val), u1152 (upval), MakeSlot (upval), u297 (upval), u301 (upval), u1393 (upval)
            -- upvalues: u1384 (upval), u1402 (upval), u1162 (upval), u715 (upval)
            if u8.Index <= u1152 then
                local Tool = u8.Tool
                self:Clear()

                local v1 = MakeSlot(u297)
                v1:Fill(Tool)

                if Tool
                    and (Tool:IsA("HopperBin") and Tool.Active or Tool.Parent == u301)
                    and u1393 then
                    u1393:UnequipTools()

                    if u1384 then
                        u1384:ToggleSelect()
                        u1402[u1384]:UpdateEquipView()

                        u1384 = nil
                    end
                end

                if u1162 then
                    v1.Frame.Visible = false
                    v1.Parent = u715
                end
            end
        end

        if v1 < 10 or v1 == u1152 then
            v2 = v1 < 10 and v1 or 0
            u153 = NewGui("TextLabel", "Number")
            u153.Text = v2
            u153.Size = UDim2.new(0.15, 0, 0.15, 0)
            u153.Visible = false
            u153.Parent = u11
            local v4 = Value + v2

            u1209[v4] = function(a1) -- Line: 690; upvalues: u8 (val)
                u8:Select(a1)
            end
        end
    end

    local Position = u11.Position
    local u174 = 0
    local u175 = nil

    u11.DragBegin:connect(function(a1)
        -- Line: 701
        -- upvalues: u1237 (upval), u11 (ref), Position (ref), u13 (ref), u14 (ref), u153 (ref), u16 (ref), u175 (ref)
        -- upvalues: u297 (upval), u715 (upval), u12 (ref), NewGui (upval)
        u1237[u11] = true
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

        if u175 == u297 then
            local AbsolutePosition = u11.AbsolutePosition
            local v1 = UDim2.new(0, u11.AbsolutePosition.X - u715.AbsolutePosition.X, 0, u11.AbsolutePosition.Y - u715.AbsolutePosition.Y)
            u11.Parent = u715
            u11.Position = v1
            u12 = NewGui("Frame", "FakeSlot")
            u12.LayoutOrder = u11.LayoutOrder
            u12.Size = u11.Size
            u12.BackgroundTransparency = 1
            u12.Parent = u297
        end
    end)

    u11.DragStopped:connect(function(a1, a2)
        -- Line: 739
        -- upvalues: u12 (ref), u11 (ref), Position (ref), u175 (ref), u13 (ref), u14 (ref), u153 (ref), u16 (ref)
        -- upvalues: u1237 (upval), u8 (val), u715 (upval), u1152 (upval), u174 (ref), u632 (upval), u291 (upval)
        -- upvalues: u1157 (upval), u301 (upval), u1393 (upval), u1384 (upval), u1402 (upval), u1162 (upval)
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

        u1237[u11] = nil

        if not u8.Tool then
            return
        end

        local v2 = u715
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
            v2 = u291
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
                v2 = u1152
                local v6, v7 = a1, a2

                for i = 1, v2 do
                    v5 = u1157[i]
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

                    if u1152 < Index_2 then
                        local Tool_2 = u8.Tool

                        if Tool_2 then
                            if Tool_2
                                and (Tool_2:IsA("HopperBin") and Tool_2.Active
                                    or Tool_2.Parent == u301)
                                and u1393 then
                                u1393:UnequipTools()

                                if u1384 then
                                    u1384:ToggleSelect()
                                    u1402[u1384]:UpdateEquipView()

                                    u1384 = nil
                                end
                            end

                            if u1162 then
                                u8.Frame.Visible = false
                                u8.Frame.Parent = u715
                            end
                        else
                            u8:Delete()
                        end
                    end
                end
            elseif u8.Index <= u1152 then
                u8:MoveToInventory()
            end
        else
            if u8.Index <= u1152 then
                u8:MoveToInventory()
            end

            local Index = u8.Index

            if u1152 < Index and v1 - u174 < 0.5 then
                if u632 then
                    local Tool = u8.Tool
                    u8:Clear()
                    u632:Fill(Tool)
                    u8:Delete()
                end

                v1 = 0
            end
        end

        u174 = v1
    end)

    u11.Parent = a1
    u1157[v1] = u8

    if u1152 < v1 then
        UpdateScrollingFrameCanvasSize()

        if u715.Visible and not u1162 then
            v2 = u296.CanvasSize.Y.Offset - u296.AbsoluteSize.Y
            u296.CanvasPosition = Vector2.new(0, (math.max(0, v2)))
        end
    end

    return u8
end

local function SetNumberOfHotbarSlots(a1)
    -- Line: 848
    -- upvalues: u1152 (ref), u1157 (val), MakeSlot (val), u291 (ref), u632 (ref), u309 (ref)
    -- upvalues: UpdateBackpackLayout (val)
    if u1152 ~= a1 then
        local v1
        local v2 = u1152

        if not (a1 < v2) then
            local Tool, v3

            for i = v2, a1 do
                u1152 = i

                if not u1157[i] then
                    v1 = MakeSlot(u291, i)
                    v1.Frame.Visible = false

                    if not u632 then
                        u632 = v1
                    end
                else
                    v1 = u1157[i]
                    Tool = u1157[i].Tool
                    v3 = MakeSlot(u291, i)

                    if Tool then
                        v3:Fill(Tool)
                    elseif not u632 then
                        u632 = v3
                    end
                end
            end
        else
            local v4 = a1 + 1

            for j = v2, v4, -1 do
                v1 = u1157[j]

                if v1 then
                    v1:MoveToInventory()
                    v1:Delete()
                end
            end

            v4 = a1 + 1

            for k = v2, v4, -1 do
                v1 = u1157[k]

                if not v1.Tool then
                    v1:Delete()
                end
            end
        end

        u309 = 0

        for n = 1, a1 do
            if u1157[n] and u1157[n].Tool then
                u309 = u309 + 1
            end
        end

        UpdateBackpackLayout()
    end
end

local function OnChildAdded(a1)
    -- Line: 910
    -- upvalues: u301 (ref), u1393 (ref), u318 (ref), u1384 (ref), u1402 (val), u311 (ref), LocalPlayer (ref)
    -- upvalues: u632 (ref), MakeSlot (val), u297 (ref), u1157 (val), u303 (ref), AdjustHotbarFrames (val), u1152 (ref)
    -- upvalues: u715 (ref), u665 (val)
    if not a1:IsA("Tool") and not a1:IsA("HopperBin") then
        if a1:IsA("Humanoid") and a1.Parent == u301 then
            u1393 = a1
        end

        return
    end

    if a1.Parent == u301 then
        u318 = tick()
    end

    if u1384 and a1.Parent == u301 then
        u1384:ToggleSelect()
        u1402[u1384]:UpdateEquipView()

        u1384 = nil
    end

    if not u311 and a1.Parent == u301 and not u1402[a1] then
        local StarterGear = LocalPlayer:FindFirstChild("StarterGear")

        if StarterGear and StarterGear:FindFirstChild(a1.Name) then
            local v1, v2
            u311 = true
            local v3 = u632 or MakeSlot(u297)
            local v4 = a1

            for i = v3.Index, 1, -1 do
                v1 = u1157[i]
                v2 = i - 1

                if not (v2 > 0) then
                    v1:Fill(v4)
                else
                    u1157[v2]:Swap(v1)
                end
            end

            for k, v in pairs(u301:GetChildren()) do
                if v:IsA("Tool") and v ~= v4 then
                    v.Parent = u303
                end
            end

            AdjustHotbarFrames()

            return
        end
    end

    local v5 = u1402[a1]

    if not v5 then
        v5 = u632 or MakeSlot(u297)
        v5:Fill(a1)

        if v5.Index <= u1152 and not u715.Visible then
            AdjustHotbarFrames()
        end

        if a1:IsA("HopperBin") and a1.Active then
            if u1393 then
                u1393:UnequipTools()

                if u1384 then
                    u1384:ToggleSelect()
                    u1402[u1384]:UpdateEquipView()

                    u1384 = nil
                end
            end

            u1384 = a1
        end
    else
        v5:UpdateEquipView()
    end

    u665.BackpackItemAdded:Fire()
end

local function OnChildRemoved(a1)
    -- Line: 977
    -- upvalues: u318 (ref), u301 (ref), u303 (ref), u1402 (val), u1152 (ref), u715 (ref), AdjustHotbarFrames (val)
    -- upvalues: u1384 (ref), u665 (val), u1157 (val)
    if not a1:IsA("Tool") and not a1:IsA("HopperBin") then
        return
    end

    u318 = tick()
    local Parent = a1.Parent

    if Parent ~= u301 and Parent ~= u303 then
        local v1
        local v2 = u1402[a1]

        if v2 then
            v2:Clear()

            local Index = v2.Index

            if u1152 < Index then
                v2:Delete()
            elseif not u715.Visible then
                AdjustHotbarFrames()
            end
        end

        if a1 == u1384 then
            u1384 = nil
        end

        u665.BackpackItemRemoved:Fire()

        local v3 = u1152 + 1
        local v4 = #u1157

        for i = v3, v4 do
            v1 = u1157[i]

            if v1 and v1.Tool then
                if false then
                    u665.BackpackEmpty:Fire()
                end

                return
            end
        end

        if true then
            u665.BackpackEmpty:Fire()
        end
    end
end

local function OnCharacterAdded(a1)
    -- Line: 1011
    -- upvalues: u1157 (val), u1152 (ref), u1384 (ref), u316 (ref), u301 (ref), OnChildRemoved (val), OnChildAdded (val)
    -- upvalues: u303 (ref), LocalPlayer (ref), AdjustHotbarFrames (val)
    local v1

    for i = #u1157, 1, -1 do
        v1 = u1157[i]

        if v1.Tool then
            v1:Clear()
        end

        if u1152 < i then
            v1:Delete()
        end
    end

    u1384 = nil

    for k, v in pairs(u316) do
        v:disconnect()
    end

    u316 = {}
    u301 = a1

    table.insert(u316, (a1.ChildRemoved:connect(OnChildRemoved)))
    table.insert(u316, (a1.ChildAdded:connect(OnChildAdded)))

    for k2, j in pairs(a1:GetChildren()) do
        OnChildAdded(j)
    end

    u303 = LocalPlayer:WaitForChild("Backpack")
    table.insert(u316, (u303.ChildRemoved:connect(OnChildRemoved)))
    table.insert(u316, (u303.ChildAdded:connect(OnChildAdded)))

    for k3, k4 in pairs(u303:GetChildren()) do
        OnChildAdded(k4)
    end

    AdjustHotbarFrames()
end

local function OnInputBegan(a1, a2)
    -- Line: 1050
    -- upvalues: u1366 (ref), u312 (ref), Value_2 (val), u1209 (val), u715 (ref), u665 (val)
    if a1.UserInputType == Enum.UserInputType.Keyboard and not u1366 then
        if u312 or a1.KeyCode.Value == Value_2 then
            local v1 = u1209[a1.KeyCode.Value]

            if v1 then
                v1(a2)
            end
        end
    end

    local UserInputType = a1.UserInputType

    if not a2 then
        if UserInputType == Enum.UserInputType.MouseButton1 then
            if u715.Visible then
                u665.OpenClose()
            end
        elseif UserInputType == Enum.UserInputType.Touch and u715.Visible then
            u665.OpenClose()
        end
    end
end

local function OnUISChanged(a1)
    -- Line: 1069
    -- upvalues: UserInputService (val), VRService (val), u1152 (ref), u1157 (val)
    local KeyboardEnabled, v1

    if a1 == "KeyboardEnabled" then
        KeyboardEnabled = UserInputService.KeyboardEnabled and not VRService.VREnabled
        v1 = u1152

        for i = 1, v1 do
            u1157[i]:TurnNumber(KeyboardEnabled)
        end
    elseif a1 == "VREnabled" then
        KeyboardEnabled = UserInputService.KeyboardEnabled and not VRService.VREnabled
        v1 = u1152

        for j = 1, v1 do
            u1157[j]:TurnNumber(KeyboardEnabled)
        end
    end
end

local u523 = nil
local u524 = nil

local function u525() -- Line: 1081
end

local u529 = Vector2.new(0, 0)

function unbindAllGamepadEquipActions() -- Line: 1085; upvalues: ContextActionService (val)
    ContextActionService:UnbindAction("RBXBackpackHasGamepadFocus")
    ContextActionService:UnbindAction("RBXCloseInventory")
end

local function setHotbarVisibility(a1, a2) -- Line: 1090; upvalues: u1152 (ref), u1157 (val)
    local v1
    local v2 = u1152
    local v3, v4 = a2, a1

    for i = 1, v2 do
        v1 = u1157[i]

        if v1 and v1.Frame then
            if v3 or v1.Tool then
                v1.Frame.Visible = v4
            end
        end
    end
end

local function getInputDirection(a1) -- Line: 1099; upvalues: u529 (ref)
    local v1 = 1

    if a1.UserInputState == Enum.UserInputState.End then
        v1 = -1
    end

    if a1.KeyCode == Enum.KeyCode.Thumbstick1 then
        local magnitude = a1.Position.magnitude
        u529 = if not (magnitude > 0.98) then
            Vector2.new(0, 0)
        else
            Vector2.new(a1.Position.x / magnitude, -a1.Position.y / magnitude)
    else
        u529 = if a1.KeyCode == Enum.KeyCode.DPadLeft then
            Vector2.new(u529.x - v1 * 1, u529.y)
        else
            if a1.KeyCode ~= Enum.KeyCode.DPadRight then
                if a1.KeyCode ~= Enum.KeyCode.DPadUp then
                    if a1.KeyCode ~= Enum.KeyCode.DPadDown then
                        Vector2.new(0, 0)
                    else
                        Vector2.new(u529.x, u529.y + v1 * 1)
                else
                    Vector2.new(u529.x, u529.y - v1 * 1)
            else
                Vector2.new(u529.x + v1 * 1, u529.y)
    end

    return u529
end

local function v5(a1, a2, a3)
    -- Line: 1130
    -- upvalues: getInputDirection (val), u1152 (ref), u1157 (val), u1393 (ref), u1384 (ref), u1402 (val)
    local v1 = getInputDirection(a3)

    if v1 == Vector2.new(0, 0) then
        return
    end

    local v2 = math.atan2(v1.y, v1.x) - -1.5707963267948966

    if v2 < 0 then
        v2 = v2 + 6.283185307179586
    end

    local v3 = math.floor(v2 / 0.7853981633974483 + 1 + 0.5)

    if u1152 < v3 then
        v3 = 1
    end

    if v3 > 0 then
        local v4 = u1157[v3]

        if v4 and v4.Tool and not v4:IsEquipped() then
            v4:Select()
            return
        end

        return
    end

    if u1393 then
        u1393:UnequipTools()

        if u1384 then
            u1384:ToggleSelect()
            u1402[u1384]:UpdateEquipView()

            u1384 = nil
        end
    end
end

function changeToolFunc(a1, a2, a3)
    -- Line: 1160
    -- upvalues: u523 (ref), u524 (ref), u1393 (ref), u1384 (ref), u1402 (val), u1152 (ref), u1157 (val), u325 (ref)
    if a2 ~= Enum.UserInputState.Begin then
        return
    end

    if u523 then
        if u523.KeyCode == Enum.KeyCode.ButtonR1
            and a3.KeyCode == Enum.KeyCode.ButtonL1 then
            if not (tick() - u524 <= 0.06) then
                u523 = a3
                u524 = tick()

                delay(
                    0.06,
                    function()
                        -- Line: 1180
                        -- upvalues: u523 (upval), a3 (val), u1152 (upval), u1157 (upval), u1393 (upval), u1384 (upval)
                        -- upvalues: u1402 (upval), u325 (upval)
                        local v1, v2

                        if u523 ~= a3 then
                            return
                        end

                        local v3 = if a3.KeyCode ~= Enum.KeyCode.ButtonL1 then 1 else -1
                        local v4 = u1152

                        for i = 1, v4 do
                            if u1157[i]:IsEquipped() then
                                v1 = v3 + i
                                v2 = false

                                if u1152 < v1 then
                                    v1 = 1
                                    v2 = true
                                elseif v1 < 1 then
                                    v1 = u1152
                                    v2 = true
                                end

                                while not u1157[v1].Tool do
                                    v1 = v1 + v3

                                    if v1 == v1 then
                                        return
                                    end

                                    if u1152 < v1 then
                                        v1 = 1
                                        v2 = true
                                    elseif v1 < 1 then
                                        v1 = u1152
                                        v2 = true
                                    end
                                end

                                if not v2 then
                                    u1157[v1]:Select()
                                    return
                                end

                                if u1393 then
                                    u1393:UnequipTools()

                                    if u1384 then
                                        u1384:ToggleSelect()
                                        u1402[u1384]:UpdateEquipView()

                                        u1384 = nil
                                    end
                                end

                                u325 = nil

                                return
                            end
                        end

                        if u325 and u325.Tool then
                            u325:Select()
                            return
                        end

                        for j = not (v3 ~= -1) and u1152 or 1, if v3 ~= -1 then u1152 else 1, v3 do
                            if u1157[j].Tool then
                                u1157[j]:Select()
                                return
                            end
                        end
                    end
                )

                return
            end

            if u1393 then
                u1393:UnequipTools()

                if u1384 then
                    u1384:ToggleSelect()
                    u1402[u1384]:UpdateEquipView()

                    u1384 = nil
                end
            end

            u523 = a3
            u524 = tick()

            return
        end

        if u523.KeyCode == Enum.KeyCode.ButtonL1
            and a3.KeyCode == Enum.KeyCode.ButtonR1
            and tick() - u524 <= 0.06 then
            if u1393 then
                u1393:UnequipTools()

                if u1384 then
                    u1384:ToggleSelect()
                    u1402[u1384]:UpdateEquipView()

                    u1384 = nil
                end
            end

            u523 = a3
            u524 = tick()

            return
        end
    end

    u523 = a3
    u524 = tick()

    delay(
        0.06,
        function()
            -- Line: 1180
            -- upvalues: u523 (upval), a3 (val), u1152 (upval), u1157 (upval), u1393 (upval), u1384 (upval)
            -- upvalues: u1402 (upval), u325 (upval)
            local v1, v2

            if u523 ~= a3 then
                return
            end

            local v3 = if a3.KeyCode ~= Enum.KeyCode.ButtonL1 then 1 else -1
            local v4 = u1152

            for i = 1, v4 do
                if u1157[i]:IsEquipped() then
                    v1 = v3 + i
                    v2 = false

                    if u1152 < v1 then
                        v1 = 1
                        v2 = true
                    elseif v1 < 1 then
                        v1 = u1152
                        v2 = true
                    end

                    while not u1157[v1].Tool do
                        v1 = v1 + v3

                        if v1 == v1 then
                            return
                        end

                        if u1152 < v1 then
                            v1 = 1
                            v2 = true
                        elseif v1 < 1 then
                            v1 = u1152
                            v2 = true
                        end
                    end

                    if not v2 then
                        u1157[v1]:Select()
                        return
                    end

                    if u1393 then
                        u1393:UnequipTools()

                        if u1384 then
                            u1384:ToggleSelect()
                            u1402[u1384]:UpdateEquipView()

                            u1384 = nil
                        end
                    end

                    u325 = nil

                    return
                end
            end

            if u325 and u325.Tool then
                u325:Select()
                return
            end

            for j = not (v3 ~= -1) and u1152 or 1, if v3 ~= -1 then u1152 else 1, v3 do
                if u1157[j].Tool then
                    u1157[j]:Select()
                    return
                end
            end
        end
    )
end

function getGamepadSwapSlot() -- Line: 1244; upvalues: u1157 (val)
    local v1 = #u1157

    for i = 1, v1 do
        if 0 < u1157[i].Frame.BorderSizePixel then
            return u1157[i]
        end
    end
end

function changeSlot(a1) -- Line: 1252; upvalues: GamepadService (val), GuiService (val), u295 (ref), u1152 (ref)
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
                function() -- Line: 1281; upvalues: a1 (val), Size (val), Position (val)
                    a1.Frame:TweenSizeAndPositionInternal(Size, Position, Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.1, true)
                end
            )

            a1.Frame.BorderSizePixel = 3
            u295.SelectionImageObject.Visible = true

            return
        end

        v1.Frame.BorderSizePixel = 0

        if v1 ~= a1 then
            a1:Swap(v1)

            u295.SelectionImageObject.Visible = false
            local Index = a1.Index

            if u1152 < Index and not a1.Tool then
                if GuiService.SelectedCoreObject == a1.Frame then
                    GuiService.SelectedCoreObject = v1.Frame
                end

                a1:Delete()
            end

            local Index_2 = v1.Index

            if u1152 < Index_2 and not v1.Tool then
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

    u295.SelectionImageObject.Visible = false
end

function enableGamepadInventoryControl()
    -- Line: 1291
    -- upvalues: u715 (ref), u665 (val), ContextActionService (val), u525 (val), GuiService (val), u291 (ref)
    ContextActionService:BindAction("RBXBackpackHasGamepadFocus", u525, false, Enum.UserInputType.Gamepad1)

    local ButtonB = Enum.KeyCode.ButtonB
    local ButtonStart = Enum.KeyCode.ButtonStart

    ContextActionService:BindAction(
        "RBXCloseInventory",
        function(a1, a2, a3) -- Line: 1292; upvalues: u715 (upval), u665 (upval)
            if a2 ~= Enum.UserInputState.Begin then
                return
            end

            if not getGamepadSwapSlot() then
                if u715.Visible then
                    u665.OpenClose()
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

    if true then
        GuiService.SelectedCoreObject = u291:FindFirstChild("1")
    end
end

function disableGamepadInventoryControl()
    -- Line: 1317
    -- upvalues: u1152 (ref), u1157 (val), GuiService (val), u290 (ref)
    local v1
    unbindAllGamepadEquipActions()

    local v2 = u1152

    for i = 1, v2 do
        v1 = u1157[i]

        if v1 and v1.Frame then
            v1.Frame.BorderSizePixel = 0
        end
    end

    if GuiService.SelectedCoreObject and GuiService.SelectedCoreObject:IsDescendantOf(u290) then
        GuiService.SelectedCoreObject = nil
    end
end

local function bindBackpackHotbarAction() -- Line: 1333; upvalues: u312 (ref), u248 (ref), ContextActionService (val)
    if u312 and not u248 then
        u248 = true
        ContextActionService:BindAction("RBXHotbarEquip", changeToolFunc, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
    end
end

local function unbindBackpackHotbarAction() -- Line: 1340; upvalues: u248 (ref), ContextActionService (val)
    disableGamepadInventoryControl()

    u248 = false
    ContextActionService:UnbindAction("RBXHotbarEquip")
end

function gamepadDisconnected() -- Line: 1346; upvalues: VRService (val), u1247 (ref)
    if not VRService.VREnabled then
        u1247 = false
        disableGamepadInventoryControl()
    end
end

function gamepadConnected()
    -- Line: 1353
    -- upvalues: VRService (val), u1247 (ref), FFlagStudioDeviceSimVRSwitchFixes (val), GuiService (val), u290 (ref)
    -- upvalues: u309 (ref), u312 (ref), u248 (ref), ContextActionService (val), u715 (ref)
    if not VRService.VREnabled then
        u1247 = true

        if FFlagStudioDeviceSimVRSwitchFixes then
            GuiService:RemoveSelectionGroup("RBXBackpackSelection")
        end

        GuiService:AddSelectionParent("RBXBackpackSelection", u290)

        if u309 >= 1 and u312 and not u248 then
            u248 = true
            ContextActionService:BindAction("RBXHotbarEquip", changeToolFunc, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
        end

        if u715.Visible then
            enableGamepadInventoryControl()
        end
    end
end

local function OnCoreGuiChanged(a1, a2)
    -- Line: 1371
    -- upvalues: u1497 (ref), u312 (ref), FFlagMountCoreGuiBackpack (val), u290 (ref), RobloxGui (val), u1333 (val)
    -- upvalues: GuiService (val), u309 (ref), u248 (ref), ContextActionService (val)
    if a1 ~= Enum.CoreGuiType.Backpack and a1 ~= Enum.CoreGuiType.All then
        return
    end

    local v1 = a2 and u1497

    if not FFlagMountCoreGuiBackpack then
        u290.Visible = v1
    elseif not v1 then
        u290.Parent = nil
    else
        u290.Parent = RobloxGui
    end

    for k, v in pairs(u1333) do
        if not v1 then
            GuiService:RemoveKey(v)
        else
            GuiService:AddKey(v)
        end
    end

    if not v1 then
        disableGamepadInventoryControl()

        u248 = false
        ContextActionService:UnbindAction("RBXHotbarEquip")

        return
    end

    if u309 >= 1 and v1 and not u248 then
        u248 = true
        ContextActionService:BindAction("RBXHotbarEquip", changeToolFunc, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
    end
end

local function MakeVRRoundButton(a1, a2) -- Line: 1406; upvalues: NewGui (val)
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

u290 = NewGui("Frame", "Backpack")

if not FFlagMountCoreGuiBackpack then
    u290.Visible = false
    u290.Parent = RobloxGui
elseif StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack) then
    u290.Parent = RobloxGui
end

u291 = NewGui("Frame", "Hotbar")
u291.Parent = u290
local v6 = u1152

for i = 1, v6 do
    v1 = MakeSlot(u291, i)
    v1.Frame.Visible = false

    if not u632 then
        u632 = v1
    end
end

u292 = NewGui("ImageButton", "OpenInventory")
u292.Size = UDim2.new(0, 30, 0, 30)
u292.Image = "rbxasset://textures/ui/Backpack/ScrollUpArrow.png"

u292.MouseButton1Click:connect(function() -- Line: 1458; upvalues: u665 (val)
    u665.OpenClose()
end)

u292.SelectionGained:connect(function() -- Line: 1461; upvalues: u292 (ref), u681 (val)
    u292.ImageColor3 = u681
end)

u292.SelectionLost:connect(function() -- Line: 1464; upvalues: u292 (ref)
    u292.ImageColor3 = Color3.new(1, 1, 1)
end)

v6 = NewGui("Frame", "Selection")
v6.Visible = false
u292.SelectionImageObject = v6
local v7 = MakeVRRoundButton("CloseInventory", "rbxasset://textures/ui/Keyboard/close_button_icon.png")
v7.Position = UDim2.new(0, 0, 0, -50)

v7.MouseButton1Click:connect(function() -- Line: 1474; upvalues: u715 (ref), u665 (val)
    if u715.Visible then
        u665.OpenClose()
    end
end)

LeftBumperButton = NewGui("ImageLabel", "LeftBumper")
LeftBumperButton.Size = UDim2.new(0, 40, 0, 40)
v6 = LeftBumperButton
v6.Position = UDim2.new(0, -LeftBumperButton.Size.X.Offset, 0.5, -LeftBumperButton.Size.Y.Offset / 2)
RightBumperButton = NewGui("ImageLabel", "RightBumper")
RightBumperButton.Size = UDim2.new(0, 40, 0, 40)
RightBumperButton.Position = UDim2.new(1, 0, 0.5, -RightBumperButton.Size.Y.Offset / 2)
u715 = NewGui("Frame", "Inventory")
u715.BackgroundTransparency = u784
u715.BackgroundColor3 = u788
u715.Active = true
u715.Visible = false
u715.Parent = u290
u295 = NewGui("TextButton", "VRInventorySelector")
u295.Position = UDim2.new(0, 0, 0, 0)
u295.Size = UDim2.new(1, 0, 1, 0)
u295.BackgroundTransparency = 1
u295.Text = ""
u295.Parent = u715
v6 = NewGui("ImageLabel", "Selector")
v6.Size = UDim2.new(1, 0, 1, 0)
v6.Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png"
v6.ScaleType = Enum.ScaleType.Slice
v6.SliceCenter = Rect.new(12, 12, 52, 52)
v6.Visible = false
u295.SelectionImageObject = v6
u296 = NewGui("ScrollingFrame", "ScrollingFrame")
u296.Selectable = false
u296.CanvasSize = UDim2.new(0, 0, 0, 0)
u296.Parent = u715
u297 = NewGui("Frame", "UIGridFrame")
u297.Selectable = false
u297.Size = UDim2.new(1, -10, 1, 0)
u297.Position = UDim2.new(0, 5, 0, 0)
u297.Parent = u296
local v8 = Instance.new("UIGridLayout")
v8.SortOrder = Enum.SortOrder.LayoutOrder
v8.CellSize = UDim2.new(0, u872, 0, u872)
v8.CellPadding = UDim2.new(0, 5, 0, 5)
v8.Parent = u297
local u887 = MakeVRRoundButton("ScrollUpButton", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
u887.Size = UDim2.new(0, 34, 0, 34)
local v9 = UDim2.new
v1 = -u887.Size.X.Offset / 2
u887.Position = v9(0.5, v1, 0, 43)
u887.Icon.Position = u887.Icon.Position - UDim2.new(0, 0, 0, 2)

u887.MouseButton1Click:connect(function() -- Line: 1533; upvalues: u296 (ref), u872 (ref)
    u296.CanvasPosition = Vector2.new(u296.CanvasPosition.X, (math.min(u296.CanvasSize.Y.Offset - u296.AbsoluteWindowSize.Y, (math.max(0, u296.CanvasPosition.Y - (u872 + 5))))))
end)

local u923 = MakeVRRoundButton("ScrollDownButton", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
u923.Rotation = 180
u923.Icon.Position = u923.Icon.Position - UDim2.new(0, 0, 0, 2)
u923.Size = UDim2.new(0, 34, 0, 34)
v9 = UDim2.new
v1 = -u923.Size.X.Offset / 2
u923.Position = v9(0.5, v1, 1, -u923.Size.Y.Offset - 3)

u923.MouseButton1Click:connect(function() -- Line: 1544; upvalues: u296 (ref), u872 (ref)
    u296.CanvasPosition = Vector2.new(u296.CanvasPosition.X, (math.min(u296.CanvasSize.Y.Offset - u296.AbsoluteWindowSize.Y, (math.max(0, u296.CanvasPosition.Y + (u872 + 5))))))
end)

u296.Changed:connect(function(a1) -- Line: 1550; upvalues: u296 (ref), u887 (ref), u923 (ref)
    if a1 == "AbsoluteWindowSize" or a1 == "CanvasPosition" or a1 == "CanvasSize" then
        local v1 = u296.CanvasPosition.Y ~= 0
        local v2 = u296.CanvasPosition.Y
            < u296.CanvasSize.Y.Offset - u296.AbsoluteWindowSize.Y
        u887.Visible = v1
        u923.Visible = v2
    end
end)

UpdateBackpackLayout()

v9 = Create("Frame")
local v10 = {Name = "GamepadHintsFrame", BackgroundTransparency = 1, Visible = false}
v1 = UDim2.new
local v11 = if not u995 then 60 else 95
v10.Size = v1(0, u291.Size.X.Offset, 0, v11)
v10.Parent = u290
local u1007 = v9(v10)

function v10(a1, a2, a3) -- Line: 1573; upvalues: Create (val), u1007 (val), u995 (val)
    local v1 = Create("Frame")({
        Name = "HintFrame",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, -5),
        Position = UDim2.new(0, 0, 0, 0),
        Parent = u1007,
    })
    local ImageLabel = Create("ImageLabel")
    local v2 = {Name = "HintImage", BackgroundTransparency = 1}
    local v3 = u995 and UDim2.new(0, 90, 0, 90) or UDim2.new(0, 60, 0, 60)
    v2.Size = v3
    v2.Image = u995 and a2 or a1
    v2.Parent = v1

    ImageLabel(v2)

    local TextLabel = Create("TextLabel")
    v3 = {
        Name = "HintText",
        BackgroundTransparency = 1,
        TextWrapped = true,
        Position = UDim2.new(0, if not u995 then 70 else 100, 0, 0),
    }
    v3.Size = UDim2.new(1, -(if not u995 then 70 else 100), 1, 0)
    v3.Font = Enum.Font.SourceSansBold
    v3.FontSize = u995 and Enum.FontSize.Size36 or Enum.FontSize.Size24
    v3.Text = a3
    v3.TextColor3 = Color3.new(1, 1, 1)
    v3.TextXAlignment = Enum.TextXAlignment.Left
    v3.Parent = v1
    v2 = TextLabel(v3)
    v3 = Instance.new("UITextSizeConstraint", v2)
    v3.MaxTextSize = v2.TextSize
end

local function resizeGamepadHintsFrame() -- Line: 1610; upvalues: u1007 (val), u291 (ref), u995 (val), u715 (ref)
    local v1, v2
    local new = UDim2.new
    local v3 = if not u995 then 60 else 95
    u1007.Size = new(u291.Size.X.Scale, u291.Size.X.Offset, 0, v3)
    u1007.Position = UDim2.new(u291.Position.X.Scale, u291.Position.X.Offset, u715.Position.Y.Scale, u715.Position.Y.Offset - u1007.Size.Y.Offset)
    local v4 = 0
    local Children = u1007:GetChildren()
    local v5 = #Children

    for i = 1, v5 do
        Children[i].Size = UDim2.new(1, 0, 1, -5)
        Children[i].Position = UDim2.new(0, 0, 0, 0)
        v4 = v4
            + (Children[i].HintText.Position.X.Offset
                + Children[i].HintText.TextBounds.X)
    end

    v5 = (u1007.AbsoluteSize.X - v4) / (#Children - 1)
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

v10("rbxasset://textures/ui/Controls/DesignSystem/ButtonX.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonX@2x.png", "Remove From Hotbar")
v10("rbxasset://textures/ui/Controls/DesignSystem/ButtonA.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonA@2x.png", "Select/Swap")
v10("rbxasset://textures/ui/Controls/DesignSystem/ButtonB.png", "rbxasset://textures/ui/Controls/DesignSystem/ButtonB@2x.png", "Close Backpack")

local u1033 = NewGui("Frame", "Search")
u1033.BackgroundColor3 = v3
u1033.BackgroundTransparency = u1057
u1033.Size = UDim2.new(0, 190, 0, 30)
u1033.Position = UDim2.new(1, -u1033.Size.X.Offset - 5, 0, 5)
u1033.Parent = u715
local u1077 = NewGui("TextBox", "TextBox")
u1077.Text = u1088
u1077.ClearTextOnFocus = false
u1077.FontSize = Enum.FontSize.Size24
u1077.TextXAlignment = Enum.TextXAlignment.Left
u1077.Size = u1033.Size - UDim2.new(0, 0, 0, 0)
u1077.Position = UDim2.new(0, 0, 0, 0)
u1077.Parent = u1033
local u1109 = NewGui("TextButton", "X")
u1109.Text = "x"
u1109.TextColor3 = u1115
u1109.FontSize = Enum.FontSize.Size24
u1109.TextYAlignment = Enum.TextYAlignment.Bottom
u1109.BackgroundColor3 = v3
u1109.BackgroundTransparency = 0
u1109.Size = UDim2.new(0, u1033.Size.Y.Offset - 10, 0, u1033.Size.Y.Offset - 10)
u1109.Position = UDim2.new(1, -u1109.Size.X.Offset - 10, 0.5, -u1109.Size.Y.Offset / 2)
u1109.ZIndex = 0
u1109.Visible = false
u1109.BorderSizePixel = 0
u1109.Parent = u1033

local function search()
    -- Line: 1667
    -- upvalues: u1077 (val), u1152 (ref), u1157 (val), u715 (ref), u1162 (ref), u297 (ref), u296 (ref)
    -- upvalues: UpdateScrollingFrameCanvasSize (val), u1109 (val)
    local v1, v2
    local v3 = {}

    for i in u1077.Text:gmatch("%S+") do
        v3[(i:lower())] = true
    end

    local v4 = {}
    local v5 = u1152 + 1
    local v6 = #u1157

    for j = v5, v6 do
        v1 = u1157[j]
        table.insert(
            v4,
            {v1, (v1:CheckTerms(v3))}
        )

        v1.Frame.Visible = false
        v1.Frame.Parent = u715
    end

    table.sort(
        v4,
        function(a1, a2) -- Line: 1682
            local v1 = a1[2]
            return a2[2] < v1
        end
    )

    u1162 = true
    v6 = 0

    for i2, v in ipairs(v4) do
        v2 = v[1]

        if 0 < v[2] then
            v2.Frame.Visible = true
            v2.Frame.Parent = u297
            v2.Frame.LayoutOrder = u1152 + v6
            v6 = v6 + 1
        end
    end

    u296.CanvasPosition = Vector2.new(0, 0)
    UpdateScrollingFrameCanvasSize()

    u1109.ZIndex = 3
end

local function clearResults()
    -- Line: 1704
    -- upvalues: u1109 (val), u1162 (ref), u1152 (ref), u1157 (val), u297 (ref), UpdateScrollingFrameCanvasSize (val)
    if 0 < u1109.ZIndex then
        local v1
        u1162 = false
        local v2 = u1152 + 1
        local v3 = #u1157

        for i = v2, v3 do
            v1 = u1157[i]
            v1.Frame.LayoutOrder = v1.Index
            v1.Frame.Parent = u297
            v1.Frame.Visible = true
        end

        u1109.ZIndex = 0
    end

    UpdateScrollingFrameCanvasSize()
end

u1077.Focused:connect(function() -- Line: 1735; upvalues: u1077 (val), u1088 (ref)
    if u1077.Text == u1088 then
        u1077.Text = ""
    end
end)

u1109.MouseButton1Click:connect(function() -- Line: 1718; upvalues: clearResults (val), u1077 (val), u1088 (ref)
    clearResults()

    u1077.Text = u1088
end)

u1077.Changed:connect(function(a1)
    -- Line: 1723
    -- upvalues: u1077 (val), clearResults (val), u1088 (ref), search (val), u1109 (val)
    if a1 == "Text" then
        local Text = u1077.Text

        if Text == "" then
            clearResults()
        elseif Text ~= u1088 then
            search()
        end

        local v1 = false

        if Text ~= "" then
            v1 = Text ~= u1088
        end

        u1109.Visible = v1
    end
end)

u1077.FocusLost:connect(function(a1) -- Line: 1741; upvalues: search (val), u1077 (val), u1088 (ref)
    if a1 then
        search()
        return
    end

    if u1077.Text == "" then
        u1077.Text = u1088
    end
end)

u665.StateChanged.Event:connect(function(a1)
    -- Line: 1755
    -- upvalues: u1109 (val), clearResults (val), u1077 (val), u1088 (ref)
    u1109.Modal = a1

    if not a1 then
        clearResults()

        u1077.Text = u1088
    end
end)

local v12 = Enum.KeyCode.Escape.Value

u1209[v12] = function(a1)
    -- Line: 1762
    -- upvalues: clearResults (val), u1077 (val), u1088 (ref), u715 (ref), u665 (val)
    if a1 then
        clearResults()

        u1077.Text = u1088

        return
    end

    if u715.Visible then
        u665.OpenClose()
    end
end

UserInputService.LastInputTypeChanged:connect(function(a1) -- Line: 1770; upvalues: VRService (val), u1033 (val)
    if a1 == Enum.UserInputType.Gamepad1 and not VRService.VREnabled then
        u1033.Visible = false
        return
    end

    u1033.Visible = true
end)

local function u1226(a1, a2, a3) -- Line: 1781; upvalues: GuiService (val), u1152 (ref), u1157 (val)
    if a2 ~= Enum.UserInputState.Begin or not GuiService.SelectedCoreObject then
        return
    end

    local v1 = u1152

    for i = 1, v1 do
        if u1157[i].Frame == GuiService.SelectedCoreObject and u1157[i].Tool then
            u1157[i]:MoveToInventory()
            return
        end
    end
end

local function openClose()
    -- Line: 1793
    -- upvalues: u1237 (val), u715 (ref), AdjustHotbarFrames (val), u291 (ref), u1152 (ref), u1157 (val), u1247 (ref)
    -- upvalues: u1259 (val), UserInputService (val), resizeGamepadHintsFrame (val), u1007 (val)
    -- upvalues: ContextActionService (val), u1226 (val), u665 (val)
    if not next(u1237) then
        u715.Visible = not u715.Visible
        local Visible = u715.Visible

        AdjustHotbarFrames()

        u291.Active = not u291.Active
        local v1 = u1152

        for i = 1, v1 do
            u1157[i]:SetClickability(not Visible)
        end
    end

    if not u715.Visible then
        if u1247 then
            u1007.Visible = false
        end

        disableGamepadInventoryControl()
    elseif u1247 then
        if u1259[UserInputService:GetLastInputType()] then
            resizeGamepadHintsFrame()

            u1007.Visible = true
        end

        enableGamepadInventoryControl()
    end

    if not u715.Visible then
        ContextActionService:UnbindAction("RBXRemoveSlot")
    else
        ContextActionService:BindAction("RBXRemoveSlot", u1226, false, Enum.KeyCode.ButtonX)
    end

    u665.IsOpen = u715.Visible
    u665.StateChanged:Fire(u715.Visible)
end

u1209[Value_3] = function() -- Line: 1829; upvalues: GuiService (val), openClose (val)
    if GuiService.MenuIsOpen then
        return
    end

    openClose()
end

u665.OpenClose = openClose

while not LocalPlayer do
    wait()

    LocalPlayer = Players.LocalPlayer
end

LocalPlayer.CharacterAdded:connect(OnCharacterAdded)

if LocalPlayer.Character then
    OnCharacterAdded(LocalPlayer.Character)
end

for j = 0, 9 do
    table.insert(u1333, (tostring(j)))
end

table.insert(u1333, "`")
UserInputService.InputBegan:connect(OnInputBegan)

UserInputService.TextBoxFocused:connect(function() -- Line: 1864; upvalues: u1366 (ref)
    u1366 = true
end)

UserInputService.TextBoxFocusReleased:connect(function() -- Line: 1865; upvalues: u1366 (ref)
    u1366 = false
end)

u1209[Value_2] = function() -- Line: 1868; upvalues: u1384 (ref), u1393 (ref), u1402 (val)
    if u1384 and u1393 then
        u1393:UnequipTools()

        if u1384 then
            u1384:ToggleSelect()
            u1402[u1384]:UpdateEquipView()

            u1384 = nil
        end
    end
end

UserInputService.Changed:connect(OnUISChanged)

local v13 = UserInputService.KeyboardEnabled and not VRService.VREnabled
local v14 = u1152

for k = 1, v14 do
    u1157[k]:TurnNumber(v13)
end

if UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1) then
    gamepadConnected()
end

UserInputService.GamepadConnected:connect(function(a1) -- Line: 1882
    if a1 == Enum.UserInputType.Gamepad1 then
        gamepadConnected()
    end
end)

UserInputService.GamepadDisconnected:connect(function(a1) -- Line: 1887
    if a1 == Enum.UserInputType.Gamepad1 then
        gamepadDisconnected()
    end
end)

function u665.TopbarEnabledChanged(a1, a2)
    -- Line: 1894
    -- upvalues: u1497 (ref), OnCoreGuiChanged (val), StarterGui (val)
    u1497 = a2
    OnCoreGuiChanged(Enum.CoreGuiType.Backpack, StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack))
end

if FFlagTopBarSignalizeSetCores then
    u665.disposeEffect = Signals.createEffect(function(a1)
        -- Line: 1901
        -- upvalues: InExperienceTopBar (val), u665 (val)
        local GetTopBarStore = InExperienceTopBar.Stores.GetTopBarStore

        if GetTopBarStore then
            u665:TopbarEnabledChanged(((GetTopBarStore(a1)).getTopBarCoreGuiEnabled(a1)))
        end
    end)
end

StarterGui.CoreGuiChangedSignal:connect(OnCoreGuiChanged)

v13 = Enum.CoreGuiType.Backpack
v14 = Enum.CoreGuiType.Health

OnCoreGuiChanged(v13, StarterGui:GetCoreGuiEnabled(v13))
OnCoreGuiChanged(v14, StarterGui:GetCoreGuiEnabled(v14))

if u1631 then
    SettingsShowSignal:connect(function(a1) -- Line: 1916; upvalues: u665 (val), AdjustHotbarFrames (val)
        if not a1 then
            AdjustHotbarFrames(false)
            return
        end

        if not u665.IsHotbarVisible then
            return
        end

        AdjustHotbarFrames(true)
    end)
end

GuiService.MenuOpened:Connect(function()
    -- Line: 1927
    -- upvalues: u665 (val), isInExperienceUIVREnabled (val), InExperienceUIVRIXP (val), VRService (val)
    if u665.IsOpen
        and (if not isInExperienceUIVREnabled then
            true
        else
            if InExperienceUIVRIXP:isMovePanelToCenter() then true else not VRService.VREnabled) then
        u665.OpenClose()
    end
end)

InExperienceAppChatModal.default.visibilitySignal.Event:Connect(function(a1) -- Line: 1936; upvalues: u665 (val)
    if a1 and u665.IsOpen then
        u665.OpenClose()
    end
end)

;(UserGameSettings:GetPropertyChangedSignal("PreferredTransparency")):connect(function()
    -- Line: 1942
    -- upvalues: UserGameSettings (val), u784 (ref), u715 (ref), u1820 (ref), u1157 (val), u1057 (ref), u1033 (val)
    local PreferredTransparency = UserGameSettings.PreferredTransparency
    u784 = 0.5 * UserGameSettings.PreferredTransparency
    u715.BackgroundTransparency = u784
    u1820 = 0.5 * PreferredTransparency

    for i, v in ipairs(u1157) do
        v.Frame.BackgroundTransparency = u1820
    end

    u1057 = 0.15 * UserGameSettings.PreferredTransparency
    u1033.BackgroundTransparency = u1057
end)

return u665