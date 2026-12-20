-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.Questions.ThumbsQuestion
-- Decompile time: 11.04 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Icon = Foundation.Icon
local IconVariant = Foundation.Enums.IconVariant
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View

require(OnPlatformSurveys.Types.InlineSurveyTypes)

local u23 = {}
local u24 = {{id = "1", icon = "thumb-down"}, {id = "2", icon = "thumb-up"}}

local function findChoice(a1, a2) -- Line: 44; upvalues: u23 (val); types: a2: string
    for i, j in a1.choices or u23 do
        if j.id == a2 then
            return j
        end
    end

    return nil
end

return React.memo(function(a1)
    -- Line: 53
    -- upvalues: useTokens (val), React (val), u24 (val), u23 (val), View (val), Icon (val), IconVariant (val)
    -- upvalues: Text (val)
    -- types: a1: table
    local Filled, choices, createElement_2, createElement_3, createElement_5, id, v1, v2, v3, v4, v5, v6, v7
    local v8 = useTokens()
    local question = a1.question
    local answer = a1.answer
    local u7 = a1.isDisabled == true
    local v9 = if answer.choiceIds == nil then nil else answer.choiceIds[1]
    local v10, u245 = React.useState(nil)
    local Color3 = v8.Color.Content.Default.Color3
    local v11 = {}
    local v12 = nil
    local v13 = nil

    for i, j in u24, v12, v13 do
        id = j.id
        choices = question.choices or u23
        v3 = nil

        for k, n in choices, nil, v3 do
            if n.id == id then
                v1 = n

                if v1 ~= nil then
                    if v9 == j.id then
                        u73 = true
                    else
                        local u73 = false
                    end

                    v2 = v10 == j.id
                    v3 = "Cell_" .. j.id
                    createElement_2 = React.createElement
                    v4 = {}
                    createElement_3 = React.createElement
                    v5 = {
                        Size = UDim2.fromOffset(76, 76),
                        BackgroundTransparency = 1,
                        Text = "",
                        AutoButtonColor = false,
                        Active = not u7,
                        Selectable = not u7,
                        LayoutOrder = 1,
                    }
                    v5[React.Tag] = "data-testid=thumb-" .. j.id

                    v5[React.Event.Activated] = function()
                        -- Line: 91
                        -- upvalues: u7 (val), a1 (val), u73 (val), j (val)
                        if u7 then
                            return
                        end

                        a1.onAnswerChanged({choiceIds = if not u73 then {j.id} else {}})
                    end

                    v5[React.Event.MouseEnter] = function() -- Line: 100; upvalues: u245 (val), j (val)
                        u245(j.id)
                    end

                    v5[React.Event.MouseLeave] = function() -- Line: 103; upvalues: u245 (val), j (val)
                        u245(function(a1) -- Line: 104; upvalues: j (upval); types: a1: string?
                            if a1 == j.id then
                                return nil
                            end

                            return a1
                        end)
                    end

                    v6 = {
                        Backplate = React.createElement(
                            View,
                            {
                                tag = "size-full radius-circle",
                                ZIndex = 1,
                                backgroundStyle = {
                                    Color3 = Color3,
                                    Transparency = if not u73 then if not v2 then 0.92 else 0.85 else 0.75,
                                },
                            }
                        ),
                    }
                    createElement_5 = React.createElement
                    v7 = {size = 40, ZIndex = 2, name = j.icon}
                    Filled = if not u73 then IconVariant.Regular else IconVariant.Filled
                    v7.variant = Filled
                    v7.AnchorPoint = Vector2.new(0.5, 0.5)
                    v7.Position = UDim2.fromScale(0.5, 0.5)
                    v6.Icon = createElement_5(Icon, v7)
                    v4.Button = createElement_3("TextButton", v5, v6)
                    v4.Label = React.createElement(
                        Text,
                        {
                            tag = "auto-xy text-body-medium text-align-x-center content-default",
                            LayoutOrder = 2,
                            Text = v1.label,
                        }
                    )
                    v11[v3] = (createElement_2(
                        View,
                        {tag = "col align-x-center gap-small auto-xy", LayoutOrder = i},
                        v4
                    ))
                end

                break
            end
        end

        v1 = nil

        if v1 ~= nil then
            if v9 == j.id then
                u73 = true
            else
                local u73 = false
            end

            v2 = v10 == j.id
            v3 = "Cell_" .. j.id
            createElement_2 = React.createElement
            v4 = {}
            createElement_3 = React.createElement
            v5 = {
                Size = UDim2.fromOffset(76, 76),
                BackgroundTransparency = 1,
                Text = "",
                AutoButtonColor = false,
                Active = not u7,
                Selectable = not u7,
                LayoutOrder = 1,
            }
            v5[React.Tag] = "data-testid=thumb-" .. j.id

            v5[React.Event.Activated] = function() -- Line: 91; upvalues: u7 (val), a1 (val), u73 (val), j (val)
                if u7 then
                    return
                end

                a1.onAnswerChanged({choiceIds = if not u73 then {j.id} else {}})
            end

            v5[React.Event.MouseEnter] = function() -- Line: 100; upvalues: u245 (val), j (val)
                u245(j.id)
            end

            v5[React.Event.MouseLeave] = function() -- Line: 103; upvalues: u245 (val), j (val)
                u245(function(a1) -- Line: 104; upvalues: j (upval); types: a1: string?
                    if a1 == j.id then
                        return nil
                    end

                    return a1
                end)
            end

            v6 = {
                Backplate = React.createElement(
                    View,
                    {
                        tag = "size-full radius-circle",
                        ZIndex = 1,
                        backgroundStyle = {
                            Color3 = Color3,
                            Transparency = if not u73 then if not v2 then 0.92 else 0.85 else 0.75,
                        },
                    }
                ),
            }
            createElement_5 = React.createElement
            v7 = {size = 40, ZIndex = 2, name = j.icon}
            Filled = if not u73 then IconVariant.Regular else IconVariant.Filled
            v7.variant = Filled
            v7.AnchorPoint = Vector2.new(0.5, 0.5)
            v7.Position = UDim2.fromScale(0.5, 0.5)
            v6.Icon = createElement_5(Icon, v7)
            v4.Button = createElement_3("TextButton", v5, v6)
            v4.Label = React.createElement(
                Text,
                {
                    tag = "auto-xy text-body-medium text-align-x-center content-default",
                    LayoutOrder = 2,
                    Text = v1.label,
                }
            )
            v11[v3] = (createElement_2(
                View,
                {tag = "col align-x-center gap-small auto-xy", LayoutOrder = i},
                v4
            ))
        end
    end

    return React.createElement(
        View,
        {tag = "row flex-around align-y-top size-full-0 auto-y", LayoutOrder = a1.layoutOrder},
        v11
    )
end)