-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.List.PersonButtonRow
-- Decompile time: 18.33 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local Foundation = require(Parent.Foundation)
local PeopleService = require(Parent.PeopleService)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local PersonButton = require(PeopleReactView.Components.Buttons.PersonButton)
local MuteVolumeButton = require(PeopleReactView.Components.Buttons.MuteVolumeButton)
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local useSignalState = SignalsReact.useSignalState
local PersonButtonConfigs = require(PeopleReactView.Configs.PersonButtonConfigs)
local PeoplePageLayoutContext = require(PeopleReactView.PeoplePageLayoutContext)
local SideSheetFocusContext = require(PeopleReactView.SideSheetFocusContext)
local getPersonButtonRowSelectionBehaviorLeft = require(PeopleReactView.Utils.getPersonButtonRowSelectionBehaviorLeft)
local Flags = PeopleService.getService("Flags")
local GetFFlagAddPeoplePageCardLayout = Flags.GetFFlagAddPeoplePageCardLayout
local FFlagVoiceVolumeControlsPerUserPlayerListButton = Flags.FFlagVoiceVolumeControlsPerUserPlayerListButton
local FFlagSideSheetOpenPeoplePage = require(Parent.SharedFlags).FFlagSideSheetOpenPeoplePage
local FFlagPeopleListButtonOverflow = require(PeopleReactView.Flags.FFlagPeopleListButtonOverflow)

local function MemoizedButton(a1)
    -- Line: 33
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val), React (val), PeopleService (val), PersonButton (val)
    -- types: a1: table
    local u28
    local config = a1.config
    local u9 = if not GetFFlagAddPeoplePageCardLayout() then
        nil
    else
        React.useMemo(
            function() -- Line: 41; upvalues: PeopleService (upval)
                return PeopleService.getService("Constants")
            end,
            {}
        )
    local useCallback = React.useCallback
    local v1 = {a1.onButtonMount}
    local u16 = useCallback(
        function(a1_2) -- Line: 46; upvalues: a1 (val)
            a1.onButtonMount(a1_2, a1.buttonId)
        end,
        v1
    )

    if not GetFFlagAddPeoplePageCardLayout() then
        u28 = nil
    else
        local useCallback_2 = React.useCallback
        local v2 = {config.id, config.onActivated}
        u28 = useCallback_2(
            function() -- Line: 51; upvalues: config (val), u9 (val)
                if config.id == u9.PERSON_BUTTONS.BLOCK_PLAYER then
                    config.onActivated("ingame_menu")
                    return
                end

                if config.id == u9.PERSON_BUTTONS.REPORT_PLAYER then
                    config.onActivated("MenuPlayerList")
                    return
                end

                config.onActivated(u9.ANALYTICS.ENTRY_POINT.PEOPLE_LIST)
            end,
            v2
        )
    end

    return React.useMemo(
        function()
            -- Line: 62
            -- upvalues: React (upval), PersonButton (upval), config (val), GetFFlagAddPeoplePageCardLayout (upval)
            -- upvalues: u28 (val), u16 (val)
            return React.createElement(
                PersonButton,
                {
                    text = config.text,
                    icon = {on = config.onIcon, off = config.offIcon},
                    animatedIcon = config.animatedIcon,
                    buttonState = config.buttonState,
                    LayoutOrder = config.layoutOrder,
                    onActivated = if not GetFFlagAddPeoplePageCardLayout() then config.onActivated else u28,
                    isGrayedOut = config.isGrayedOut,
                    isDisabled = config.isDisabled,
                    isBuilderIcon = config.isBuilderIcon,
                    buttonVariant = config.buttonVariant,
                    onMount = u16,
                }
            )
        end,
        {
            config.text,
            config.onIcon,
            config.offIcon,
            config.animatedIcon,
            config.buttonState,
            config.layoutOrder,
            config.onActivated,
            config.isGrayedOut,
            config.isDisabled,
            config.isBuilderIcon,
            config.buttonVariant,
            u16,
        }
    )
end

