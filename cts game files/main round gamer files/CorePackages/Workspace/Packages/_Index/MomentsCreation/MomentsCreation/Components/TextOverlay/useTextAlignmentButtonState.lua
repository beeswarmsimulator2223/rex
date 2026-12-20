-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.useTextAlignmentButtonState
-- Decompile time: 3.12 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Dash = require(Parent.Dash)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local useCallback = React.useCallback
local useMemo = React.useMemo
local useSignalState = SignalsReact.useSignalState
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local FFlagMomentsTextOverlayV2Redesign = MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

local u46 = {
    Enum.TextXAlignment.Center,
    Enum.TextXAlignment.Left,
    Enum.TextXAlignment.Right,
}
local u50 = {}
u50[Enum.TextXAlignment.Left.Name] = BuilderIcons.Icon.FourBarsHorizontalRightAligned
u50[Enum.TextXAlignment.Center.Name] = BuilderIcons.Icon.FourBarsHorizontalCenterAligned
u50[Enum.TextXAlignment.Right.Name] = BuilderIcons.Icon.FourBarsHorizontalLeftAligned

local function nextAlignment(a1) -- Line: 41; upvalues: u46 (val)
    for i, j in u46 do
        if j == a1 then
            return u46[i % #u46 + 1]
        end
    end

    return Enum.TextXAlignment.Center
end

return function(a1)
    -- Line: 55
    -- upvalues: useMemo (val), Signals (val), useSignalState (val), useCallback (val), u46 (val), Dash (val)
    -- upvalues: FFlagMomentsTextOverlayV2Redesign (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: makeCreationEventFields (val), u50 (val), BuilderIcons (val)
    local v1 = {a1}
    local v2 = useSignalState(
        (useMemo(
            function() -- Line: 57; upvalues: Signals (upval), a1 (val)
                return Signals.createComputed(function(a1_2) -- Line: 58; upvalues: a1 (upval)
                    local v1 = a1.getActiveSession(a1_2)
                    local v2 = if v1 == nil then nil else v1.getDraft(a1_2)
                    local v3 = v2 and v2[1]

                    if v3 ~= nil then
                        return v3.textOverlayStyle.textXAlignment
                    end

                    return Enum.TextXAlignment.Center
                end)
            end,
            v1
        ))
    )
    local v3 = {a1}
    v1 = useCallback(
        function()
            -- Line: 67
            -- upvalues: a1 (val), u46 (upval), Dash (upval), FFlagMomentsTextOverlayV2Redesign (upval)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval)
            local Center
            local v1 = a1.getActiveSession(false)

            if v1 == nil then
                return
            end

            local v2 = v1.getDraft(false)
            local v3 = v2 and v2[1]

            if v3 == nil then
                return
            end

            for i, j in u46 do
                if j == v3.textOverlayStyle.textXAlignment then
                    Center = u46[i % #u46 + 1]
                    v1.update({
                        Dash.joinDeep(
                            v3,
                            {textOverlayStyle = {textXAlignment = Center}}
                        ),
                    })

                    if FFlagMomentsTextOverlayV2Redesign then
                        fireAnalyticsEvent(
                            EventNames.EditingFlowTextOverlayAlignmentSelected,
                            makeCreationEventFields.makeTextOverlayEventFields({alignment = Center.Name})
                        )
                    end

                    return
                end
            end

            Center = Enum.TextXAlignment.Center
            v1.update({
                Dash.joinDeep(
                    v3,
                    {textOverlayStyle = {textXAlignment = Center}}
                ),
            })

            if FFlagMomentsTextOverlayV2Redesign then
                fireAnalyticsEvent(
                    EventNames.EditingFlowTextOverlayAlignmentSelected,
                    makeCreationEventFields.makeTextOverlayEventFields({alignment = Center.Name})
                )
            end
        end,
        v3
    )
    local v4 = {}
    local FourBarsHorizontalCenterAligned = u50[v2.Name]
        or BuilderIcons.Icon.FourBarsHorizontalCenterAligned
    v4.icon = FourBarsHorizontalCenterAligned
    v4.onActivated = v1

    return v4
end