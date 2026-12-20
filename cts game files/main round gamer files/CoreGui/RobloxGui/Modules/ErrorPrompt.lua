-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ErrorPrompt
-- Decompile time: 22.56 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local ContextActionService = game:GetService("ContextActionService")
local TweenService = game:GetService("TweenService")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local TextService = game:GetService("TextService")
local GuiService = game:GetService("GuiService")
local LocalizationService = game:GetService("LocalizationService")
local VRService = game:GetService("VRService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Create = require(CorePackages.Workspace.Packages.AppCommonLib).Create
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local Constants = require(CorePackages.Workspace.Packages.CoreScriptsCommon).Constants
local Shimmer = require(RobloxGui.Modules.Shimmer)
local GetFFlagDisplayChannelNameOnErrorPrompt = require(RobloxGui.Modules.Flags.GetFFlagDisplayChannelNameOnErrorPrompt)
local FFlagLuaSupportMicroGamepadPreferredInput = require(CorePackages.Workspace.Packages.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput
local Localization = (require(CorePackages.Workspace.Packages.InExperienceLocales)).Localization
local FFlag = settings():GetFFlag("LocalizeErrorCodeString")
local u106 = TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut, 0, false, 0)
local u109 = Localization.new(LocalizationService.RobloxLocaleId)

local function attemptTranslate(a1, a2, a3) -- Line: 36; upvalues: u109 (val)
    local success, err = pcall(function() -- Line: 37; upvalues: u109 (upval), a1 (val), a3 (val)
        return u109:Format(a1, a3)
    end)
    return success and err or a2
end

local u111 = {}

function u111.Default() -- Line: 45; upvalues: Create (val), Constants (val)
    local Frame = Create("Frame")
    local v1 = {
        Name = "ErrorPrompt",
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        BackgroundColor3 = Constants.COLORS.FLINT,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(0, Constants.ERROR_PROMPT_MAX_WIDTH.Default, 0, Constants.ERROR_PROMPT_HEIGHT.Default),
        Visible = false,
        AutoLocalize = false,
        ZIndex = 8,
    }
    local v2 = Create("UIListLayout")({
        Name = "PromptLayout",
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
    })
    local v3 = Create("UIScale")({Name = "PromptScale", Scale = 0})
    local Frame_2 = Create("Frame")
    local v4 = {
        Name = "TitleFrame",
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, Constants.ERROR_TITLE_FRAME_HEIGHT.Default),
        BorderSizePixel = 0,
        ZIndex = 8,
    }
    local v5 = Create("UIPadding")({
        Name = "TitleFramePadding",
        PaddingBottom = UDim.new(0, 11),
        PaddingTop = UDim.new(0, 11),
    })
    local TextLabel = Create("TextLabel")
    local v6 = {
        Name = "ErrorTitle",
        TextSize = 25,
        BackgroundTransparency = 1,
        ZIndex = 8,
        TextColor3 = Constants.COLORS.WHITE,
        Size = UDim2.new(1, 0, 0, 28),
        Font = Enum.Font.SourceSansSemibold,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
    }
    v4[1] = v5
    v4[2] = TextLabel(v6)
    local v7 = Frame_2(v4)
    v4 = Create("Frame")({
        Name = "SplitLine",
        LayoutOrder = 2,
        BorderSizePixel = 0,
        ZIndex = 8,
        Size = UDim2.new(1, -2 * Constants.SIDE_PADDING, 0, Constants.SPLIT_LINE_THICKNESS),
        BackgroundColor3 = Constants.COLORS.PUMICE,
    })
    local Frame_4 = Create("Frame")
    local v8 = {
        Name = "MessageArea",
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 1, -Constants.ERROR_TITLE_FRAME_HEIGHT.Default - Constants.SPLIT_LINE_THICKNESS),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 8,
    }
    v6 = Create("UIPadding")({
        Name = "MessageAreaPadding",
        PaddingBottom = UDim.new(0, Constants.SIDE_PADDING),
        PaddingLeft = UDim.new(0, Constants.SIDE_PADDING),
        PaddingRight = UDim.new(0, Constants.SIDE_PADDING),
        PaddingTop = UDim.new(0, Constants.SIDE_PADDING),
    })
    local Frame_5 = Create("Frame")
    local v9 = {Name = "ErrorFrame", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ZIndex = 8}
    local v10 = Create("UIListLayout")({
        Name = "ErrorFrameLayout",
        Padding = UDim.new(0, Constants.LAYOUT_PADDING),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    })
    local v11 = Create("TextLabel")({
        Name = "ErrorMessage",
        LayoutOrder = 1,
        TextSize = 20,
        ZIndex = 8,
        BackgroundTransparency = 1,
        TextWrapped = true,
        Size = UDim2.new(1, 0, 1, -Constants.BUTTON_HEIGHT - Constants.LAYOUT_PADDING),
        TextColor3 = Constants.COLORS.PUMICE,
        Font = Enum.Font.SourceSans,
    })
    local Frame_6 = Create("Frame")
    local v12 = {
        Name = "ButtonArea",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, Constants.BUTTON_HEIGHT),
        ZIndex = 8,
        LayoutOrder = 2,
        SelectionGroup = true,
        SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
        SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
        SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
        Create("UIGridLayout")({
            Name = "ButtonLayout",
            CellPadding = UDim2.new(0, Constants.BUTTON_CELL_PADDING, 0, 0),
            CellSize = UDim2.new(1, 0, 0, Constants.BUTTON_HEIGHT),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }),
    }
    v9[1] = v10
    v9[2] = v11
    v9[3] = Frame_6(v12)
    v8[1] = v6
    v8[2] = Frame_5(v9)
    v1[1] = v2
    v1[2] = v3
    v1[3] = v7
    v1[4] = v4
    v1[5] = Frame_4(v8)

    return Frame(v1)
