-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.useBindCaptureShortcut
-- Decompile time: 4.64 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local ContextActionService = game:GetService("ContextActionService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SocialStopwatch = require(Parent.SocialStopwatch)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local getCaptureShortcutSetupKeys = require(Parent_2.Utils.getCaptureShortcutSetupKeys)
local TakeCapture = require(Parent_2.Thunks.TakeCapture)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useKeyboardEnabled = require(Parent_2.Hooks.useKeyboardEnabled)
local usePlayShutterSound = require(Parent_2.Hooks.usePlayShutterSound)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector

local function v1() -- Line: 25; upvalues: getCaptureShortcutSetupKeys (val), UserInputService (val)
    for i, j in (getCaptureShortcutSetupKeys()) do
        if UserInputService:IsKeyDown(j) then
            return true
        end
    end

    return false
end

return function()
    -- Line: 35
    -- upvalues: useAnalytics (val), useDispatch (val), useSelector (val), Constants (val), usePlayShutterSound (val)
    -- upvalues: useKeyboardEnabled (val), useEffect (val), SocialStopwatch (val), EventNames (val), TakeCapture (val)
    -- upvalues: ContextActionService (val), getCaptureShortcutSetupKeys (val), UserInputService (val)
    local u1 = useAnalytics()
    local u3 = useDispatch()
    local v1 = useSelector(function(a1) -- Line: 39; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsActive
    end)
    local u9 = useSelector(function(a1) -- Line: 43; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsCapturesCoreGuiEnabled
    end)
    local u11 = usePlayShutterSound()
    local u13 = useKeyboardEnabled()
    local v2 = {v1, u9, u13}

    useEffect(
        function()
            -- Line: 50
            -- upvalues: u13 (val), u9 (val), u11 (val), SocialStopwatch (upval), u1 (val), EventNames (upval), u3 (val)
            -- upvalues: TakeCapture (upval), ContextActionService (upval), getCaptureShortcutSetupKeys (upval)
            -- upvalues: UserInputService (upval)
            if not u13 or not u9 then
                return
            end

            local function u2()
                -- Line: 59
                -- upvalues: u11 (upval), SocialStopwatch (upval), u1 (upval), EventNames (upval), u3 (upval)
                -- upvalues: TakeCapture (upval)
                u11()

                if not SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CaptureTaken) then
                    SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CaptureTaken)
                end

                u1.fireEvent(EventNames.CapturesEntrypointActivated)
                u1.fireEvent(EventNames.CapturesDesktopHotkeyCaptureTriggered)
                u3(TakeCapture())
            end

            local v1 = ContextActionService
            local One = Enum.KeyCode.One

            v1:BindCoreAction(
                "CaptureShortcutAction",
                function(a1, a2)
                    -- Line: 70
                    -- upvalues: getCaptureShortcutSetupKeys (upval), UserInputService (upval), u2 (val)
                    if a2 == Enum.UserInputState.Begin then
                        for i, j in (getCaptureShortcutSetupKeys()) do
                            if UserInputService:IsKeyDown(j) then
                                if false then
                                    return Enum.ContextActionResult.Pass
                                end

                                u2()

                                return Enum.ContextActionResult.Sink
                            end
                        end

                        if false then
                            u2()
                            return Enum.ContextActionResult.Sink
                        end
                    end

                    return Enum.ContextActionResult.Pass
                end,
                false,
                One
            )

            return function() -- Line: 79; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("CaptureShortcutAction")
            end
        end,
        v2
    )
end