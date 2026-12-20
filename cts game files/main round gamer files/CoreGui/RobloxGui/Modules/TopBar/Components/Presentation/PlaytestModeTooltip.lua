-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.PlaytestModeTooltip
-- Decompile time: 8.44 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local React = require(CorePackages.Packages.React)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local Foundation = require(CorePackages.Packages.Foundation)
local LinkingProtocol = require(CorePackages.Workspace.Packages.LinkingProtocol).LinkingProtocol
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local BuildModeLaunch = require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local GetPlaytestModeStore = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon.GetPlaytestModeStore)
local ObservableValue = require(RobloxGui.Modules.Chrome.ChromeShared.Service.ChromeUtils).ObservableValue
local useIsPlaytestMode = require(RobloxGui.Modules.Chrome.ChromeShared.Hooks.useIsPlaytestMode)
local useObservableValue = require(RobloxGui.Modules.Chrome.ChromeShared.Hooks.useObservableValue)
local EducationalTooltip = Foundation.EducationalTooltip
local OverlayProvider = Foundation.OverlayProvider
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local ButtonVariant = Foundation.Enums.ButtonVariant
local FFlagEnableConsoleExpControls = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableConsoleExpControls
local v1 = (require(CorePackages.Workspace.Packages.Chrome)).Enabled()
local GamepadConnector = if not FFlagEnableConsoleExpControls then
    nil
else
    if not v1 then nil else require(script.Parent.Parent.GamepadConnector)
local u112 = game:DefineFastFlag("PlaytestModeTooltipExcludeBuildMode", false)
local FFlagPlaytestModeTooltipOncePerWeek = require(CorePackages.Workspace.Packages.SharedFlags).FFlagPlaytestModeTooltipOncePerWeek
local FFlagPlaytestModeTooltipOnlyPrivateTesters = require(CorePackages.Workspace.Packages.SharedFlags).FFlagPlaytestModeTooltipOnlyPrivateTesters
local u132 = game:DefineFastString("PlaytestModeTooltipLearnMoreUrl", "https://about.roblox.com/community-standards")
local u138 = game:DefineFastInt("PlaytestModeTooltipDisplayOrder", -1)
local u139 = false
local u140 = false
local u145 = ObservableValue.new(false)

local function getCanShow(a1, a2, a3, a4)
    -- Line: 51
    -- upvalues: FFlagPlaytestModeTooltipOncePerWeek (val), FFlagPlaytestModeTooltipOnlyPrivateTesters (val), u112 (val)
    -- upvalues: BuildModeLaunch (val), u140 (ref), GetPlaytestModeStore (val), u139 (ref)
    -- types: a2: boolean?, a3: boolean, a4: boolean?
    local v1, v2, v3

    if FFlagPlaytestModeTooltipOncePerWeek and not a3 then
        return false
    end

    if FFlagPlaytestModeTooltipOnlyPrivateTesters and a4 ~= true then
        return false
    end

    if u112 and BuildModeLaunch:hasBuildMode() then
        return false
    end

    if not FFlagPlaytestModeTooltipOncePerWeek then
        if u139 then
            return false
        end

        v1, v2 = a1, a2
        v3 = false

        if v1 ~= nil then
            v3 = false

            if v1.current ~= nil then
                v3 = v2 ~= false
            end
        end

        return v3
    end

    if not u140 then
        if not GetPlaytestModeStore(false).getHasTooltipCooldownExpired() then
            return false
        end
    end

    v1, v2 = a1, a2
    v3 = false

    if v1 ~= nil then
        v3 = false

        if v1.current ~= nil then
            v3 = v2 ~= false
        end
    end

    return v3
end