end

local u113 = {}

function u113.Default(a1, a2, a3) -- Line: 161; upvalues: Create (val), Constants (val)
    local ImageButton = Create("ImageButton")
    local v1 = {Name = a1 .. "Button", BackgroundTransparency = 1}
    local WHITE = a3 and Constants.COLORS.WHITE or Constants.COLORS.PUMICE
    v1.ImageColor3 = WHITE
    v1.AnchorPoint = Vector2.new(0.5, 0.5)
    v1.Size = UDim2.new(1, 0, 1, 0)
    local PRIMARY_BUTTON_TEXTURE = a3 and Constants.PRIMARY_BUTTON_TEXTURE
        or Constants.SECONDARY_BUTTON_TEXTURE
    v1.Image = PRIMARY_BUTTON_TEXTURE
    v1.ScaleType = Enum.ScaleType.Slice
    v1.SliceCenter = Rect.new(8, 8, 9, 9)
    v1.LayoutOrder = a2
    v1.ZIndex = 8
    local TextLabel = Create("TextLabel")
    local v2 = {
        Name = "ButtonText",
        BackgroundTransparency = 1,
        TextSize = 20,
        ZIndex = 8,
        Text = a1,
        Size = UDim2.new(1, 0, 1, 0),
    }
    local SLATE = a3 and Constants.COLORS.SLATE or Constants.COLORS.PUMICE
    v2.TextColor3 = SLATE
    v2.TextXAlignment = Enum.TextXAlignment.Center
    v2.TextYAlignment = Enum.TextYAlignment.Center
    v2.Font = Enum.Font.SourceSans
    v1[1] = TextLabel(v2)

    return ImageButton(v1)
end

local u115 = {}
u115.__index = u115

function u115.new(a1, a2)
    -- Line: 199
    -- upvalues: u115 (val), u111 (val), TweenService (val), u106 (val), VRService (val), UserInputService (val)
    -- upvalues: GuiService (val)
    local u5 = setmetatable(
        {},
        u115
    )
    local v1 = a1 and u111[a1]() or u111.Default()
    u5._frame = v1
    u5._isOpen = false
    u5._openAnimation = TweenService:Create(
        u5._frame.PromptScale,
        u106,
        {Scale = 1}
    )
    u5._closeAnimation = TweenService:Create(
        u5._frame.PromptScale,
        u106,
        {Scale = 0}
    )
    u5._buttonCount = 0
    u5._playAnimation = true
    u5._hideErrorCode = false
    u5._menuIsOpenKey = "ErrorPrompt"

    if a2 then
        if a2.PlayAnimation ~= nil then
            u5._playAnimation = a2.PlayAnimation
        end

        if a2.HideErrorCode ~= nil then
            u5._hideErrorCode = a2.HideErrorCode
        end

        if a2.MenuIsOpenKey ~= nil then
            u5._menuIsOpenKey = a2.MenuIsOpenKey
        end

        u5._frame.MessageArea.ErrorFrame.ErrorMessage.TextScaled = a2.MessageTextScaled or false
    end

    if not VRService.VREnabled and UserInputService.GamepadEnabled then
        (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
            -- Line: 232
            -- upvalues: u5 (val), GuiService (upval)
            if u5._isOpen and GuiService.SelectedCoreObject == nil then
                GuiService:Select(u5._frame.MessageArea.ErrorFrame.ButtonArea)
            end
        end)
    end

    return u5
end

local function sinkInput(a1, a2, a3) -- Line: 242
    return Enum.ContextActionResult.Sink
