-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.CommonFtuxTooltip
-- Decompile time: 9.99 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local React = require(CorePackages.Packages.React)
local Cryo = require(CorePackages.Packages.Cryo)
local Service = require(Chrome.Service)
local LocalStore = require(Chrome.ChromeShared.Service.LocalStore)
local TooltipContext = require(Chrome.ChromeShared.Unibar.Tooltips.TooltipContext)

require(Chrome.ChromeShared.Unibar.Tooltips.TooltipProvider)

local useIsTooltipTurn = require(Chrome.ChromeShared.Unibar.Tooltips.useIsTooltipTurn)
local menuIconHoveredSignal = require(Chrome.Parent.TopBar.Components.Presentation.menuIconHoveredSignal)
local FtuxTooltipAnchor = require(Chrome.Integrations.FtuxTooltipAnchor)
local u72 = {priority = 1, showDelay = 3000, dismissDelay = 5000}

function u72.onDismissed(a1, a2) -- Line: 37; types: a1: boolean, a2: string?
end

local function u74(a1)
    -- Line: 40
    -- upvalues: React (val), TooltipContext (val), useIsTooltipTurn (val), LocalStore (val), useLocalization (val)
    -- upvalues: UserInputService (val), u72 (val), Service (val), GuiService (val), menuIconHoveredSignal (val)
    -- upvalues: FtuxTooltipAnchor (val)
    local u4 = React.useRef(nil)
    local u8 = React.useState(false)
    local u13, u14 = React.useState(false)
    local u18 = React.useContext(TooltipContext)
    local v1 = useIsTooltipTurn(a1.id) or false
    local useMemo = React.useMemo
    local v2 = {a1.localStorageKey}
    local v3 = useMemo(
        function() -- Line: 48; upvalues: a1 (val), LocalStore (upval)
            local v1 = false

            if a1.localStorageKey then
                v1 = LocalStore.getValue(a1.localStorageKey) or false
            end

            return v1
        end,
        v2
    )
    local isIconVisible = a1.isIconVisible

    if isIconVisible then
        isIconVisible = not v3

        if isIconVisible then
            isIconVisible = not u13
        end
    end

    local u34 = isIconVisible and v1
    local v4 = useLocalization({headerText = a1.headerKey, bodyText = a1.bodyKey})
    local v5 = {u14, u34}
    local u49 = React.useCallback(
        function(a1_2) -- Line: 65; upvalues: a1 (val), u34 (val), u14 (val), u18 (val); types: a1_2: string?
            if a1.onDismissed then
                a1.onDismissed(u34, a1_2)
            end

            u14(true)

            if u18 and a1.id then
                u18.dismissTooltip(a1.id, a1_2)
            end
        end,
        v5
    )
    local v6 = {u13, u8, isIconVisible}

    React.useEffect(
        function()
            -- Line: 77
            -- upvalues: a1 (val), u8 (val), u13 (val), UserInputService (upval), u4 (val), isIconVisible (val)
            -- upvalues: u49 (val)
            local u11 = nil

            if a1.dismissOnOutsideInput and u8 and not u13 then
                u11 = UserInputService.InputBegan:Connect(function(a1)
                    -- Line: 80
                    -- upvalues: u4 (upval), isIconVisible (upval), u49 (upval)
                    local AbsolutePosition, AbsoluteSize, Position

                    if a1.UserInputType == Enum.UserInputType.Touch then
                        if u4.current ~= nil then
                            Position = a1.Position
                            AbsolutePosition = u4.current.AbsolutePosition
                            AbsoluteSize = u4.current.AbsoluteSize

                            if isIconVisible then
                                if not (AbsolutePosition.X <= Position.X)
                                    or not (Position.X <= AbsolutePosition.X + AbsoluteSize.X)
                                    or not (AbsolutePosition.Y <= Position.Y)
                                    or not (Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y) then
                                    u49("outsideInput")
                                end
                            end
                        end
                    elseif a1.UserInputType == Enum.UserInputType.MouseButton1
                        and u4.current ~= nil then
                        Position = a1.Position
                        AbsolutePosition = u4.current.AbsolutePosition
                        AbsoluteSize = u4.current.AbsoluteSize

                        if isIconVisible then
                            if not (AbsolutePosition.X <= Position.X)
                                or not (Position.X <= AbsolutePosition.X + AbsoluteSize.X)
                                or not (AbsolutePosition.Y <= Position.Y)
                                or not (Position.Y <= AbsolutePosition.Y + AbsoluteSize.Y) then
                                u49("outsideInput")
                            end
                        end
                    end
                end)
            end

            return function() -- Line: 107; upvalues: u11 (ref)
                if u11 then
                    u11:Disconnect()

                    u11 = nil
                end
            end
        end,
        v6
    )

    local useEffect_2 = React.useEffect
    v6 = {isIconVisible, a1.id}

    useEffect_2(
        function() -- Line: 115; upvalues: u18 (val), a1 (val), isIconVisible (val), u72 (upval)
            if u18 and a1.id and isIconVisible then
                u18.registerTooltip(a1.id, a1.priority, a1.showDelay or u72.showDelay, a1.dismissDelay or u72.dismissDelay)
            end

            return function() -- Line: 124; upvalues: u18 (upval), a1 (upval), isIconVisible (upval)
                if u18 and a1.id and isIconVisible then
                    u18.unregisterTooltip(a1.id)
                end
            end
        end,
        v6
    )

    v6 = {Service, GuiService, menuIconHoveredSignal, isIconVisible, u49}
    React.useEffect(
        function()
            -- Line: 131
            -- upvalues: Service (upval), isIconVisible (val), u49 (val), GuiService (upval)
            -- upvalues: menuIconHoveredSignal (upval)
            local u0 = {}
            local v1 = (Service:onIntegrationActivated()):connect(function()
                -- Line: 135
                -- upvalues: isIconVisible (upval), u49 (upval)
                if isIconVisible then
                    u49("unibarActivated")
                end
            end)
            local v2 = (Service:onIntegrationHovered()):connect(function()
                -- Line: 140
                -- upvalues: isIconVisible (upval), u49 (upval)
                if isIconVisible then
                    u49("unibarHovered")
                end
            end)
            local v3 = GuiService.MenuOpened:Connect(function()
                -- Line: 145
                -- upvalues: isIconVisible (upval), u49 (upval)
                if isIconVisible then
                    u49("menuOpened")
                end
            end)
            local v4 = menuIconHoveredSignal
            u0[1] = v1
            u0[2] = v2
            u0[3] = v3
            u0[4] = v4:connect(function(a1) -- Line: 150; upvalues: isIconVisible (upval), u49 (upval)
                if isIconVisible and a1 then
                    u49("menuIconHovered")
                end
            end)

            return function() -- Line: 157; upvalues: u0 (val)
                for i, j in u0 do
                    if j.disconnect then
                        j:disconnect()
                    elseif j.Disconnect then
                        j:Disconnect()
                    end
                end
            end
        end,
        v6
    )

    local useEffect_4 = React.useEffect
    v6 = {u34, a1.localStorageKey}

    useEffect_4(
        function() -- Line: 168; upvalues: u34 (val), a1 (val), LocalStore (upval)
            if u34 and a1.localStorageKey then
                LocalStore.storeForLocalPlayer(a1.localStorageKey, true)
            end
        end,
        v6
    )

    return React.createElement(
        FtuxTooltipAnchor,
        {
            ref = u4,
            bodyText = v4.bodyText,
            headerText = v4.headerText,
            shouldShowTooltip = u34,
        }
    )
end

return function(a1) -- Line: 196; upvalues: Cryo (val), u72 (val), React (val), u74 (val); types: a1: table
    return React.createElement(u74, (Cryo.Dictionary.union(u72, a1)))
end