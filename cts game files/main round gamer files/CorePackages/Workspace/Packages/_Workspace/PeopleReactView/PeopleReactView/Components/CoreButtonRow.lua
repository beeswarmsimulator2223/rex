-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Components.CoreButtonRow
-- Decompile time: 10.41 ms

local PeopleReactView = script:FindFirstAncestor("PeopleReactView")
local Parent = PeopleReactView.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local PeopleService = require(Parent.PeopleService)
local View = Foundation.View
local CoreButton = require(PeopleReactView.Components.Buttons.CoreButton)
local CoreButtonConfigs = require(PeopleReactView.Configs.CoreButtonConfigs)
local GetFFlagAddPeoplePageCardLayout = (PeopleService.getService("Flags")).GetFFlagAddPeoplePageCardLayout

local function MemoizedButton(a1) -- Line: 20; upvalues: React (val), CoreButton (val); types: a1: table
    local config = a1.config
    local useCallback = React.useCallback
    local v1 = {config.onMount, a1.onButtonMount, config.id}
    local u9 = useCallback(
        function(a1_2) -- Line: 26; upvalues: a1 (val), config (val)
            a1.onButtonMount(a1_2, config.id)

            if a1_2 and config.onMount then
                config.onMount()
            end
        end,
        v1
    )

    return React.useMemo(
        function() -- Line: 33; upvalues: React (upval), CoreButton (upval), config (val), u9 (val)
            return React.createElement(
                CoreButton,
                {
                    text = config.text,
                    icon = {on = config.onIcon, off = config.offIcon},
                    animatedIcon = config.animatedIcon,
                    buttonState = config.buttonState,
                    isNewIcon = config.isNewIcon,
                    LayoutOrder = config.layoutOrder,
                    onActivated = config.onActivated,
                    onMount = u9,
                }
            )
        end,
        {
            config.text,
            config.onIcon,
            config.offIcon,
            config.animatedIcon,
            config.buttonState,
            config.isNewIcon,
            config.layoutOrder,
            config.onActivated,
            u9,
        }
    )
end

return function(a1)
    -- Line: 61
    -- upvalues: CoreButtonConfigs (val), React (val), PeopleService (val), MemoizedButton (val), View (val)
    -- upvalues: GetFFlagAddPeoplePageCardLayout (val)
    -- types: a1: table
    local u4 = CoreButtonConfigs(a1.chromeEnabled, a1.buttonActivatedTable)
    local u9 = React.useMemo(
        function() -- Line: 66; upvalues: PeopleService (upval)
            return PeopleService.getService("FocusNavigationService")
        end,
        {}
    )
    local u13 = React.useRef(nil)
    local u17 = React.useRef({})
    local u22 = React.useCallback(
        function(a1, a2) -- Line: 76; upvalues: u17 (val); types: a1: userdata?, a2: string
            if a1 then
                u17.current[a2] = a1
                return
            end

            u17.current[a2] = nil
        end,
        {}
    )
    local v1 = {u9}
    local v2 = React.useCallback(
        function(a1) -- Line: 84; upvalues: u13 (val), PeopleService (upval), u9 (val); types: a1: userdata?
            u13.current = a1

            if a1 then
                u9.registerScrollCallback(
                    -1,
                    function() -- Line: 88; upvalues: PeopleService (upval), u13 (upval)
                        local v1 = PeopleService.getService("SettingsHubService").hubRef()

                        if v1 and v1.ScrollToFrame and u13.current then
                            v1:ScrollToFrame(u13.current, true)
                        end
                    end
                )
            end
        end,
        v1
    )
    local v3 = {u4}
    local v4 = {
        u9,
        (React.useMemo(
            function() -- Line: 100; upvalues: u4 (val)
                local v1 = {}

                for i, v in ipairs(u4) do
                    if v.shouldShow() then
                        table.insert(v1, v.id)
                    end
                end

                table.sort(v1)

                return table.concat(v1, ",")
            end,
            v3
        )),
    }

    React.useEffect(
        function() -- Line: 111; upvalues: u4 (val), u17 (val), u9 (val)
            local v1
            local v2 = {}

            for i, v in ipairs(u4) do
                if v.shouldShow() then
                    v1 = u17.current[v.id]

                    if v1 then
                        table.insert(v2, v1)
                    end
                end
            end

            if #v2 > 0 then
                table.sort(
                    v2,
                    function(a1, a2) -- Line: 125
                        return a1.LayoutOrder < a2.LayoutOrder
                    end
                )

                u9.registerButtonRow(-1, v2, 0)
            end
        end,
        v4
    )

    v4 = {u9}
    React.useEffect(
        function() -- Line: 134; upvalues: u9 (val)
            return function() -- Line: 135; upvalues: u9 (upval)
                u9.unregisterScrollCallback(-1)
                u9.unregisterButtonRow(-1)
            end
        end,
        v4
    )

    v4 = {u4, u22}
    local u54 = React.useMemo(
        function() -- Line: 142; upvalues: u4 (val), React (upval), MemoizedButton (upval), u22 (val)
            local v1 = {}

            for i, v in ipairs(u4) do
                if v.shouldShow() then
                    table.insert(
                        v1,
                        (React.createElement(
                            MemoizedButton,
                            {key = v.id, config = v, onButtonMount = u22}
                        ))
                    )
                end
            end

            return v1
        end,
        v4
    )

    if #u54 == 0 then
        return nil
    end

    local function getButtonElements() -- Line: 168; upvalues: u54 (val)
        local v1 = {}

        for i, v in ipairs(u54) do
            v1["Button" .. i] = v
        end

        return v1
    end

    local createElement = React.createElement
    local v5 = {
        tag = "size-full-0 auto-y row gap-large",
        LayoutOrder = if not GetFFlagAddPeoplePageCardLayout() then 1 else a1.LayoutOrder,
        ref = v2,
    }
    local v6 = {}
    local v7 = {}

    for i, v in ipairs(u54) do
        v7["Button" .. i] = v
    end

    v6[1] = v7

    return createElement(View, v5, v6)
end