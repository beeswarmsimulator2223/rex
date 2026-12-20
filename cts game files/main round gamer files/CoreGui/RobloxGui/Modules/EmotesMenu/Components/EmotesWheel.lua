-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Components.EmotesWheel
-- Decompile time: 8.78 ms

local ContextActionService = game:GetService("ContextActionService")
local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")
local GamepadService = game:GetService("GamepadService")
local VRService = game:GetService("VRService")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local MouseIconOverrideService = require(CorePackages.Workspace.Packages.CoreScriptsCommon).MouseIconOverrideService
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Actions = Parent.Actions
local Thunks = Parent.Thunks
local Utility = Parent.Utility
local Constants = require(Parent.Constants)
local GetSegmentFromPosition = require(Utility.GetSegmentFromPosition)
local EmotesButtons = require(Parent_2.EmotesButtons)
local SlotNumbers = require(Parent_2.SlotNumbers)
local WheelBackground = require(Parent_2.WheelBackground)
local FocusSegment = require(Actions.FocusSegment)
local HideMenu = require(Actions.HideMenu)
local PlayEmote = require(Thunks.PlayEmote)
local Value = Enum.ContextActionPriority.High.Value
local v1 = Roact.PureComponent:extend("EmotesWheel")

local function getRandomAssetId(a1) -- Line: 36
    if #a1 == 0 then
        return
    end

    return a1[math.random(1, #a1)]
end

function v1:bindActions()
    -- Line: 45
    -- upvalues: Constants (val), GetSegmentFromPosition (val), ContextActionService (val), Value (val)
    if self.actionsBound then
        return
    end

    local EmoteSelectionAction = Constants.EmoteSelectionAction
    local SelectionThumbstick = Constants.SelectionThumbstick

    ContextActionService:BindActionAtPriority(
        EmoteSelectionAction,
        function(a1, a2, a3) -- Line: 50; upvalues: Constants (upval), GetSegmentFromPosition (upval), self (val)
            local v1 = Vector2.new(a3.Position.X, a3.Position.Y)

            if v1.Magnitude < Constants.ThumbstickThreshold then
                return
            end

            local v2 = GetSegmentFromPosition(v1)

            if v2 == self.props.emotesWheel.focusedSegmentIndex then
                return
            end

            if self.props.emotesPage.currentEmotes[v2] then
                self.props.focusSegment(v2)
                return
            end

            self.props.focusSegment(0)
        end,
        false,
        Value,
        SelectionThumbstick
    )

    local PlaySelectedAction = Constants.PlaySelectedAction
    local PlayEmoteButton = Constants.PlayEmoteButton

    ContextActionService:BindActionAtPriority(
        PlaySelectedAction,
        function(a1, a2, a3) -- Line: 78; upvalues: self (val)
            if a2 == Enum.UserInputState.Begin then
                local focusedSegmentIndex = self.props.emotesWheel.focusedSegmentIndex
                local v1 = self.props.emotesPage.currentEmotes[focusedSegmentIndex]

                if not v1 then
                    return
                end

                local v2 = self.props.emotesPage.emotesInfo[v1]

                if not v2 then
                    return
                end

                self.props.playEmote(v1, focusedSegmentIndex, if #v2 ~= 0 then v2[math.random(1, #v2)] else nil)
            end
        end,
        false,
        Value,
        PlayEmoteButton
    )

    local v1 = {
        Constants.EmoteMenuCloseKey,
        Constants.EmoteMenuCloseButton,
        Constants.EmoteMenuCloseButtonSecondary,
    }
    local CloseMenuAction = Constants.CloseMenuAction
    local v2 = unpack(v1)

    ContextActionService:BindActionAtPriority(
        CloseMenuAction,
        function(a1, a2, a3) -- Line: 106; upvalues: self (val)
            if a2 == Enum.UserInputState.Begin then
                self.props.hideMenu()
            end
        end,
        false,
        Value,
        v2
    )

    local LeaveMenuDontSinkInputAction = Constants.LeaveMenuDontSinkInputAction
    local LeaveMenuNoSinkInputs = Constants.LeaveMenuNoSinkInputs
    local v3 = unpack(LeaveMenuNoSinkInputs)

    ContextActionService:BindActionAtPriority(
        LeaveMenuDontSinkInputAction,
        function(a1, a2, a3) -- Line: 126; upvalues: self (val)
            if a2 == Enum.UserInputState.Begin then
                self.props.hideMenu()
            end

            return Enum.ContextActionResult.Pass
        end,
        false,
        Value,
        v3
    )

    local ActivateEmoteSlotAction = Constants.ActivateEmoteSlotAction
    local EmoteSlotKeys = Constants.EmoteSlotKeys
    local v4 = unpack(EmoteSlotKeys)

    ContextActionService:BindActionAtPriority(
        ActivateEmoteSlotAction,
        function(a1, a2, a3) -- Line: 141; upvalues: Constants (upval), self (val)
            if a2 ~= Enum.UserInputState.Begin then
                return
            end

            local v1 = nil

            for i, v in ipairs(Constants.EmoteSlotKeys) do
                if v == a3.KeyCode then
                    v1 = i
                    break
                end
            end

            if not v1 then
                return
            end

            local v2 = self.props.emotesPage.currentEmotes[v1]

            if not v2 then
                return
            end

            local v3 = self.props.emotesPage.emotesInfo[v2]

            if not v3 then
                return
            end

            self.props.playEmote(v2, v1, if #v3 ~= 0 then v3[math.random(1, #v3)] else nil)
        end,
        false,
        Value,
        v4
    )

    local VirtualCursorSinkAction = Constants.VirtualCursorSinkAction
    local ButtonSelect = Enum.KeyCode.ButtonSelect

    ContextActionService:BindCoreActionAtPriority(
        VirtualCursorSinkAction,
        function(a1, a2, a3) -- Line: 182
            return Enum.ContextActionResult.Sink
        end,
        false,
        Value,
        ButtonSelect
    )

    self.actionsBound = true
end

function v1:unbindActions() -- Line: 196; upvalues: ContextActionService (val), Constants (val)
    if self.actionsBound then
        ContextActionService:UnbindAction(Constants.CloseMenuAction)
        ContextActionService:UnbindAction(Constants.EmoteSelectionAction)
        ContextActionService:UnbindAction(Constants.PlaySelectedAction)
        ContextActionService:UnbindAction(Constants.LeaveMenuDontSinkInputAction)
        ContextActionService:UnbindAction(Constants.ActivateEmoteSlotAction)
        ContextActionService:UnbindCoreAction(Constants.VirtualCursorSinkAction)

        self.actionsBound = false
    end
end

function v1:addCursorOverride()
    -- Line: 209
    -- upvalues: VRService (val), MouseIconOverrideService (val), Constants (val), GamepadService (val)
    if VRService.VREnabled then
        return
    end

    if self.isUsingGamepad and not self.isCursorHidden then
        MouseIconOverrideService.push(Constants.CursorOverrideName, Enum.OverrideMouseIconBehavior.ForceHide)

        GamepadService.GamepadCursorEnabled = false
        self.isCursorHidden = true
    end
end

function v1:removeCursorOverride() -- Line: 222; upvalues: MouseIconOverrideService (val), Constants (val)
    if self.isCursorHidden then
        MouseIconOverrideService.pop(Constants.CursorOverrideName)

        self.isCursorHidden = false
    end
end

function v1:connectListeners() -- Line: 230; upvalues: UserInputService (val), Constants (val)
    self.inputTypeChangedListener = UserInputService.LastInputTypeChanged:Connect(function(a1)
        -- Line: 231
        -- upvalues: Constants (upval), self (val)
        if not Constants.GamepadInputTypes[a1] then
            self.isUsingGamepad = false
            self:removeCursorOverride()

            return
        end

        self.isUsingGamepad = true

        if not self.props.displayOptions.menuVisible then
            return
        end

        self:addCursorOverride()
    end)
end

function v1:disconnectListeners() -- Line: 246
    self.inputTypeChangedListener:Disconnect()
end

function v1.didUpdate(a1) -- Line: 250
    if a1.props.displayOptions.menuVisible then
        a1:bindActions()
        a1:addCursorOverride()

        return
    end

    a1:unbindActions()
    a1:removeCursorOverride()
end

function v1.didMount(a1) -- Line: 262
    if a1.props.displayOptions.menuVisible then
        a1:bindActions()
    end

    a1:connectListeners()
end

function v1.willUnmount(a1) -- Line: 270
    a1:unbindActions()
    a1:disconnectListeners()
end

function v1.render(a1)
    -- Line: 276
    -- upvalues: Roact (val), WheelBackground (val), EmotesButtons (val), SlotNumbers (val)
    return Roact.createElement(
        "Frame",
        {
            Active = true,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0),
            Visible = a1.props.displayOptions.menuVisible,
        },
        {
            MouseUnlock = Roact.createElement(
                "TextButton",
                {Modal = true, Text = "", Transparency = 1, Size = UDim2.new(0, 0, 0, 0)}
            ),
            Back = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 1, Size = UDim2.new(1, 0, 1, 0)},
                {Background = Roact.createElement(WheelBackground)}
            ),
            Front = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, ZIndex = 2, Size = UDim2.new(1, 0, 1, 0)},
                {
                    EmotesButtons = Roact.createElement(EmotesButtons),
                    SlotNumbers = Roact.createElement(SlotNumbers),
                }
            ),
        }
    )
end

return RoactRodux.connect(
    function(a1) -- Line: 309
        return {
            displayOptions = a1.displayOptions,
            emotesWheel = a1.emotesWheel,
            emotesPage = a1.emotesPage,
        }
    end,
    function(a1) -- Line: 317; upvalues: PlayEmote (val), FocusSegment (val), HideMenu (val)
        return {
            playEmote = function(a1_2, a2, a3) -- Line: 319; upvalues: a1 (val), PlayEmote (upval)
                return a1(PlayEmote(a1_2, a2, a3))
            end,
            focusSegment = function(a1_2) -- Line: 323; upvalues: a1 (val), FocusSegment (upval)
                return a1(FocusSegment(a1_2))
            end,
            hideMenu = function() -- Line: 327; upvalues: a1 (val), HideMenu (upval)
                return a1(HideMenu())
            end,
        }
    end
)(v1)