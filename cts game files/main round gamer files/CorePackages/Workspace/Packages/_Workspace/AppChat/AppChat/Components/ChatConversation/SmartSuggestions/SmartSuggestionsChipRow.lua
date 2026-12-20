-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.SmartSuggestions.SmartSuggestionsChipRow
-- Decompile time: 3.92 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Types = require(script.Parent.Types)
local ChipGroup = Foundation.ChipGroup
local ChipGroupVariant = Foundation.Enums.ChipGroupVariant
local ChipSize = Foundation.Enums.ChipSize
local Divider = Foundation.Divider
local View = Foundation.View
local SuggestionType = Types.SuggestionType
local u25 = {}
u25[SuggestionType.GameCard] = Foundation.Enums.IconName.Controller
u25[SuggestionType.StartParty] = Foundation.Enums.IconName.ThreePeople

return React.memo(function(a1)
    -- Line: 44
    -- upvalues: u25 (val), React (val), View (val), Divider (val), ChipGroup (val), ChipSize (val)
    -- upvalues: ChipGroupVariant (val)
    -- types: a1: table
    local v1
    local v2 = {}

    for i, j in a1.suggestions do
        v1 = {
            text = j.display_text,
            leading = u25[j.type],
            onActivated = function() -- Line: 50; upvalues: a1 (val), j (val)
                a1.onActivated(j)
            end,
        }
        v2[i] = v1
    end

    return React.createElement(
        View,
        {
            tag = "col gap-small size-full-0 auto-y clip",
            testId = "SmartSuggestionsChipRow--clip",
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Divider = React.createElement(
                Divider,
                {LayoutOrder = 1, testId = "SmartSuggestionsChipRow--divider"}
            ),
            ChipGroup = React.createElement(
                ChipGroup,
                {
                    LayoutOrder = 2,
                    testId = "SmartSuggestionsChipRow",
                    chips = v2,
                    size = ChipSize.Medium,
                    variant = ChipGroupVariant.Row,
                }
            ),
        }
    )
end)