end

function u115:_open(a2, a3, a4)
    -- Line: 246
    -- upvalues: RobloxGui (val), MouseIconOverrideService (val), GuiService (val), VRService (val)
    -- upvalues: UserInputService (val), FFlagLuaSupportMicroGamepadPreferredInput (val), ContextActionService (val)
    -- upvalues: sinkInput (val)
    self:setErrorText(a2, a3, a4)
    self:_resizeHeight(RobloxGui.AbsoluteSize.Y)

    if not self._isOpen then
        MouseIconOverrideService.push("ErrorPromptOverride", Enum.OverrideMouseIconBehavior.ForceShow)
        GuiService:SetMenuIsOpen(true, self._menuIsOpenKey)

        self._frame.Visible = true
        self._isOpen = true

        if self._playAnimation then
            self._openAnimation:Play()
            self._openAnimation.Completed:wait()
        end

        self._frame.PromptScale.Scale = 1
    end

    if self._isOpen then
        if VRService.VREnabled
            or UserInputService.PreferredInput == Enum.PreferredInput.Gamepad
            or FFlagLuaSupportMicroGamepadPreferredInput
                and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad then
            GuiService:Select(self._frame.MessageArea.ErrorFrame.ButtonArea)
        end
    end

    ContextActionService:BindCoreAction("ErrorPromptAction", sinkInput, false, Enum.KeyCode.ButtonSelect, Enum.KeyCode.ButtonStart)
end

function u115:_close()
    -- Line: 278
    -- upvalues: MouseIconOverrideService (val), GuiService (val), ContextActionService (val)
    if self._isOpen then
        MouseIconOverrideService.pop("ErrorPromptOverride")
        GuiService:SetMenuIsOpen(false, self._menuIsOpenKey)

        self._isOpen = false

        if not self._playAnimation then
            self._frame.PromptScale.Scale = 0
        else
            self._closeAnimation:Play()
            self._closeAnimation.Completed:wait()
        end

        self._frame.Visible = false
        ContextActionService:UnbindCoreAction("ErrorPromptAction")
    end
end

function u115.setParent(a1, a2) -- Line: 294
    a1._frame.Parent = a2
end

function u115:setErrorText(a2, a3, a4)
    -- Line: 298
    -- upvalues: RunService (val), FFlag (val), u109 (val), GetFFlagDisplayChannelNameOnErrorPrompt (val)
    local ErrorMessage = self._frame.MessageArea.ErrorFrame.ErrorMessage
    local RobloxClientChannel = RunService:GetRobloxClientChannel()

    if self._hideErrorCode then
        ErrorMessage.Text = a2
        return
    end

    if not FFlag then
        if not a3 then
            ErrorMessage.Text = ("%s\n(Error Code: -1)"):format(a2)
            return
        end

        ErrorMessage.Text = ("%s\n(Error Code: %d)"):format(a2, a3.Value)

        return
    end

    local Value = -1

    if a3 then
        Value = a3.Value
    end

    local v1 = ("Error Code: %d"):format(Value)
    local u22 = {}
    u22.ERROR_CODE = tostring(Value)
    local u26 = "InGame.ConnectionError.Message.ErrorCode"
    local success, err = pcall(function() -- Line: 37; upvalues: u109 (upval), u26 (val), u22 (val)
        return u109:Format(u26, u22)
    end)
    local v2 = success and err or v1
    local v3 = nil

    if GetFFlagDisplayChannelNameOnErrorPrompt() and a4 and RobloxClientChannel then
        v3 = ("%s\n(%s, %s)"):format(
            a2,
            v2,
            u109:Format(
                "InGame.ConnectionError.Message.ChannelName",
                {CHANNEL_NAME = RobloxClientChannel}
            )
                or ("Channel: %s"):format(RobloxClientChannel)
        )
    end

    if not v3 then
        v3 = ("%s\n(%s)"):format(a2, v2)
    end

    ErrorMessage.Text = v3
end

function u115.setErrorTitle(a1, a2, a3) -- Line: 337; upvalues: u109 (val)
    if not a2 then
        return
    end

    local ErrorTitle = a1._frame.TitleFrame.ErrorTitle

    if not a3 then
        ErrorTitle.Text = a2
        return
    end

    local u6 = nil
    local success, err = pcall(function() -- Line: 37; upvalues: u109 (upval), a3 (val), u6 (val)
        return u109:Format(a3, u6)
    end)
    ErrorTitle.Text = success and err or a2
end

function u115.onErrorChanged(a1, a2, a3, a4) -- Line: 349
    if a2 == "" then
        a1:_close()
        return
    end

    if a2 ~= "" then
        a1:_open(a2, a3, a4)
    end