return function(a1)
    -- Line: 96
    -- upvalues: React (val), PeoplePageLayoutContext (val), PersonButtonConfigs (val)
    -- upvalues: FFlagPeopleListButtonOverflow (val), useDeviceOrientation (val), RobloxAppEnums (val)
    -- upvalues: PeopleService (val), FFlagVoiceVolumeControlsPerUserPlayerListButton (val), useSignalState (val)
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val), FFlagSideSheetOpenPeoplePage (val), SideSheetFocusContext (val)
    -- upvalues: getPersonButtonRowSelectionBehaviorLeft (val), MuteVolumeButton (val), MemoizedButton (val), View (val)
    -- types: a1: table
    local v1 = React.useContext(PeoplePageLayoutContext)
    local u13 = PersonButtonConfigs(a1.userId, if not FFlagPeopleListButtonOverflow then false else v1.isCompact)
    local isCompact_2 = useDeviceOrientation() == RobloxAppEnums.DeviceOrientationMode.Portrait
        or FFlagPeopleListButtonOverflow and v1.isCompact
    local u31 = React.useMemo(
        function() -- Line: 106; upvalues: PeopleService (upval)
            return PeopleService.getService("FocusNavigationService")
        end,
        {}
    )
    local u292 = if not FFlagVoiceVolumeControlsPerUserPlayerListButton then
        nil
    else
        React.useMemo(
            function() -- Line: 111; upvalues: PeopleService (upval)
                return PeopleService.getService("Constants")
            end,
            {}
        )
    local v2 = if not FFlagVoiceVolumeControlsPerUserPlayerListButton then
        nil
    else
        React.useMemo(
            function() -- Line: 117; upvalues: PeopleService (upval)
                return PeopleService.getService("PeopleVoiceChatStore")
            end,
            {}
        )
    local u293 = if not FFlagVoiceVolumeControlsPerUserPlayerListButton then
        false
    else
        useSignalState(v2.getShowVolumeControl)
    local u55 = React.useRef({})
    local v3 = React.useCallback(
        function(a1, a2) -- Line: 128; upvalues: u55 (val); types: a1: userdata?, a2: string
            if a1 then
                u55.current[a2] = a1
                return
            end

            u55.current[a2] = nil
        end,
        {}
    )
    local v4 = {u13}
    local v5 = React.useMemo(
        function() -- Line: 136; upvalues: GetFFlagAddPeoplePageCardLayout (upval), u13 (val)
            local v1 = {}

            if not GetFFlagAddPeoplePageCardLayout() then
                for i, v in ipairs(u13) do
                    if v.shouldShow() then
                        table.insert(v1, v.id)
                    end
                end
            else
                for i2, j in u13 do
                    if j.shouldShow() then
                        table.insert(v1, j.id)
                    end
                end
            end

            table.sort(v1)

            return table.concat(v1, ",")
        end,
        v4
    )
    local useEffect = React.useEffect
    local v6 = if not FFlagVoiceVolumeControlsPerUserPlayerListButton then
        {a1.userId, a1.index, u31, v5}
    else
        {a1.userId, a1.index, u31, v5, u293}

    useEffect(
        function()
            -- Line: 156
            -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerListButton (upval), u55 (val), u293 (val), u292 (val)
            -- upvalues: GetFFlagAddPeoplePageCardLayout (upval), u13 (val), a1 (val), u31 (val)
            local u81 = {}

            if FFlagVoiceVolumeControlsPerUserPlayerListButton then
                local v1, v2

                local function appendVisibleConfig(a1)
                    -- Line: 161
                    -- upvalues: u55 (upval), u81 (val), u293 (upval), u292 (upval)
                    if not a1.shouldShow() then
                        return
                    end

                    local v1 = u55.current[a1.id]

                    if v1 then
                        table.insert(u81, v1)
                    end

                    if u293 and a1.id == u292.PERSON_BUTTONS.MUTE_PLAYER then
                        local v2 = u55.current[a1.id .. "_volume"]

                        if v2 then
                            table.insert(u81, v2)
                        end
                    end
                end

                if not GetFFlagAddPeoplePageCardLayout() then
                    for i3, k in ipairs(u13) do
                        if k.shouldShow() then
                            v1 = u55.current[k.id]

                            if v1 then
                                table.insert(u81, v1)
                            end

                            if u293 and k.id == u292.PERSON_BUTTONS.MUTE_PLAYER then
                                v2 = u55.current[k.id .. "_volume"]

                                if v2 then
                                    table.insert(u81, v2)
                                end
                            end
                        end
                    end
                else
                    local v3 = nil
                    local v4 = nil

                    for n, m in u13, v3, v4 do
                        if m.shouldShow() then
                            v1 = u55.current[m.id]

                            if v1 then
                                table.insert(u81, v1)
                            end

                            if u293 and m.id == u292.PERSON_BUTTONS.MUTE_PLAYER then
                                v2 = u55.current[m.id .. "_volume"]

                                if v2 then
                                    table.insert(u81, v2)
                                end
                            end
                        end
                    end
                end
            else
                local v5

                if not GetFFlagAddPeoplePageCardLayout() then
                    for i, v in ipairs(u13) do
                        if v.shouldShow() then
                            v5 = u55.current[v.id]

                            if v5 then
                                table.insert(u81, v5)
                            end
                        end
                    end
                else
                    for i2, j in u13 do
                        if j.shouldShow() then
                            v5 = u55.current[j.id]

                            if v5 then
                                table.insert(u81, v5)
                            end
                        end
                    end
                end
            end

            if #u81 > 0 then
                table.sort(
                    u81,
                    function(a1, a2) -- Line: 209
                        return a1.LayoutOrder < a2.LayoutOrder
                    end
                )

                u31.registerButtonRow(a1.userId, u81, a1.index or 0)
            end
        end,
        v6
    )

    local useEffect_2 = React.useEffect
    v6 = {a1.userId, u31}

    useEffect_2(
        function() -- Line: 234; upvalues: u31 (val), a1 (val)
            return function() -- Line: 235; upvalues: u31 (upval), a1 (upval)
                u31.handlePersonRemoved(a1.userId)
                u31.unregisterButtonRow(a1.userId)
            end
        end,
        v6
    )

    local useMemo_5 = React.useMemo
    v6 = {a1.userId, u31}
    local u119 = useMemo_5(
        function() -- Line: 241; upvalues: u31 (val), a1 (val)
            return u31.hasSelectablePlatformButton(a1.userId)
        end,
        v6
    )
    local u125 = if not FFlagSideSheetOpenPeoplePage then
        false
    else
        React.useContext(SideSheetFocusContext)
    local v7 = {u125, u119}
    v6 = React.useMemo(
        function()
            -- Line: 248
            -- upvalues: FFlagSideSheetOpenPeoplePage (upval), getPersonButtonRowSelectionBehaviorLeft (upval)
            -- upvalues: u119 (val), u125 (val)
            if FFlagSideSheetOpenPeoplePage then
                return getPersonButtonRowSelectionBehaviorLeft(u119, u125)
            end

            if u119 then
                return Enum.SelectionBehavior.Escape
            end

            return Enum.SelectionBehavior.Stop
        end,
        v7
    )
    local v8 = {u13}

    if not React.useMemo(
        function() -- Line: 256; upvalues: GetFFlagAddPeoplePageCardLayout (upval), u13 (val)
            if not GetFFlagAddPeoplePageCardLayout() then
                for i, v in ipairs(u13) do
                    if v.shouldShow() then
                        return true
                    end
                end

                return false
            else
                for i2, j in u13 do
                    if j.shouldShow() then
                        return true
                    end
                end

                return false
            end
        end,
        v8
    ) then
        return nil
    end

    v7 = {}

    if not GetFFlagAddPeoplePageCardLayout() then
        for i, v in ipairs(u13) do
            if v.shouldShow() then
                if not FFlagVoiceVolumeControlsPerUserPlayerListButton
                    or not u293
                    or v.id ~= u292.PERSON_BUTTONS.MUTE_PLAYER then
                    table.insert(
                        v7,
                        (React.createElement(
                            MemoizedButton,
                            {
                                key = v.id,
                                config = v,
                                buttonId = v.id,
                                onButtonMount = v3,
                            }
                        ))
                    )
                else
                    table.insert(
                        v7,
                        (React.createElement(
                            MuteVolumeButton,
                            {
                                key = v.id,
                                config = v,
                                userId = a1.userId,
                                entryPoint = u292.ANALYTICS.ENTRY_POINT.PEOPLE_LIST,
                                muteButtonName = v.id,
                                volumeButtonName = v.id .. "_volume",
                                onButtonMount = v3,
                            }
                        ))
                    )
                end
            end
        end
    else
        local v9 = nil
        local v10 = nil

        for i2, j in u13, v9, v10 do
            if j.shouldShow() then
                if not FFlagVoiceVolumeControlsPerUserPlayerListButton
                    or not u293
                    or j.id ~= u292.PERSON_BUTTONS.MUTE_PLAYER then
                    table.insert(
                        v7,
                        (React.createElement(
                            MemoizedButton,
                            {
                                key = j.id,
                                config = j,
                                buttonId = j.id,
                                onButtonMount = v3,
                            }
                        ))
                    )
                else
                    table.insert(
                        v7,
                        (React.createElement(
                            MuteVolumeButton,
                            {
                                key = j.id,
                                config = j,
                                userId = a1.userId,
                                entryPoint = u292.ANALYTICS.ENTRY_POINT.PEOPLE_LIST,
                                muteButtonName = j.id,
                                volumeButtonName = j.id .. "_volume",
                                onButtonMount = v3,
                            }
                        ))
                    )
                end
            end
        end
    end

    return React.createElement(
        View,
        {
            LayoutOrder = 1,
            tag = {
                ["auto-xy row"] = true,
                ["gap-small"] = isCompact_2,
                ["gap-medium"] = not isCompact_2,
            },
            selectionGroup = {
                SelectionBehaviorLeft = v6,
                SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
            },
        },
        v7
    )
end