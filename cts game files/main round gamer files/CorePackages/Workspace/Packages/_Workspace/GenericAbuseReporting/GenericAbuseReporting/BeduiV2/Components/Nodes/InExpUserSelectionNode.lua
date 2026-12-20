-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.BeduiV2.Components.Nodes.InExpUserSelectionNode
-- Decompile time: 3.52 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local View = Foundation.View

require(GenericAbuseReporting.BeduiV2.Hooks.AbuseSheetFlow.AbuseSheetFlowTypes)

local ListNodeV2 = require(GenericAbuseReporting.BeduiV2.Components.Nodes.ListNodeV2)
local RecentlyLeftBadge = require(GenericAbuseReporting.BeduiV2.Components.Shared.RecentlyLeftBadge)
local recentlyLeftSignals = require(GenericAbuseReporting.BeduiV2.Utils.Signals.recentlyLeftSignals)
local VoiceSpeakingIcon = require(GenericAbuseReporting.BeduiV2.Components.Shared.VoiceSpeakingIcon)
local voiceSpeakingSignals = require(GenericAbuseReporting.BeduiV2.Utils.Signals.voiceSpeakingSignals)

return React.memo(function(a1)
    -- Line: 26
    -- upvalues: Dash (val), voiceSpeakingSignals (val), SignalsReact (val), recentlyLeftSignals (val), React (val)
    -- upvalues: VoiceSpeakingIcon (val), RecentlyLeftBadge (val), View (val), ListNodeV2 (val)
    local trailingAccessories = a1.trailingAccessories
    local v1 = Dash.join(
        a1,
        {trailingAccessories = Dash.None}
    )
    local u11 = voiceSpeakingSignals.useVoiceSpeakingStore()
    local u17 = SignalsReact.useSignalState(recentlyLeftSignals.getRecentlyLeftIds())

    return React.createElement(
        ListNodeV2,
        Dash.join(
            v1,
            {
                renderTrailingAccessory = React.useCallback(
                    function(a1)
                        -- Line: 34
                        -- upvalues: trailingAccessories (val), React (upval), VoiceSpeakingIcon (upval), u11 (val)
                        -- upvalues: u17 (val), RecentlyLeftBadge (upval), View (upval)
                        if trailingAccessories and #trailingAccessories ~= 0 then
                            local v1 = {}

                            for i, j in trailingAccessories do
                                if j.type == "voiceSpeakingIndicator" then
                                    table.insert(
                                        v1,
                                        (React.createElement(
                                            VoiceSpeakingIcon,
                                            {
                                                isSpeakingSignal = u11.getIsSpeaking(a1.id),
                                                layoutOrder = i,
                                            }
                                        ))
                                    )
                                elseif j.type == "recentlyLeftIndicator" and u17[a1.id] then
                                    table.insert(
                                        v1,
                                        (React.createElement(
                                            RecentlyLeftBadge,
                                            {text = j.text, layoutOrder = i}
                                        ))
                                    )
                                end
                            end

                            if next(v1) == nil then
                                return nil
                            end

                            return React.createElement(
                                View,
                                {tag = "row align-y-center gap-small auto-xy"},
                                v1
                            )
                        end

                        return nil
                    end,
                    {trailingAccessories, u11, u17}
                ),
            }
        )
    )
end)