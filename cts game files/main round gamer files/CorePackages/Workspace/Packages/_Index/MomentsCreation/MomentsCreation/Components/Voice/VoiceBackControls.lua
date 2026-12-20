-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.Voice.VoiceBackControls
-- Decompile time: 4.61 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Icon = Foundation.Icon
local Menu = Foundation.Menu
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useLocalization = Localization.Hooks.useLocalization
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useToggleState = MomentsCommon.Hooks.useToggleState
local useCreationController = (require(MomentsCreation.CreationController)).useCreationController
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local EventNames = MomentsCommon.Analytics.EventNames

return function()
    -- Line: 39
    -- upvalues: useCreationController (val), useTokens (val), useDeviceInsets (val), useToggleState (val)
    -- upvalues: useLocalization (val), fireAnalyticsEvent (val), EventNames (val), makeCreationEventFields (val)
    -- upvalues: React (val), View (val), Menu (val), Foundation (val), Icon (val), BuilderIcons (val)
    local u1 = useCreationController()
    local v1 = useTokens()
    local v2 = useDeviceInsets()
    local u8 = useToggleState(false)
    local v3 = useLocalization({discard = "Feature.Moments.Action.DiscardChange", keep = "Feature.Moments.Action.KeepEditing"})

    local function fireContinueEditing()
        -- Line: 55
        -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval)
        fireAnalyticsEvent(EventNames.EditingFlowVoiceContinueEditingPressed, makeCreationEventFields.makeVoiceEventFields())
    end

    return React.createElement(
        View,
        {
            tag = "position-top-left anchor-top-left auto-xy",
            ZIndex = 10,
            padding = {
                top = UDim.new(0, v2.top + v1.Padding.Medium),
                left = UDim.new(0, v2.left + v1.Padding.Medium),
            },
        },
        {
            DiscardMenu = React.createElement(
                Menu,
                {
                    isOpen = u8.enabled,
                    side = Foundation.Enums.PopoverSide.Bottom,
                    align = Foundation.Enums.PopoverAlign.Start,
                    onPressedOutside = function()
                        -- Line: 74
                        -- upvalues: u8 (val), fireAnalyticsEvent (upval), EventNames (upval)
                        -- upvalues: makeCreationEventFields (upval)
                        if not u8.enabled then
                            return
                        end

                        u8.disable()
                        fireAnalyticsEvent(EventNames.EditingFlowVoiceContinueEditingPressed, makeCreationEventFields.makeVoiceEventFields())
                    end,
                    onActivated = function(a1)
                        -- Line: 82
                        -- upvalues: u8 (val), u1 (val), fireAnalyticsEvent (upval), EventNames (upval)
                        -- upvalues: makeCreationEventFields (upval)
                        u8.disable()

                        if a1 == "discard" then
                            u1.discardActiveTool()
                            return
                        end

                        if a1 == "keep" then
                            fireAnalyticsEvent(EventNames.EditingFlowVoiceContinueEditingPressed, makeCreationEventFields.makeVoiceEventFields())
                        end
                    end,
                    items = {{id = "discard", text = v3.discard}, {id = "keep", text = v3.keep}},
                },
                {
                    BackButton = React.createElement(
                        View,
                        {
                            tag = "auto-xy padding-small radius-circle",
                            onActivated = function()
                                -- Line: 94
                                -- upvalues: fireAnalyticsEvent (upval), EventNames (upval)
                                -- upvalues: makeCreationEventFields (upval), u1 (val), u8 (val)
                                fireAnalyticsEvent(EventNames.EditingFlowVoiceBackButtonPressed, makeCreationEventFields.makeVoiceEventFields())

                                local v1 = u1.getActiveSession(false)
                                local v2 = false

                                if v1 ~= nil then
                                    v2 = v1.getIsDirty(false)
                                end

                                if v2 then
                                    u8.toggle()
                                    return
                                end

                                u1.commitActiveTool()
                            end,
                            stateLayer = {
                                affordance = Foundation.Enums.StateLayerAffordance.Background,
                            },
                        },
                        {
                            BackIcon = React.createElement(
                                Icon,
                                {
                                    name = BuilderIcons.Icon.ChevronLargeLeft,
                                    size = Foundation.Enums.IconSize.Large,
                                    style = v1.Color.Content.Emphasis,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end