-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.Components.Generic.TransferAmountOptionChips
-- Decompile time: 9.61 ms

local CurrencyTransfers = script:FindFirstAncestor("CurrencyTransfers")
local Parent = CurrencyTransfers.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Button = Foundation.Button
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local Enums = Foundation.Enums
local GetFFlagCurrencyTransferFlowUIImprovementFix = require(CurrencyTransfers.Flags.GetFFlagCurrencyTransferFlowUIImprovementFix)

return function(a1)
    -- Line: 33
    -- upvalues: React (val), GetFFlagCurrencyTransferFlowUIImprovementFix (val), Button (val), Enums (val)
    -- upvalues: ButtonVariant (val), View (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = "row align-x-center align-y-center gap-small auto-xy padding-y-medium",
            LayoutOrder = a1.layoutOrder or 1,
        },
        {
            ChipsContainer = React.createElement(
                View,
                {tag = "row align-x-center align-y-center gap-small auto-xy"},
                table.unpack(
                    (React.useMemo(
                        function()
                            -- Line: 34
                            -- upvalues: GetFFlagCurrencyTransferFlowUIImprovementFix (upval), a1 (val), React (upval)
                            -- upvalues: Button (upval), Enums (upval), ButtonVariant (upval)
                            local Subtle, Subtle_2, createElement, createElement_2, createElement_4, createElement_5,
                                createElement_6, v1, v2, v3, v4, v5, v6
                            local v7 = {}
                            local v8 = GetFFlagCurrencyTransferFlowUIImprovementFix()

                            for i, v in ipairs(a1.chips) do
                                v6 = a1.selectedAmount == v.amount

                                if not v8 then
                                    createElement_6 = React.createElement
                                    v1 = {
                                        text = v.text,
                                        icon = Enums.IconName.Robux,
                                        onActivated = function() -- Line: 108; upvalues: a1 (upval), v (val)
                                            a1.onChipSelected(v.amount)
                                        end,
                                        LayoutOrder = i,
                                    }
                                    Subtle_2 = if not v6 then
                                        ButtonVariant.Standard
                                    else
                                        ButtonVariant.Subtle
                                    v1.variant = Subtle_2
                                    v1.size = Enums.ChipSize.Medium
                                    v7[i] = (createElement_6(Button, v1))
                                else
                                    createElement = React.createElement
                                    v1 = {
                                        BackgroundTransparency = 1,
                                        AutomaticSize = Enum.AutomaticSize.X,
                                        Size = UDim2.new(0, 0, 0, 52),
                                        LayoutOrder = i,
                                    }
                                    v2 = {}
                                    createElement_2 = React.createElement
                                    v3 = {
                                        BackgroundTransparency = 1,
                                        AutomaticSize = Enum.AutomaticSize.X,
                                        Size = UDim2.new(0, 0, 0, 52),
                                    }
                                    v4 = {
                                        Layout = React.createElement(
                                            "UIListLayout",
                                            {
                                                FillDirection = Enum.FillDirection.Vertical,
                                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                            }
                                        ),
                                    }
                                    createElement_4 = React.createElement
                                    v5 = {text = v.text, icon = Enums.IconName.Robux}
                                    Subtle = if not v6 then
                                        ButtonVariant.Standard
                                    else
                                        ButtonVariant.Subtle
                                    v5.variant = Subtle
                                    v5.size = Enums.ChipSize.Medium

                                    function v5.onActivated() -- Line: 77
                                    end

                                    v4.ChipButton = createElement_4(Button, v5)
                                    v2.ChipFrame = createElement_2("Frame", v3, v4)
                                    createElement_5 = React.createElement
                                    v3 = {
                                        Size = UDim2.new(1, 0, 0, 52),
                                        BackgroundTransparency = 1,
                                        Text = "",
                                        ZIndex = 5,
                                    }

                                    v3[React.Event.Activated] = function() -- Line: 88; upvalues: a1 (upval), v (val)
                                        a1.onChipSelected(v.amount)
                                    end

                                    v3[React.Event.InputBegan] = function(a1_2, a2)
                                        -- Line: 97
                                        -- upvalues: a1 (upval), v (val)
                                        if a2.UserInputType == Enum.UserInputType.Touch then
                                            a1.onChipSelected(v.amount)
                                        end
                                    end

                                    v2.TouchTarget = createElement_5("TextButton", v3)
                                    v7[i] = (createElement("Frame", v1, v2))
                                end
                            end

                            return v7
                        end,
                        {a1.chips, a1.selectedAmount, a1.onChipSelected}
                    ))
                )
            ),
        }
    )
end