end

function u115:_relayout() -- Line: 358; upvalues: Constants (val)
    local ButtonArea = self._frame.MessageArea.ErrorFrame.ButtonArea

    if self._buttonCount == 0 then
        ButtonArea.Visible = false
        return
    end

    local v1 = (self._frame.Size.X.Offset
        - (self._buttonCount - 1) * Constants.BUTTON_CELL_PADDING
        - 2 * Constants.SIDE_PADDING)
        / self._buttonCount
    ButtonArea.Visible = true
    ButtonArea.ButtonLayout.CellSize = UDim2.new(0, v1, 0, Constants.BUTTON_HEIGHT)
end

function u115:clearButtons() -- Line: 370
    local ButtonArea = self._frame.MessageArea.ErrorFrame.ButtonArea

    if self._primaryShimmer then
        self._primaryShimmer = nil
    end

    for k, v in pairs((ButtonArea:GetChildren())) do
        if v.name ~= "ButtonLayout" then
            v:Destroy()
        end
    end
end

function u115.updateButtons(a1, a2, a3) -- Line: 403; upvalues: u109 (val), u113 (val), Shimmer (val)
    local Text, Text_2, err, success, v1

    if not a2 then
        a2 = {}
    end

    local v2 = if a3 then a3 else "Default"
    a1:clearButtons()

    local v3 = 0
    local v4 = a1

    for k, v in pairs(a2) do
        Text = v.Text

        if v.LocalizationKey then
            local LocalizationKey = v.LocalizationKey
            Text_2 = v.Text
            local u40 = nil
            success, err = pcall(function() -- Line: 37; upvalues: u109 (upval), LocalizationKey (val), u40 (val)
                return u109:Format(LocalizationKey, u40)
            end)
            Text = success and err or Text_2
        end

        v1 = u113[v2](Text, v.LayoutOrder, v.Primary)

        if v.Primary then
            v4._primaryShimmer = Shimmer.new(v1, "PrimaryButton")
        end

        v1.Parent = a1._frame.MessageArea.ErrorFrame.ButtonArea
        v1.Activated:connect(v.Callback)

        v3 = v3 + 1
    end

    if v4._buttonCount ~= v3 then
        v4._buttonCount = v3
        v4:_relayout()
    end
end

function u115.primaryShimmerPlay(a1) -- Line: 437
    if a1._primaryShimmer then
        a1._primaryShimmer:play()
    end
end

function u115.primaryShimmerStop(a1) -- Line: 443
    if a1._primaryShimmer then
        a1._primaryShimmer:stop()
    end
end

function u115.resizeWidthAndHeight(a1, a2, a3) -- Line: 449
    a1:_resizeWidth(a2)
    a1:_resizeHeight(a3)
    a1:_relayout()
end

function u115:_resizeWidth(a2) -- Line: 455; upvalues: Constants (val)
    local Offset = self._frame.Size.X.Offset
    local Default = a2 - 2 * Constants.SIDE_MARGIN

    if Constants.ERROR_PROMPT_MAX_WIDTH.Default < Default then
        if Offset == Constants.ERROR_PROMPT_MAX_WIDTH.Default then
            return
        end

        Default = Constants.ERROR_PROMPT_MAX_WIDTH.Default
    end

    if Default < Constants.ERROR_PROMPT_MIN_WIDTH.Default then
        if Offset == Constants.ERROR_PROMPT_MIN_WIDTH.Default then
            return
        end

        Default = Constants.ERROR_PROMPT_MIN_WIDTH.Default
    end

    self._frame.Size = UDim2.new(0, Default, 0, self._frame.Size.Y.Offset)
end

function u115:_resizeHeight(a2) -- Line: 478; upvalues: Constants (val), TextService (val)
    local ErrorMessage = self._frame.MessageArea.ErrorFrame.ErrorMessage
    local v1 = math.max(math.min(Constants.ERROR_TITLE_FRAME_HEIGHT.Default + (TextService:GetTextSize(ErrorMessage.Text, ErrorMessage.TextSize, ErrorMessage.Font, (Vector2.new(self._frame.Size.X.Offset - 2 * Constants.SIDE_PADDING, 1000)))).Y + Constants.SPLIT_LINE_THICKNESS + Constants.BUTTON_HEIGHT + Constants.LAYOUT_PADDING + 2 * Constants.SIDE_PADDING + 1, a2 - 2 * Constants.VERTICAL_MARGIN), Constants.ERROR_PROMPT_MIN_HEIGHT.Default)
    self._frame.Size = UDim2.new(0, self._frame.Size.X.Offset, 0, v1)
end

return u115