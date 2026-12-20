-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreGuiCommon.CoreGuiCommon.Components.InExperienceUiSelector
-- Decompile time: 5.44 ms

local GamepadService = game:GetService("GamepadService")
local GuiService = game:GetService("GuiService")
local CoreGuiCommon = script:FindFirstAncestor("CoreGuiCommon")
local Parent = CoreGuiCommon.Parent
local Chrome = require(Parent.Chrome)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = Localization.Hooks.useLocalization
local FocusOnChrome = Chrome.FocusUtils.FocusOnChrome
local FFlagUseSelectModeToggleLabel = require(CoreGuiCommon.Flags).FFlagUseSelectModeToggleLabel
local GetUiSelectorSignalStore = (require(CoreGuiCommon.Stores)).GetUiSelectorSignalStore
local BaseMenu = Foundation.UNSTABLE.BaseMenu
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 29
    -- upvalues: SignalsReact (val), GetUiSelectorSignalStore (val), React (val), useLocalization (val)
    -- upvalues: FFlagUseSelectModeToggleLabel (val), GuiService (val), FocusOnChrome (val), GamepadService (val)
    -- upvalues: Foundation (val), BaseMenu (val), InputSize (val)
    -- types: a1: table
    local u4 = SignalsReact.useSignalState(GetUiSelectorSignalStore)
    local u8 = SignalsReact.useSignalState(u4.getVisibility)
    local v1 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u25 = useLocalization({
        robloxMenu = "CoreScripts.InGameMenu.Controls.RobloxMenu",
        uiNavToggle = if not FFlagUseSelectModeToggleLabel then
            "CoreScripts.InGameMenu.GameSettings.UINavToggle"
        else
            "Feature.Accessibility.Menu.SelectModeToggle",
    })
    local v2 = {u8}

    React.useEffect(
        function() -- Line: 41; upvalues: u8 (val), u16 (val), GuiService (upval)
            if u8 and u16.current then
                GuiService.SelectedCoreObject = u16.current
                return
            end

            if not u8 then
                GuiService.SelectedCoreObject = nil
            end
        end,
        v2
    )

    v2 = {u4, u25}
    local v3 = React.useMemo(
        function()
            -- Line: 49
            -- upvalues: u25 (val), u16 (val), u4 (val), FocusOnChrome (upval), GuiService (upval)
            -- upvalues: GamepadService (upval)
            return {
                {
                    id = "RobloxMenu",
                    text = u25.robloxMenu,
                    ref = u16,
                    onActivated = function() -- Line: 55; upvalues: u4 (upval), FocusOnChrome (upval)
                        u4.setVisibility(false)
                        FocusOnChrome()
                    end,
                },
                {
                    id = "UiNavigationMode",
                    text = u25.uiNavToggle,
                    onActivated = function() -- Line: 63; upvalues: u4 (upval), GuiService (upval), GamepadService (upval)
                        u4.setVisibility(false)

                        GuiService.SelectedCoreObject = nil
                        pcall(function() -- Line: 66; upvalues: GamepadService (upval)
                            GamepadService:AutoSelectGui()
                        end)
                    end,
                },
            }
        end,
        v2
    )

    if u8 then
        return (React.createElement(
            Foundation.View,
            {
                tag = "position-center-center anchor-center-center auto-xy radius-medium bg-surface-200",
                testId = "in-experience-ui-selector",
                ref = v1,
                selectionGroup = {
                    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                },
            },
            {
                Menu = React.createElement(
                    BaseMenu.Root,
                    {
                        items = v3,
                        size = InputSize.Medium,
                        radius = Foundation.Enums.Radius.Medium,
                    }
                ),
            }
        ))
    end

    return nil
end