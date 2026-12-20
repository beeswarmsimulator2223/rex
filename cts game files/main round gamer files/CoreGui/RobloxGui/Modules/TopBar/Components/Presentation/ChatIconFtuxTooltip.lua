-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.ChatIconFtuxTooltip
-- Decompile time: 5.34 ms

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local AppStorageService = game:GetService("AppStorageService")
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local UIBlox = require(CorePackages.Packages.UIBlox)
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local LuauPolyfill = require(CorePackages.Packages.LuauPolyfill)
local clearTimeout = LuauPolyfill.clearTimeout
local setTimeout = LuauPolyfill.setTimeout
local u59 = {showDelay = 1000, dismissDelay = 7000}

function u59.onDismissed(a1, a2) -- Line: 26; types: a1: boolean, a2: string?
end

return function(a1)
    -- Line: 41
    -- upvalues: Cryo (val), u59 (val), React (val), setTimeout (val), AppStorageService (val), useLocalization (val)
    -- upvalues: GuiService (val), clearTimeout (val), withTooltip (val), CoreGui (val), TooltipOrientation (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u59, a1)
    local u10, u11 = React.useState(false)
    local v1, u16 = React.useState(false)
    local u23 = React.useRef(
        setTimeout(
            function() -- Line: 45
            end,
            u6.showDelay
        )
    )
    local u30 = React.useRef(
        setTimeout(
            function() -- Line: 46
            end,
            u6.dismissDelay
        )
    )
    local useMemo = React.useMemo
    local v2 = {u6.localStorageKey}
    local u38 = not (useMemo(
        function() -- Line: 48; upvalues: u6 (val), AppStorageService (upval)
            local v1 = false

            if u6.localStorageKey then
                local success, err = pcall(function() -- Line: 51; upvalues: AppStorageService (upval), u6 (upval)
                    return AppStorageService:GetItem(u6.localStorageKey)
                end)

                if success then
                    return err == "true"
                end

                v1 = true
            end

            return v1
        end,
        v2
    )
        or v1)
    local u39 = u10 and u38
    local v3 = useLocalization({headerText = u6.headerKey, bodyText = u6.bodyKey})
    local v4 = {u16, u39}
    local u51 = React.useCallback(
        function(a1) -- Line: 66; upvalues: u6 (val), u39 (val), u16 (val); types: a1: string?
            if u6.onDismissed then
                u6.onDismissed(u39, a1)
            end

            u16(true)
        end,
        v4
    )
    local useEffect = React.useEffect
    local v5 = {GuiService.MenuOpened, u6.iconClickedSignal, u38, u51}

    useEffect(
        function() -- Line: 75; upvalues: GuiService (upval), u38 (val), u51 (val), u6 (val)
            local u0 = {}
            local v1 = GuiService.MenuOpened:Connect(function() -- Line: 77; upvalues: u38 (upval), u51 (upval)
                if u38 then
                    u51("menuOpened")
                end
            end)
            local iconClickedSignal = u6.iconClickedSignal
            u0[1] = v1
            u0[2] = iconClickedSignal:connect(function() -- Line: 82; upvalues: u38 (upval), u51 (upval)
                if u38 then
                    u51("chatIconClicked")
                end
            end)

            return function() -- Line: 89; upvalues: u0 (val)
                for i, j in u0 do
                    if j.disconnect then
                        j:disconnect()
                    elseif j.Disconnect then
                        j:Disconnect()
                    end
                end
            end
        end,
        v5
    )

    v5 = {u38, u23}
    React.useEffect(
        function()
            -- Line: 101
            -- upvalues: clearTimeout (upval), u23 (val), u38 (val), setTimeout (upval), u11 (val), u6 (val)
            clearTimeout(u23.current)

            if u38 then
                u23.current = setTimeout(
                    function() -- Line: 104; upvalues: u38 (upval), u11 (upval)
                        if u38 then
                            u11(true)
                        end
                    end,
                    u6.showDelay
                )
            end
        end,
        v5
    )

    v5 = {u10, u30}
    React.useEffect(
        function()
            -- Line: 113
            -- upvalues: clearTimeout (upval), u30 (val), u10 (val), setTimeout (upval), u51 (val), u6 (val)
            clearTimeout(u30.current)

            if u10 then
                u30.current = setTimeout(
                    function() -- Line: 116; upvalues: u51 (upval)
                        u51("timeout")
                    end,
                    u6.dismissDelay
                )
            end
        end,
        v5
    )

    local useEffect_4 = React.useEffect
    v5 = {u39, u6.localStorageKey}

    useEffect_4(
        function() -- Line: 122; upvalues: u39 (val), u6 (val), AppStorageService (upval)
            if u39 and u6.localStorageKey then
                pcall(function() -- Line: 124; upvalues: AppStorageService (upval), u6 (upval)
                    AppStorageService:SetItem(u6.localStorageKey, "true")
                end)
            end
        end,
        v5
    )

    return withTooltip(
        {headerText = v3.headerText, bodyText = v3.bodyText},
        {
            DisplayOrder = 10,
            active = u39,
            guiTarget = CoreGui,
            preferredOrientation = TooltipOrientation.Bottom,
        },
        function(a1) -- Line: 139; upvalues: React (upval)
            return React.createElement(
                "Frame",
                {
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    [React.Change.AbsoluteSize] = a1,
                    [React.Change.AbsolutePosition] = a1,
                }
            )
        end
    )
end