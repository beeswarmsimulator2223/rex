-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.Common.DeleteWarningModal
-- Decompile time: 6.35 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local Checkbox = (require(Parent.Foundation)).Checkbox
local DeleteWarningModalClosed = require(Parent_2.Actions.DeleteWarningModalClosed)
local recordDeleteWarningModalOptOut = require(Parent_2.Utils.recordDeleteWarningModalOptOut)
local useCallback = React.useCallback
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useLocalization = Localization.Hooks.useLocalization
local useScreenSize = RobloxAppHooks.useScreenSize
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useState = React.useState
local useStyle = UIBlox.Core.Style.useStyle
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert

return function(a1)
    -- Line: 37
    -- upvalues: useScreenSize (val), useStyle (val), useAnalytics (val), useDispatch (val), useLocalization (val)
    -- upvalues: useSelector (val), Constants (val), useState (val), useEffect (val), useCallback (val)
    -- upvalues: DeleteWarningModalClosed (val), EventNames (val), recordDeleteWarningModalOptOut (val), React (val)
    -- upvalues: InteractiveAlert (val), ButtonType (val), Checkbox (val)
    -- types: a1: table
    local v1 = useScreenSize()
    local v2 = useStyle()
    local u6 = useAnalytics()
    local u8 = useDispatch()
    local u11 = useLocalization({
        alertBody = "Feature.Captures.Label.DeleteCaptureInfo",
        alertBodyPlural = "Feature.Captures.Label.DeleteCapturesWarning",
        alertTitle = "Feature.Captures.Title.DeleteCaptureWarning",
        alertTitlePlural = "Feature.Captures.Title.DeleteMultipleCapturesWarning",
        cancelCTA = "Feature.Captures.Action.DeleteCaptureWarningCancel",
        deleteCTA = "Feature.Captures.Action.DeleteCaptureWarningConfirm",
        optOutText = "Feature.Captures.Label.DeleteCaptureWarningOptOut",
    })
    local Theme = v2.Theme
    local u15 = useSelector(function(a1) -- Line: 56; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Carousel.IsDeleteWarningModalOpen
    end)
    local v3 = useSelector(function(a1) -- Line: 60; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].CaptureManager.SelectedCaptures
    end)
    local u21, u22 = useState(false)
    local v4 = {u15, u22}

    useEffect(
        function() -- Line: 66; upvalues: u15 (val), u22 (val)
            if u15 then
                u22(false)
            end
        end,
        v4
    )

    local v5 = useCallback(
        function() -- Line: 72; upvalues: u8 (val), DeleteWarningModalClosed (upval), u6 (val), EventNames (upval)
            u8(DeleteWarningModalClosed())
            u6.fireEvent(EventNames.CapturesDeleteWarningModalCancelPressed)
        end,
        {}
    )
    local v6 = {u6, u21, a1.deleteItem}
    local v7 = useCallback(
        function()
            -- Line: 77
            -- upvalues: a1 (val), u21 (val), recordDeleteWarningModalOptOut (upval), u6 (val), EventNames (upval)
            -- upvalues: u8 (val), DeleteWarningModalClosed (upval)
            a1.deleteItem()

            if u21 then
                recordDeleteWarningModalOptOut(u6)
            end

            u6.fireEvent(EventNames.CapturesDeleteWarningModalDeletePressed)
            u8(DeleteWarningModalClosed())
        end,
        v6
    )
    local createElement = React.createElement
    local v8 = {
        Active = true,
        AutoButtonColor = false,
        BackgroundColor3 = Theme.Overlay.Color,
        BackgroundTransparency = Theme.Overlay.Transparency,
        Size = UDim2.fromScale(1, 1),
        Visible = u15,
        ZIndex = a1.zIndex,
    }
    local v9 = {}
    local createElement_2 = React.createElement
    local v10 = {isMiddleContentFocusable = false}
    local alertBodyPlural = if not (#v3 > 1) then u11.alertBody else u11.alertBodyPlural
    v10.bodyText = alertBodyPlural
    v10.buttonStackInfo = {
        buttons = {
            {
                buttonType = ButtonType.Secondary,
                props = {onActivated = v5, text = u11.cancelCTA},
            },
            {
                buttonType = ButtonType.PrimarySystem,
                props = {onActivated = v7, text = u11.deleteCTA},
            },
        },
    }

    function v10.middleContent()
        -- Line: 118
        -- upvalues: React (upval), Checkbox (upval), u11 (val), u21 (val), u22 (val)
        return React.createElement(
            Checkbox,
            {
                isDisabled = false,
                label = u11.optOutText,
                isChecked = u21,
                onActivated = function() -- Line: 123; upvalues: u22 (upval), u21 (upval)
                    u22(not u21)
                end,
            }
        )
    end

    v10.position = UDim2.fromScale(0.5, 0.5)
    v10.screenSize = v1
    local alertTitlePlural = if not (#v3 > 1) then u11.alertTitle else u11.alertTitlePlural
    v10.title = alertTitlePlural
    v9.Alert = createElement_2(InteractiveAlert, v10)

    return createElement("TextButton", v8, v9)
end