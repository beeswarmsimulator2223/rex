-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.FreeTrialToolTip
-- Decompile time: 10.47 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local Parent = InExperienceShop.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local FFlagEnableExperienceShopGlobalIcon = require(InExperienceShop.Flags.FFlagEnableExperienceShopGlobalIcon)
local FFlagEnableNotificationsBuyModalSurface = require(InExperienceShop.Flags.FFlagEnableNotificationsBuyModalSurface)
local FFlagFixFreeTrialTooltipLocalization = require(InExperienceShop.Flags.FFlagFixFreeTrialTooltipLocalization)
local GetShopGlobalIconStore = require(InExperienceShop.Stores.GetShopGlobalIconStore)
local submitFreeTrialTooltips = require(InExperienceShop.submitFreeTrialTooltips)
local EducationalTooltip = Foundation.EducationalTooltip
local OverlayProvider = Foundation.OverlayProvider
local ButtonVariant = Foundation.Enums.ButtonVariant
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign

local function createShownTooltip(a1, a2, a3, a4, a5)
    -- Line: 55
    -- upvalues: React (val), OverlayProvider (val), EducationalTooltip (val), PopoverSide (val), PopoverAlign (val)
    -- upvalues: ButtonVariant (val)
    -- types: a2: string, a3: string, a4: function, a5: function
    return React.createElement(
        OverlayProvider,
        nil,
        {
            Tooltip = React.createElement(
                EducationalTooltip,
                {
                    isOpen = true,
                    testId = "trial-available-tooltip",
                    anchorRef = a1,
                    title = a2 .. string.rep(" ", 10),
                    side = PopoverSide.Bottom,
                    align = PopoverAlign.Start,
                    actions = {
                        {
                            text = a3,
                            variant = ButtonVariant.Emphasis,
                            onActivated = a4,
                            width = UDim.new(1, 0),
                        },
                    },
                    onClose = function() -- Line: 81; upvalues: a5 (val)
                        a5("user")
                    end,
                    onPressedOutside = function() -- Line: 84; upvalues: a5 (val)
                        a5("user")
                    end,
                }
            ),
        }
    )
end

local function ShownFreeTrialToolTip(a1)
    -- Line: 94
    -- upvalues: useLocalization (val), createShownTooltip (val)
    -- types: a1: table
    local v1 = useLocalization({title = a1.titleKey, actionText = a1.actionTextKey})
    return createShownTooltip(a1.anchorRef, v1.title, v1.actionText, a1.onActionActivated, a1.dismiss)
end

