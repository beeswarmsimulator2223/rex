-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.TextOverlay.TextColorSwatchRow
-- Decompile time: 7.31 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View
local useMemo = React.useMemo
local useSignalState = SignalsReact.useSignalState
local useTokens = Foundation.Hooks.useTokens
local useFormFactor = MomentsCommon.Hooks.useFormFactor
local FormFactor = MomentsCommon.Enums.FormFactor
local EventNames = MomentsCommon.Analytics.EventNames
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local FFlagMomentsTextOverlayV2Redesign = MomentsCommon.Flags.FFlagMomentsTextOverlayV2Redesign
local Constants = require(MomentsCreation.Constants)

require(MomentsCreation.Types.CreationFlowTypes)
require(Parent.MomentsTypes)

local u55 = {}
local v1 = Color3.fromHex("000000")
local E75750 = Color3.fromHex("E75750")
local F57630 = Color3.fromHex("F57630")
local DBA61F = Color3.fromHex("DBA61F")
local v2 = Color3.fromHex("0C9B5A")
local v3 = Color3.fromHex("16A9C7")
local v4 = Color3.fromHex("528BFF")
local A766F5 = Color3.fromHex("A766F5")
local D540F5 = Color3.fromHex("D540F5")
u55[1] = v1
u55[2] = E75750
u55[3] = F57630
u55[4] = DBA61F
u55[5] = v2
u55[6] = v3
u55[7] = v4
u55[8] = A766F5
u55[9] = D540F5
u55[10] = Color3.fromHex("E74E90")

return function(a1)
    -- Line: 69
    -- upvalues: useTokens (val), useFormFactor (val), FormFactor (val), useMemo (val), Signals (val)
    -- upvalues: useSignalState (val), Dash (val), FFlagMomentsTextOverlayV2Redesign (val), fireAnalyticsEvent (val)
    -- upvalues: EventNames (val), makeCreationEventFields (val), u55 (val), React (val), View (val), Foundation (val)
    -- upvalues: Constants (val)
    -- types: a1: table
    local v1, v2
    local controller = a1.controller
    local v3 = useTokens()
    local v4 = useFormFactor() == FormFactor.Wide
    local v5 = {controller}
    local v6 = useSignalState(
        (useMemo(
            function() -- Line: 75; upvalues: Signals (upval), controller (val)
                return Signals.createComputed(function(a1) -- Line: 76; upvalues: controller (upval)
                    local v1 = controller.getActiveSession(a1)
                    local v2 = if v1 == nil then nil else v1.getDraft(a1)
                    local v3 = v2 and v2[1]

                    if v3 ~= nil then
                        return v3.textOverlayStyle.fontColor
                    end

                    return (Color3.new(0, 0, 0))
                end)
            end,
            v5
        ))
    )

    local function onSwatchActivated(a1, a2)
        -- Line: 85
        -- upvalues: controller (val), Dash (upval), FFlagMomentsTextOverlayV2Redesign (upval)
        -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval)
        -- types: a1: userdata, a2: number
        local v1 = controller.getActiveSession(false)

        if v1 == nil then
            return
        end

        local v2 = v1.getDraft(false)
        local v3 = v2 and v2[1]

        if v3 == nil then
            return
        end

        v1.update({
            Dash.joinDeep(
                v3,
                {textOverlayStyle = {fontColor = a1}}
            ),
        })

        if FFlagMomentsTextOverlayV2Redesign then
            fireAnalyticsEvent(
                EventNames.EditingFlowTextOverlayColorSelected,
                makeCreationEventFields.makeTextOverlayEventFields({buttonIndex = tostring(a2), color = "#" .. a1:ToHex()})
            )
        end
    end

    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in u55, v8, v9 do
        v1 = v6 == j
        v2 = "Swatch" .. i
        v7[v2] = (React.createElement(
            View,
            {
                tag = "radius-circle",
                LayoutOrder = i,
                Size = UDim2.fromOffset(32, 32),
                backgroundStyle = {Color3 = j},
                onActivated = function() -- Line: 119; upvalues: onSwatchActivated (val), j (val), i (val)
                    onSwatchActivated(j, i)
                end,
                stroke = {
                    Thickness = 3,
                    Color = v3.Color.System.Contrast.Color3,
                    Transparency = if not v1 then 0.8 else 0,
                },
            }
        ))
    end

    return React.createElement(
        Foundation.ScrollView,
        {
            LayoutOrder = a1.LayoutOrder,
            Size = UDim2.new(1, 0, 0, Constants.TextOverlay.PickerRowHeight),
            scroll = {
                scrollBarVisibility = Foundation.Enums.Visibility.None,
                ScrollingDirection = Enum.ScrollingDirection.X,
                AutomaticCanvasSize = Enum.AutomaticSize.X,
            },
        },
        {
            Row = React.createElement(
                View,
                {
                    tag = {
                        ["row align-y-center gap-medium size-0-full auto-x padding-x-large"] = true,
                        ["position-top-center anchor-top-center"] = v4,
                    },
                },
                v7
            ),
        }
    )
end