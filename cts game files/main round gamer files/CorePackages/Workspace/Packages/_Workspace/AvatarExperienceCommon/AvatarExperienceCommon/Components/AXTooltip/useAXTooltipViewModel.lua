-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Components.AXTooltip.useAXTooltipViewModel
-- Decompile time: 4.01 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useIsSpatial = require(Parent.Responsive).useIsSpatial
local useEarlyIsFocused = require(Parent.Navigation).useEarlyIsFocused
local SignalsReact = require(Parent.SignalsReact)
local AXTooltipStore = require(AvatarExperienceCommon.Stores.AXTooltipStore)
local u37 = game:DefineFastInt("AXTooltipTimeToDismiss", 5)
local FFlagAXTooltipAlignAndMaxWidth = require(Parent.AvatarExperienceFlags).FFlagAXTooltipAlignAndMaxWidth

require(Parent.AvatarExperienceUIKit)

return function(a1)
    -- Line: 42
    -- upvalues: AXTooltipStore (val), FFlagAXTooltipAlignAndMaxWidth (val), Foundation (val), useLocalization (val)
    -- upvalues: useIsSpatial (val), useEarlyIsFocused (val), SignalsReact (val), React (val), u37 (val)
    -- types: a1: table
    local u3 = AXTooltipStore(false)
    local v1 = if not FFlagAXTooltipAlignAndMaxWidth then nil else Foundation.Hooks.useTokens()
    local v2 = useLocalization({tooltipText = a1.tooltipLocalizationKey})
    local localizedText = a1.localizedText or v2.tooltipText
    local v3 = useIsSpatial()
    local v4 = useEarlyIsFocused()
    local v5 = SignalsReact.useSignalState(u3.getIsTooltipAllowedToBeShown(a1.tooltipStorageKey))
    local showTooltip = a1.showTooltip

    if showTooltip then
        showTooltip = v5

        if showTooltip then
            showTooltip = v4

            if showTooltip then
                showTooltip = not v3
            end
        end
    end

    local useCallback = React.useCallback
    local v6 = {a1.tooltipStorageKey}
    local v7 = useCallback(
        function() -- Line: 56; upvalues: u3 (val), a1 (val)
            u3.dismissTooltip(a1.tooltipStorageKey)
        end,
        v6
    )

    if a1.dismissTooltipRef and a1.showTooltip then
        a1.dismissTooltipRef.current = v7
    end

    local v8 = {showTooltip}
    React.useEffect(
        function() -- Line: 64; upvalues: showTooltip (val), u37 (upval), u3 (val), a1 (val)
            if showTooltip then
                task.spawn(function() -- Line: 66; upvalues: u37 (upval), u3 (upval), a1 (upval)
                    task.wait(u37)
                    u3.dismissTooltip(a1.tooltipStorageKey, true)
                end)
            end
        end,
        v8
    )

    local v9 = nil

    if FFlagAXTooltipAlignAndMaxWidth and v1 and a1.maxWidth then
        v9 = a1.maxWidth * v1.Config.UI.Scale
    end

    return {
        isOpen = showTooltip,
        popoverSide = a1.popoverSide,
        tooltipText = localizedText,
        maxWidth = if not FFlagAXTooltipAlignAndMaxWidth then nil else v9,
        align = if not FFlagAXTooltipAlignAndMaxWidth then nil else a1.align,
        onTooltipActivated = v7,
    }
end