return React.memo(function(a1)
    -- Line: 108
    -- upvalues: SignalsReact (val), submitFreeTrialTooltips (val), FFlagEnableExperienceShopGlobalIcon (val)
    -- upvalues: GetShopGlobalIconStore (val), React (val), InExperienceShop (val)
    -- upvalues: FFlagEnableNotificationsBuyModalSurface (val), Parent (val), FFlagFixFreeTrialTooltipLocalization (val)
    -- upvalues: useLocalization (val), ShownFreeTrialToolTip (val), createShownTooltip (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState(submitFreeTrialTooltips.getActiveTooltip)
    local v2 = SignalsReact.useSignalState(function(a1)
        -- Line: 111
        -- upvalues: FFlagEnableExperienceShopGlobalIcon (upval), GetShopGlobalIconStore (upval)
        if not FFlagEnableExperienceShopGlobalIcon then
            return nil
        end

        return GetShopGlobalIconStore(a1).getIconInstance(a1)
    end)
    local v3 = React.useRef(v2)
    v3.current = v2
    local v4 = false

    if v1 ~= nil then
        v4 = v1.slot == "EducationTooltipOnShopIcon"
    end

    local anchorRef = if not v4 then a1.anchorRef else v3
    local v5, u27 = React.useState(false)
    local useEffect = React.useEffect
    local v6 = {anchorRef, v2, a1.anchorRef}

    useEffect(
        function() -- Line: 124; upvalues: u27 (val), anchorRef (val)
            local v1 = false

            if anchorRef ~= nil then
                v1 = anchorRef.current ~= nil
            end

            u27(v1)
        end,
        v6
    )

    local v7, u44 = React.useState(false)
    local u49 = React.useCallback(
        function(a1) -- Line: 129; upvalues: u44 (val), submitFreeTrialTooltips (upval); types: a1: string
            u44(true)
            submitFreeTrialTooltips.dismiss(a1)
        end,
        {}
    )
    local action = if v1 == nil then nil else v1.action
    local gamePassId = if v1 == nil then nil else v1.gamePassId
    local useCallback_2 = React.useCallback
    local v8 = {u49, a1.onOpenShop, action, gamePassId}
    local v9 = useCallback_2(
        function()
            -- Line: 136
            -- upvalues: submitFreeTrialTooltips (upval), u49 (val), action (val), gamePassId (val)
            -- upvalues: InExperienceShop (upval), FFlagEnableNotificationsBuyModalSurface (upval), Parent (upval)
            -- upvalues: a1 (val)
            submitFreeTrialTooltips.reportActivated()
            u49("activated")

            if action == "promptGamePassPurchase" and gamePassId ~= nil then
                require(InExperienceShop.initiateShopItemPurchase)(gamePassId, "GamePass", nil, nil, if not FFlagEnableNotificationsBuyModalSurface then nil else require(Parent.PurchasePromptLite).Enums.ProductPurchaseSurface.Tooltip)
                return
            end

            a1.onOpenShop()
        end,
        v8
    )
    local title_2 = ""
    local actionText_2 = ""

    if not FFlagFixFreeTrialTooltipLocalization then
        local v10 = useLocalization({
            title = if v1 == nil then "" else v1.title,
            actionText = if v1 == nil then "" else v1.actionText,
        })
        title_2 = v10.title
        actionText_2 = v10.actionText
    end

    local v11 = false

    if v1 ~= nil then
        v11 = v5 and not v7
    end

    local u133 = if not v4 then v11 and a1.visible == true else v11 and v2 ~= nil
    local tooltipQueue = a1.tooltipQueue
    local u143 = false

    if tooltipQueue ~= nil then
        u143 = tooltipQueue.isCurrentTooltip("TRIAL_AVAILABLE_TOOLTIP") == true
    end

    local u148 = React.useRef(tooltipQueue)
    local v12 = {tooltipQueue}

    React.useEffect(
        function() -- Line: 185; upvalues: u148 (val), tooltipQueue (val)
            u148.current = tooltipQueue
        end,
        v12
    )

    local delayMs = if v1 == nil then 0 else v1.delayMs
    local durationMs = if v1 == nil then 0 else v1.durationMs
    local useEffect_3 = React.useEffect
    local v13 = {u133, a1.priority, delayMs, durationMs}

    useEffect_3(
        function() -- Line: 191; upvalues: u148 (val), u133 (ref), a1 (val), delayMs (val), durationMs (val)
            local current = u148.current

            if u133 and current ~= nil and a1.priority ~= nil then
                current.registerTooltip("TRIAL_AVAILABLE_TOOLTIP", a1.priority, delayMs, durationMs)
                return function() -- Line: 197; upvalues: current (val)
                    current.unregisterTooltip("TRIAL_AVAILABLE_TOOLTIP")
                end
            end
        end,
        v13
    )

    local u189 = React.useRef(false)
    local v14 = {u143, u133, u49}

    React.useEffect(
        function() -- Line: 203; upvalues: u189 (val), u143 (val), u133 (ref), u49 (val)
            if u189.current and not u143 and u133 then
                u49("timeout")
            end

            u189.current = u143
        end,
        v14
    )

    local u212 = false

    if u133 == true then
        u212 = u143
    end

    local v15 = {u212}
    React.useEffect(
        function() -- Line: 213; upvalues: u212 (val), submitFreeTrialTooltips (upval)
            if not u212 then
                return
            end

            submitFreeTrialTooltips.reportMounted()
            submitFreeTrialTooltips.reportViewed()
        end,
        v15
    )

    if u212 and v1 ~= nil then
        if not FFlagFixFreeTrialTooltipLocalization then
            return (createShownTooltip(anchorRef, title_2, actionText_2, v9, u49))
        end

        if v1.title ~= "" and v1.actionText ~= "" then
            return (React.createElement(
                ShownFreeTrialToolTip,
                {
                    anchorRef = anchorRef,
                    titleKey = v1.title,
                    actionTextKey = v1.actionText,
                    onActionActivated = v9,
                    dismiss = u49,
                }
            ))
        end

        return nil
    end

    return nil
end)