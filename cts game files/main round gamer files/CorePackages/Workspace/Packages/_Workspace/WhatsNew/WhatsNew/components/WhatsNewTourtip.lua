-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.WhatsNew.WhatsNew.components.WhatsNewTourtip
-- Decompile time: 13.79 ms

local WhatsNew = script:FindFirstAncestor("WhatsNew")
local Parent = WhatsNew.Parent
local Enums = require(WhatsNew.Enums)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local GetWhatsNewStore = require(WhatsNew.store.GetWhatsNewStore)
local useWhatsNewRuntimeState = require(WhatsNew.hooks.useWhatsNewRuntimeState)
local WhatsNewTelemetry = require(WhatsNew.telemetry.WhatsNewTelemetry)
local EducationalTooltip = Foundation.EducationalTooltip
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local useLocalization = Localization.Hooks.useLocalization

local function isRectReady(a1) -- Line: 28; types: a1: userdata
    local v1 = false

    if 0 < a1.X then
        v1 = 0 < a1.Y
    end

    return v1
end

return React.memo(function()
    -- Line: 32
    -- upvalues: GetWhatsNewStore (val), useWhatsNewRuntimeState (val), Enums (val), React (val), useLocalization (val)
    -- upvalues: WhatsNewTelemetry (val), ButtonVariant (val), View (val), EducationalTooltip (val), PopoverSide (val)
    -- upvalues: PopoverAlign (val)
    local v1
    local u1 = GetWhatsNewStore()
    local v2 = useWhatsNewRuntimeState()
    local currentEntry = v2.currentEntry
    local globalStepIndex = v2.globalStepIndex
    local u13 = false

    if v2.surface == Enums.WhatsNewSurface.TourTip then
        u13 = false

        if currentEntry ~= nil then
            u13 = globalStepIndex ~= nil
        end
    end

    local u17 = React.useRef(nil)
    local v3 = React.useRef(nil)
    local v4 = useLocalization({
        back = "CommonUI.Controls.Action.Back",
        next = "CommonUI.Controls.Action.Next",
        done = "CommonUI.Controls.Action.Done",
    })
    local v5 = if globalStepIndex == nil then 0 else globalStepIndex + 1
    local globalTotalSteps = v2.globalTotalSteps
    local v6 = u13 and globalStepIndex == 0
    local v7 = u13 and globalTotalSteps <= v5
    v3.current = if not u13 then
        nil
    else
        if currentEntry == nil then nil else u1.getAnchorRef(currentEntry.anchorId)
    local v8 = false

    if v1 ~= nil then
        local AbsoluteSize = v1.AbsoluteSize
        v8 = false

        if 0 < AbsoluteSize.X then
            v8 = 0 < AbsoluteSize.Y
        end
    end

    local v9 = {u13, currentEntry, u1}
    React.useEffect(
        function()
            -- Line: 62
            -- upvalues: u13 (val), currentEntry (val), u17 (val), WhatsNewTelemetry (upval), u1 (val)
            if u13 and currentEntry ~= nil then
                if u17.current == currentEntry.id then
                    return
                end

                u17.current = currentEntry.id
                WhatsNewTelemetry.logTourtipInteraction(WhatsNewTelemetry.InteractionType.IMPRESSION, currentEntry.id, nil, u1.getRuntimeState())

                return
            end

            u17.current = nil
        end,
        v9
    )

    v9 = {u1, currentEntry}
    local v10 = React.useCallback(
        function() -- Line: 79; upvalues: currentEntry (val), u1 (val)
            if currentEntry == nil then
                return
            end

            u1.next()
        end,
        v9
    )
    local v11 = {u1, currentEntry}
    local v12 = React.useCallback(
        function() -- Line: 86; upvalues: currentEntry (val), u1 (val)
            if currentEntry == nil then
                return
            end

            u1.back()
        end,
        v11
    )
    local v13 = {u1, currentEntry}
    v9 = React.useCallback(
        function() -- Line: 93; upvalues: currentEntry (val), u1 (val)
            if currentEntry == nil then
                return
            end

            u1.completeTour({earlyDismiss = true})
        end,
        v13
    )

    if u13 and currentEntry ~= nil and globalStepIndex ~= nil then
        if v1 ~= nil and v8 then
            v11 = globalTotalSteps > 1
            v13 = {}
            local v14 = nil

            if v11 then
                table.insert(
                    v13,
                    {
                        testId = "whats-new-tourtip--action-1",
                        isDisabled = v6,
                        text = v4.back,
                        variant = ButtonVariant.Standard,
                        onActivated = v12,
                    }
                )

                local v15 = {testId = "whats-new-tourtip--action-2"}
                local done = if not v7 then v4.next else v4.done
                v15.text = done
                v15.variant = ButtonVariant.Emphasis
                v15.onActivated = v10

                table.insert(v13, v15)

                v14 = {current = v5, total = globalTotalSteps}
            end

            local v16 = ("%*-%*"):format(currentEntry.id, (v1:GetFullName()))
            local createElement = React.createElement
            local v17 = {}
            local createElement_2 = React.createElement
            local v18 = {
                isOpen = true,
                testId = "whats-new-tourtip",
                anchorRef = v3,
                title = currentEntry.title,
                text = currentEntry.text,
            }
            local side = currentEntry.side or PopoverSide.Bottom
            v18.side = side
            local align = currentEntry.align or PopoverAlign.Center
            v18.align = align
            v18.hasActions = v11
            v18.showSteps = v11
            v18.steps = v14
            v18.onClose = v9
            v18.actions = v13
            v17[v16] = (createElement_2(EducationalTooltip, v18))

            return createElement(
                View,
                {tag = "size-full", BackgroundTransparency = 1, Active = false},
                v17
            )
        end

        return nil
    end

    return nil
end)