return (React.memo(function(a1)
    -- Line: 80
    -- upvalues: useLocalization (val), FFlagPlaytestModeTooltipOnlyPrivateTesters (val), useIsPlaytestMode (val)
    -- upvalues: SignalsReact (val), GetPlaytestModeStore (val), useObservableValue (val), GamepadConnector (val)
    -- upvalues: u145 (val), React (val), getCanShow (val), FFlagPlaytestModeTooltipOncePerWeek (val), u140 (ref)
    -- upvalues: u139 (ref), LinkingProtocol (val), u132 (val), SettingsShowSignal (val), OverlayProvider (val)
    -- upvalues: u138 (val), EducationalTooltip (val), PopoverSide (val), PopoverAlign (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useLocalization(
        if not FFlagPlaytestModeTooltipOnlyPrivateTesters then
            {
                title = "CoreScripts.FTUX.Heading.ReadyToPlaytest",
                text = "CoreScripts.FTUX.Description.WhiteMenuPlaytestMode",
                continueText = "CommonUI.Features.Action.Continue",
                learnMoreText = "CommonUI.Features.Action.LearnMore",
            }
        else
            {
                title = "CoreScripts.FTUX.Heading.YouAreAnEarlyTester",
                text = "CoreScripts.FTUX.Description.WhiteMenuPreviewing",
                continueText = "CommonUI.Features.Action.OK",
                learnMoreText = "CommonUI.Features.Action.ViewDetails",
            }
    )
    local u9 = useIsPlaytestMode()
    local u19 = nil

    if FFlagPlaytestModeTooltipOnlyPrivateTesters then
        u19 = SignalsReact.useSignalState(GetPlaytestModeStore(false).getIsPrivatePlaytester)
    end

    local u29 = useObservableValue(if GamepadConnector ~= nil then GamepadConnector:getShowTopBar() else u145)
    local u45, u46 = React.useState((getCanShow(a1.anchorRef, u29, u9, u19)))

    if FFlagPlaytestModeTooltipOncePerWeek then
        local v2 = {u45}
        React.useEffect(
            function() -- Line: 113; upvalues: u45 (val), u140 (upval), GetPlaytestModeStore (upval)
                if u45 and not u140 then
                    u140 = true
                    GetPlaytestModeStore(false).markTooltipSeen()
                end
            end,
            v2
        )
    end

    local u59 = React.useCallback(
        function()
            -- Line: 121
            -- upvalues: FFlagPlaytestModeTooltipOncePerWeek (upval), u140 (upval), u139 (upval), u46 (val)
            if not FFlagPlaytestModeTooltipOncePerWeek then
                u139 = true
            else
                u140 = false
            end

            u46(false)
        end,
        {}
    )
    local v3 = {u59}
    local v4 = React.useCallback(
        function() -- Line: 130; upvalues: LinkingProtocol (upval), u132 (upval), u59 (val)
            local v1 = u132
            LinkingProtocol.default:openURL(v1)
            u59()
        end,
        v3
    )
    local useEffect_2 = React.useEffect
    local v5 = {
        a1.anchorRef,
        u29,
        if not FFlagPlaytestModeTooltipOncePerWeek then nil else u9,
        if not FFlagPlaytestModeTooltipOnlyPrivateTesters then nil else u19,
    }

    useEffect_2(
        function() -- Line: 135; upvalues: u46 (val), getCanShow (upval), a1 (val), u29 (val), u9 (val), u19 (ref)
            u46((getCanShow(a1.anchorRef, u29, u9, u19)))
        end,
        v5
    )

    v5 = {u45, u29}
    React.useEffect(
        function() -- Line: 149; upvalues: u45 (val), u29 (val), u59 (val)
            if u45 and not u29 then
                u59()
            end
        end,
        v5
    )

    v5 = {u59}
    React.useEffect(
        function() -- Line: 155; upvalues: SettingsShowSignal (upval), u59 (val)
            local u4 = SettingsShowSignal:connect(function(a1) -- Line: 156; upvalues: u59 (upval)
                if a1 then
                    u59()
                end
            end)
            return function() -- Line: 162; upvalues: u4 (val)
                u4:Disconnect()
            end
        end,
        v5
    )

    if FFlagPlaytestModeTooltipOncePerWeek then
        if not u45 then
            return nil
        end

        return (React.createElement(
            OverlayProvider,
            {DisplayOrder = u138},
            {
                Tooltip = React.createElement(
                    EducationalTooltip,
                    {
                        isOpen = true,
                        anchorRef = a1.anchorRef,
                        title = v1.title,
                        text = v1.text,
                        side = PopoverSide.Bottom,
                        align = PopoverAlign.Start,
                        onClose = u59,
                        actions = {
                            {
                                text = v1.continueText,
                                variant = ButtonVariant.Emphasis,
                                onActivated = u59,
                            },
                            {
                                text = v1.learnMoreText,
                                variant = ButtonVariant.Standard,
                                onActivated = v4,
                            },
                        },
                    }
                ),
            }
        ))
    end

    if not u139 and u9 and u45 then
        return (React.createElement(
            OverlayProvider,
            {DisplayOrder = u138},
            {
                Tooltip = React.createElement(
                    EducationalTooltip,
                    {
                        isOpen = true,
                        anchorRef = a1.anchorRef,
                        title = v1.title,
                        text = v1.text,
                        side = PopoverSide.Bottom,
                        align = PopoverAlign.Start,
                        onClose = u59,
                        actions = {
                            {
                                text = v1.continueText,
                                variant = ButtonVariant.Emphasis,
                                onActivated = u59,
                            },
                            {
                                text = v1.learnMoreText,
                                variant = ButtonVariant.Standard,
                                onActivated = v4,
                            },
                        },
                    }
                ),
            }
        ))
    end

    return nil
end))