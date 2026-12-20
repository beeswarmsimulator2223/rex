-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Constants
-- Decompile time: 3.05 ms

local CorePackages = game:GetService("CorePackages")
local enumerate = require(CorePackages.Packages.enumerate)
local Layouts = script.Parent.Layouts
local Small = require(Layouts.Small)
local Large = require(Layouts.Large)
local TenFoot = require(Layouts.TenFoot)
local v1 = {
    EmotesPerPage = 8,
    ErrorDisplayTimeSeconds = 5,
    FallbackLocale = "en-us",
    LocalizationKeys = {
        SelectAnEmote = "InGame.EmotesMenu.SelectAnEmote",
        NoEmotesEquipped = "InGame.EmotesMenu.NoEmotesEquipped",
        EmotesDisabled = "InGame.EmotesMenu.EmotesDisabled",
        VisitShopToGetEmotes = "InGame.EmotesMenu.VisitShopToGetEmotes",
        ErrorMessages = {
            NotSupported = "InGame.EmotesMenu.ErrorMessageNotSupported",
            R15Only = "InGame.EmotesMenu.ErrorMessageR15Only",
            SwitchToR15 = "InGame.EmotesMenu.ErrorMessageSwitchToR15",
            NoMatchingEmote = "InGame.EmotesMenu.ErrorMessageNoMatchingEmote",
            TemporarilyUnavailable = "InGame.EmotesMenu.ErrorMessageTemporarilyUnavailable",
            AnimationPlaying = "InGame.EmotesMenu.ErrorMessageAnimationPlaying",
        },
    },
    ErrorTypes = {
        NotSupported = "NotSupported",
        R15Only = "R15Only",
        SwitchToR15 = "SwitchToR15",
        NoMatchingEmote = "NoMatchingEmote",
        TemporarilyUnavailable = "TemporarilyUnavailable",
        AnimationPlaying = "AnimationPlaying",
    },
    EmotesImage = "rbxthumb://type=Asset&id=%d&w=420&h=420",
    EmotesMenuZIndex = 50,
    ErrorFrameBorderSize = 0,
    ErrorFrameBackgroundTransparency = 0.3,
    WheelBackgroundTransparency = 0.4,
    TextPadding = 10,
    SegmentsStartRotation = -90,
    InnerCircleSizeRatio = 0.45,
    SlotNumberSize = 0.1,
    ImageOutsidePadding = 0.025,
    GradientTransparency = 0.5,
    CursorOverrideName = "EmotesMenuCursorOverride",
    GamepadInputTypes = {
        [Enum.UserInputType.Gamepad1] = true,
        [Enum.UserInputType.Gamepad2] = true,
        [Enum.UserInputType.Gamepad3] = true,
        [Enum.UserInputType.Gamepad4] = true,
        [Enum.UserInputType.Gamepad5] = true,
        [Enum.UserInputType.Gamepad6] = true,
        [Enum.UserInputType.Gamepad7] = true,
        [Enum.UserInputType.Gamepad8] = true,
    },
    LeaveMenuNoSinkInputs = {
        Enum.KeyCode.W,
        Enum.KeyCode.A,
        Enum.KeyCode.S,
        Enum.KeyCode.D,
        Enum.KeyCode.Up,
        Enum.KeyCode.Left,
        Enum.KeyCode.Down,
        Enum.KeyCode.Right,
        Enum.KeyCode.Space,
        Enum.KeyCode.Tab,
        Enum.KeyCode.Slash,
        Enum.KeyCode.Backquote,
    },
    EmoteSlotKeys = {
        Enum.KeyCode.One,
        Enum.KeyCode.Two,
        Enum.KeyCode.Three,
        Enum.KeyCode.Four,
        Enum.KeyCode.Five,
        Enum.KeyCode.Six,
        Enum.KeyCode.Seven,
        Enum.KeyCode.Eight,
    },
    EmoteMenuOpenKey = Enum.KeyCode.Period,
    EmoteMenuOpenButton = Enum.KeyCode.DPadDown,
    EmoteMenuCloseKey = Enum.KeyCode.Escape,
    EmoteMenuCloseButton = Enum.KeyCode.ButtonB,
    EmoteMenuCloseButtonSecondary = Enum.KeyCode.ButtonStart,
    EmoteMenuNavUpButton = Enum.KeyCode.DPadUp,
    EmoteMenuNavDownButton = Enum.KeyCode.DPadDown,
    EmoteMenuPlayEmoteButton = Enum.KeyCode.DPadRight,
    SelectionThumbstick = Enum.KeyCode.Thumbstick1,
    ThumbstickThreshold = 0.8,
    PlayEmoteButton = Enum.KeyCode.ButtonA,
    ToggleMenuAction = "EmotesMenuToggleAction",
    CloseMenuAction = "EmotesMenuCloseAction",
    OpenMenuAction = "EmotesMenuOpenAction",
    EmoteSelectionAction = "EmotesMenuSelectionAction",
    ActivateEmoteSlotAction = "EmotesMenuActivateEmoteSlotAction",
    PlaySelectedAction = "EmotesMenuPlaySelectedAction",
    LeaveMenuDontSinkInputAction = "EmotesMenuLeaveMenuDontSinkInputAction",
    ShiftFocusUpAction = "EmotesMenuShiftFocusUpAction",
    ShiftFocusDownAction = "EmotesMenuShiftFocusDownAction",
    VirtualCursorSinkAction = "EmotesMenuVirtualCursorSinkAction",
    ScreenAvailable = UDim2.new(0.9, 0, 0.75, 0),
    SmallScreenMaxSize = Vector2.new(700, 500),
    Layout = {Small = 0, Large = 1, TenFoot = 2},
    Colors = {White = Color3.new(1, 1, 1), Black = Color3.new(0, 0, 0)},
    OffScreen = enumerate(
        "OffScreen",
        {"Top", "Bottom"}
    ),
}
v1.Layouts = {
    [v1.Layout.Small] = Small,
    [v1.Layout.Large] = Large,
    [v1.Layout.TenFoot] = TenFoot,
}

local function makeTableConstant(a1, a2) -- Line: 168
    local v1 = {
        __newindex = function() -- Line: 170
        end,
        __index = function(a1_2, a2) -- Line: 172; upvalues: a1 (val)
            error(a1 .. " table has no index: " .. tostring(a2), 2)
        end,
    }
    setmetatable(a2, v1)
end

for k, v in pairs({
    Constants = v1,
    ["Constants.Colors"] = v1.Colors,
    ["Constants.Layout"] = v1.Layout,
    ["Constants.LeaveMenuNoSinkInputs"] = v1.LeaveMenuNoSinkInputs,
    ["Constants.LocalizationKeys"] = v1.LocalizationKeys,
    ["Constants.LocalizationKeys.ErrorMessages"] = v1.LocalizationKeys.ErrorMessages,
    ["Constants.Layouts"] = v1.Layouts,
    ["Constants.Layouts.Small"] = v1.Layouts[v1.Layout.Small],
    ["Constants.Layouts.Large"] = v1.Layouts[v1.Layout.Large],
    ["Constants.Layouts.TenFoot"] = v1.Layouts[v1.Layout.TenFoot],
}) do
    makeTableConstant(k, v)
end

return v1