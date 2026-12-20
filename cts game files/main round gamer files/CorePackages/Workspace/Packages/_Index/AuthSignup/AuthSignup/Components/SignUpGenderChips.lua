-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Components.SignUpGenderChips
-- Decompile time: 2.12 ms

local Parent = script:FindFirstAncestor("AuthSignup").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AuthCommon = require(Parent.AuthCommon)
local UserGender = AuthCommon.Enums.UserGender
local formatBoldRichText = AuthCommon.Utils.formatBoldRichText
local View = Foundation.View
local Chip = Foundation.Chip
local InputLabel = Foundation.InputLabel
local InputLabelSize = Foundation.Enums.InputLabelSize
local ChipSize = Foundation.Enums.ChipSize
local IconName = Foundation.Enums.IconName

return function(a1)
    -- Line: 27
    -- upvalues: React (val), View (val), InputLabel (val), formatBoldRichText (val), InputLabelSize (val), Chip (val)
    -- upvalues: IconName (val), ChipSize (val), UserGender (val)
    -- types: a1: table
    local onGenderSelected = a1.onGenderSelected
    local createElement = React.createElement
    local v1 = {tag = "col gap-small size-full-0 auto-y", LayoutOrder = a1.LayoutOrder}
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {LayoutOrder = 1}
    local label = if not a1.isLabelBold then a1.label else formatBoldRichText(a1.label)
    v3.Text = label
    v3.RichText = a1.isLabelBold
    v3.size = InputLabelSize.Medium
    v2.Label = createElement_2(InputLabel, v3)
    v2.Options = React.createElement(
        View,
        {tag = "row gap-small auto-xy", LayoutOrder = 2},
        {
            Female = React.createElement(
                Chip,
                {
                    LayoutOrder = 1,
                    testId = "--auth-signup-gender-female",
                    text = a1.femaleText,
                    leading = IconName.HeadFemale,
                    size = ChipSize.Large,
                    isChecked = a1.gender == UserGender.Female,
                    onActivated = function() -- Line: 49; upvalues: onGenderSelected (val), UserGender (upval)
                        onGenderSelected(UserGender.Female)
                    end,
                }
            ),
            Male = React.createElement(
                Chip,
                {
                    LayoutOrder = 2,
                    testId = "--auth-signup-gender-male",
                    text = a1.maleText,
                    leading = IconName.HeadMale,
                    size = ChipSize.Large,
                    isChecked = a1.gender == UserGender.Male,
                    onActivated = function() -- Line: 60; upvalues: onGenderSelected (val), UserGender (upval)
                        onGenderSelected(UserGender.Male)
                    end,
                }
            ),
        }
    )

    return createElement(View, v1, v2)
end