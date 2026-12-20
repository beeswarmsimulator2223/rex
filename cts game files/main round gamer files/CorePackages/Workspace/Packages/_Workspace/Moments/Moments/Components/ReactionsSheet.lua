-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.ReactionsSheet
-- Decompile time: 4.85 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)

require(Parent.MomentsTypes)

local React = require(Parent.React)
local FFlagMomentsUseSharedReactions = require(Moments.Flags.FFlagMomentsUseSharedReactions)
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local LocalizationService = game:GetService("LocalizationService")
local Localization = require(Parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local abbreviateCount = Localization.abbreviateCount
local Reaction = if not FFlagMomentsUseSharedReactions then
    MomentsCommon.Components.Reaction
else
    require(Parent.Reactions.Reaction)
local ReactionSize = MomentsCommon.Enums.ReactionSize
local useConfiguration = require(Moments.Hooks.useConfiguration)
local u50 = {title = "Feature.Moments.Label.Reactions"}

return function(a1)
    -- Line: 39
    -- upvalues: useLocalization (val), u50 (val), useConfiguration (val), React (val), View (val), Reaction (val)
    -- upvalues: ReactionSize (val), Text (val), abbreviateCount (val), LocalizationService (val), Sheet (val)
    -- upvalues: Foundation (val)
    -- types: a1: table
    return React.createElement(
        Sheet.Root,
        {
            isOpen = true,
            preferCenterSheet = true,
            onClose = a1.onClose,
            size = Foundation.Enums.DialogSize.Large,
        },
        {
            Header = React.createElement(
                Sheet.Header,
                nil,
                {
                    Title = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-heading-small content-emphasis",
                            Text = (useLocalization(u50)).title,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                Sheet.Content,
                if not (useConfiguration("android_tv_enabled", false)) then nil else {Selectable = false},
                {
                    ReactionsContainer = React.createElement(
                        View,
                        {
                            tag = "row wrap align-y-center gap-small size-full-0 auto-y padding-bottom-large",
                        },
                        (React.useMemo(
                            function()
                                -- Line: 43
                                -- upvalues: a1 (val), React (upval), View (upval), Reaction (upval)
                                -- upvalues: ReactionSize (upval), Text (upval), abbreviateCount (upval)
                                -- upvalues: LocalizationService (upval)
                                local createElement, reaction, v1, v2
                                local v3 = {}

                                for i, v in ipairs(a1.reactionCounts) do
                                    if not (v.count <= 0) then
                                        reaction = v.reaction
                                        createElement = React.createElement
                                        v2 = View
                                        v1 = {
                                            Icon = React.createElement(
                                                Reaction,
                                                {layoutOrder = 1, reactionType = v.reaction, size = ReactionSize.XSmall}
                                            ),
                                            Count = React.createElement(
                                                Text,
                                                {LayoutOrder = 2, tag = "auto-xy text-body-medium content-emphasis", Text = abbreviateCount(v.count, LocalizationService.RobloxLocaleId)}
                                            ),
                                        }
                                        v3[reaction] = (createElement(
                                            v2,
                                            {
                                                tag = "row align-y-center gap-xsmall auto-xy padding-xsmall",
                                                LayoutOrder = i,
                                            },
                                            v1
                                        ))
                                    end
                                end

                                return v3
                            end,
                            {a1.reactionCounts}
                        ))
                    ),
                }
            ),
        }
    )
end