-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AmpV2Wizard.AmpV2Wizard.UnknownNodeDebugView
-- Decompile time: 6.71 ms

local AmpV2Wizard = script:FindFirstAncestor("AmpV2Wizard")
local Parent = AmpV2Wizard.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Dialog = Foundation.Dialog
local ButtonVariant = Foundation.Enums.ButtonVariant
local DialogSize = Foundation.Enums.DialogSize

require(AmpV2Wizard.Types)

local function formatValue(a1) -- Line: 41; upvalues: HttpService (val)
    if type(a1) ~= "table" then
        return (tostring(a1))
    end

    local success, err = pcall(function() -- Line: 43; upvalues: HttpService (upval), a1 (val)
        return HttpService:JSONEncode(a1)
    end)

    if success then
        return err
    end

    return (tostring(a1))
end

local function formatDetails(a1) -- Line: 51; upvalues: HttpService (val); types: a1: table?
    local err, success, v1

    if a1 == nil then
        return "(no details)"
    end

    local v2 = {}

    for i in a1 do
        table.insert(v2, i)
    end

    if #v2 == 0 then
        return "(no details)"
    end

    table.sort(v2)

    local v3 = {}
    local v4 = nil
    local v5 = nil

    for j, k in v2, v4, v5 do
        local u37 = a1[k]

        if type(u37) ~= "table" then
            v1 = tostring(u37)
        else
            success, err = pcall(function() -- Line: 43; upvalues: HttpService (upval), u37 (val)
                return HttpService:JSONEncode(u37)
            end)
            v1 = if not success then tostring(u37) else err
        end

        table.insert(v3, (("%*: %*"):format(k, v1)))
    end

    return table.concat(v3, "\n")
end

local function sortedOutcomes(a1) -- Line: 72; types: a1: table?
    local v1 = {}

    if a1 ~= nil then
        for i in a1 do
            table.insert(v1, i)
        end

        table.sort(v1)
    end

    return v1
end

return function(a1)
    -- Line: 83
    -- upvalues: React (val), ButtonVariant (val), Dialog (val), DialogSize (val), formatDetails (val)
    -- types: a1: table
    local report = a1.report
    local transitions = a1.transitions
    local u3 = {}

    if transitions ~= nil then
        for i in transitions do
            table.insert(u3, i)
        end

        table.sort(u3)
    end

    return React.createElement(
        Dialog.Root,
        {size = DialogSize.Medium},
        {
            Title = React.createElement(
                Dialog.Title,
                {text = ("Unrenderable node: %*"):format(a1.nodeType)}
            ),
            Content = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Details = React.createElement(
                        Dialog.Text,
                        {LayoutOrder = 1, Text = formatDetails(a1.details)}
                    ),
                    NoOutcomes = if #u3 ~= 0 then
                        nil
                    else
                        React.createElement(
                            Dialog.Text,
                            {Text = "(no outcomes declared)", LayoutOrder = 2}
                        ),
                }
            ),
            Actions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    actions = React.useMemo(
                        function() -- Line: 89; upvalues: u3 (val), a1 (val), ButtonVariant (upval), report (val)
                            local Emphasis, v1, v2
                            local v3 = {}
                            local v4 = nil
                            local v5 = nil

                            for i, j in u3, v4, v5 do
                                v1 = a1.transitions[j]
                                v2 = {text = ("%* (%*)"):format(j, v1.kind)}
                                Emphasis = if i ~= 1 then
                                    ButtonVariant.Standard
                                else
                                    ButtonVariant.Emphasis
                                v2.variant = Emphasis

                                function v2.onActivated() -- Line: 96; upvalues: report (upval), j (val)
                                    if report ~= nil then
                                        report(j)
                                    end
                                end

                                table.insert(v3, v2)
                            end

                            return v3
                        end,
                        {table.concat(u3, ","), a1.transitions, report}
                    ),
                }
            ),
        }
    )
end