-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserAgreements.UserAgreements.Components.UserAgreementsList
-- Decompile time: 41.11 ms

local Parent = script.Parent.Parent
local dependencies = require(Parent.dependencies)
local UserAgreementUtils = require(Parent.UserAgreementUtils)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local Foundation = dependencies.Foundation
local Checkbox = Foundation.Checkbox
local Text = Foundation.Text
local Icon = Foundation.Icon
local Enums = Foundation.Enums
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local withLocalization = dependencies.Localization.withLocalization
local withStyle = UIBlox.Core.Style.withStyle
local t = dependencies.t
local FitFrame = dependencies.FitFrame
local UserAgreementsListItem = require(script.Parent.UserAgreementsListItem)
local FFlagEnableModularizedUserAgreementsList = dependencies.SharedFlags.FFlagEnableModularizedUserAgreementsList
local GetFFlagVngTOSRevisedEnabled = dependencies.SharedFlags.GetFFlagVngTOSRevisedEnabled
local u39 = game:DefineFastFlag("AgreementItemsOrderFixEnabled", false)
local v1 = Roact.PureComponent:extend("UserAgreementsList")
v1.validateProps = t.strictInterface({
    LayoutOrder = t.optional(t.integer),
    agreements = t.array(
        t.strictInterface({
            id = t.string,
            agreementType = t.string,
            clientType = t.string,
            displayUrl = t.string,
            regulationType = t.string,
            agreementBodyText = t.optional(t.string),
        })
    ),
    checkBoxStates = t.optional(t.map(t.string, t.boolean)),
    setCheckBoxStates = t.optional(t.callback),
    separateRequiredOptional = t.optional(t.boolean),
    margin = t.optional(
        t.strictInterface({
            top = t.integer,
            right = t.integer,
            bottom = t.integer,
            left = t.integer,
        })
    ),
    verticalSpaceOffset = t.optional(t.integer),
    isAgreeAllChecked = t.optional(t.boolean),
    useScrollableFrame = t.optional(t.boolean),
    disableInnerScrolling = t.optional(t.boolean),
    useMutedCheckboxText = t.optional(t.boolean),
    useExternalLinkArrowForAgreementRows = t.optional(t.boolean),
    agreementTitleKeys = t.optional(t.map(t.string, t.string)),
    agreementTypeOrder = t.optional(t.map(t.string, t.integer)),
    listItemHeight = t.optional(t.integer),
    horizontalPadding = t.optional(t.integer),
    checkboxLabelGap = t.optional(t.integer),
    useLabelMediumSectionTitles = t.optional(t.boolean),
    useContrastUncheckedCheckbox = t.optional(t.boolean),
    useChevronArrow = t.optional(t.boolean),
    useBoldTitle = t.optional(t.boolean),
    requiredSectionEndRef = t.optional(t.union(t.table, t.callback)),
})
v1.defaultProps = {margin = FitFrame.Rect.square(0)}

function shouldCreateRowsForAgreementType(a1, a2) -- Line: 76
    local v1 = string.find(a1.agreementType:lower(), "optional")

    if (tostring(a2)) == tostring("REQUIRED") and not v1 then
        return true
    end

    if (tostring(a2)) == tostring("OPTIONAL") and v1 then
        return true
    end

    return false
end

function updateTable(a1, a2, a3) -- Line: 91
    local v1 = table.clone(a1)
    v1[a2] = a3

    return v1
end

function sortAgreementsByType(a1, a2) -- Line: 97
    local u2 = {}

    for i, v in ipairs(a1) do
        u2[v] = i
    end

    local v1 = table.clone(a1)
    table.sort(
        v1,
        function(a1, a2_2) -- Line: 104; upvalues: a2 (val), u2 (val)
            local v1 = a2[a1.agreementType] or (1 / 0)
            local v2 = a2[a2_2.agreementType] or (1 / 0)

            if v1 ~= v2 then
                return v1 < v2
            end

            return u2[a1] < u2[a2_2]
        end
    )

    return v1
end

local function createContrastStrokeCheckbox(a1, a2, a3) -- Line: 115; upvalues: Roact (val), Icon (val), Enums (val)
    local Color3_2 = a1.Color.Stroke.Default.Color3
    local Background = a1.Color.ActionSubEmphasis.Background
    local createElement = Roact.createElement
    local v1 = {Size = UDim2.fromOffset(a1.Size.Size_600, a1.Size.Size_600)}
    local Color3_3 = if not a2 then Color3.new(1, 1, 1) else Background.Color3
    v1.BackgroundColor3 = Color3_3
    v1.BackgroundTransparency = if not a2 then 1 else Background.Transparency
    v1.AutoButtonColor = false
    v1.BorderSizePixel = 0
    v1[Roact.Event.Activated] = a3

    return createElement(
        "ImageButton",
        v1,
        {
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, a1.Radius.Small)}
            ),
            UIStroke = Roact.createElement(
                "UIStroke",
                {
                    Thickness = 1,
                    Color = if not a2 then Color3_2 else Background.Color3,
                    Transparency = if not a2 then 0.6 else Background.Transparency,
                }
            ),
            Check = if not a2 then
                nil
            else
                Roact.createElement(
                    Icon,
                    {
                        name = Enums.IconName.Check,
                        size = Enums.IconSize.Small,
                        style = a1.Color.ActionSubEmphasis.Foreground,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.fromScale(0.5, 0.5),
                    }
                ),
        }
    )
end

function v1:getListItemsWithCheckBoxes(a2, a3, a4, a5, a6, a7)
    -- Line: 148
    -- upvalues: UserAgreementUtils (val), Roact (val), createContrastStrokeCheckbox (val), Checkbox (val)
    -- upvalues: UserAgreementsListItem (val), GetFFlagVngTOSRevisedEnabled (val), FitFrame (val)
    local agreementTitleKeys, createElement, createElement_3, createElement_7, v1, v2, v3, v4, v5, v6, v7
    local v8 = {}

    if not self.props.agreementTypeOrder then
        for k, v in pairs(self.props.agreements) do
            table.insert(v8, v)
        end
    else
        v8 = sortAgreementsByType(self.props.agreements, self.props.agreementTypeOrder)
    end

    local v9 = a3
    local horizontalPadding = self.props.horizontalPadding or a5.Size.Size_600
    local checkboxLabelGap = self.props.checkboxLabelGap or a5.Size.Size_400
    local v10 = self.props.listItemHeight or 55
    local v11 = horizontalPadding + a5.Size.Size_600
    local v12 = if not self.props.listItemHeight then 0 else -a5.Size.Size_600
    local v13 = {}
    local v14 = {}

    for i, i2 in ipairs(v8) do
        if not UserAgreementUtils.CheckAgreementTypeExists(i2.agreementType) then
            table.insert(v14, i2)
        else
            table.insert(v13, i2)
        end
    end

    local v15 = {true, false}
    local v16 = {}

    for i3, j in ipairs({v13, v14}) do
        for i4, k2 in ipairs(j) do
            v1 = v15[i3]
            local u125 = a6[k2.id]

            if shouldCreateRowsForAgreementType(k2, a4) then
                v9 = v9 + 1
                v2 = "Item." .. k2.id
                createElement = Roact.createElement
                v3 = {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                    LayoutOrder = v9,
                }
                v4 = {
                    Layout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                createElement_3 = Roact.createElement
                v5 = {BackgroundTransparency = 1, LayoutOrder = 0, Size = UDim2.new(0, v11, 1, 0)}
                v6 = {
                    Padding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, horizontalPadding),
                            PaddingTop = UDim.new(0, if not self.props.listItemHeight then a5.Size.Size_300 else 0),
                        }
                    ),
                    Layout = if not self.props.listItemHeight then
                        nil
                    else
                        Roact.createElement(
                            "UIListLayout",
                            {VerticalAlignment = Enum.VerticalAlignment.Center}
                        ),
                }
                v7 = if not self.props.useContrastUncheckedCheckbox then
                    Roact.createElement(
                        Checkbox,
                        {
                            label = "",
                            Size = UDim2.new(1, 0, 1, 0),
                            isChecked = u125,
                            onActivated = function() -- Line: 236; upvalues: u125 (val), a6 (val), k2 (val), a7 (val)
                                local v1 = not u125
                                a7(updateTable(a6, k2.id, v1), k2.id, v1)
                            end,
                        }
                    )
                else
                    createContrastStrokeCheckbox(
                        a5,
                        u125,
                        function() -- Line: 225; upvalues: u125 (val), a6 (val), k2 (val), a7 (val)
                            local v1 = not u125
                            a7(updateTable(a6, k2.id, v1), k2.id, v1)
                        end
                    )
                v6.Checkbox = v7
                v4.CheckboxFrame = createElement_3("Frame", v5, v6)
                createElement_7 = Roact.createElement
                v5 = {
                    hideLink = true,
                    checkBoxPresent = true,
                    LayoutOrder = v9,
                    Size = if GetFFlagVngTOSRevisedEnabled() then nil else UDim2.new(1, v12, 0, v10),
                    minHeight = if not GetFFlagVngTOSRevisedEnabled() then nil else v10,
                    widthOffset = if not GetFFlagVngTOSRevisedEnabled() then nil else v12,
                    agreement = k2,
                }
                agreementTitleKeys = self.props.agreementTitleKeys
                    and self.props.agreementTitleKeys[k2.agreementType]
                v5.agreementTitleKey = agreementTitleKeys
                v5.agreementTypeExists = v1
                v5.margin = FitFrame.Rect.quad(0, horizontalPadding, 0, checkboxLabelGap)
                v5.useMutedText = self.props.useMutedCheckboxText
                v5.useExternalLinkArrow = self.props.useExternalLinkArrowForAgreementRows
                v4.AgreementRow = createElement_7(UserAgreementsListItem, v5)
                v16[v2] = (createElement("Frame", v3, v4))
            end
        end
    end

    return v16
end

function getTableCount(a1) -- Line: 271
    local v1 = 0

    for k in pairs(a1) do
        v1 = v1 + 1
    end

    return v1
end

function setLayoutOrder(a1, a2) -- Line: 280
    assert(type(a2) == "number", "Expected 'start' to be a number")

    local v1 = 0
    local v2 = {}

    for k, v in pairs(a1) do
        for k2 in pairs(v.props) do
            if k2 == "LayoutOrder" then
                v1 = v1 + 1
                v.props.LayoutOrder = v3 + v1

                table.insert(v2, v)
            end
        end
    end

    return v2
end

local function setLayoutOrderPreservingExistingOrder(a1, a2) -- Line: 298; types: a2: number
    local v1 = {}

    for k, v in pairs(a1) do
        if v.props and v.props.LayoutOrder ~= nil then
            table.insert(v1, v)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 305
            return a1.props.LayoutOrder < a2.props.LayoutOrder
        end
    )

    for i, i2 in ipairs(v1) do
        i2.props.LayoutOrder = a2 + i
    end

    return a1
end

function v1:getListItems(a2)
    -- Line: 315
    -- upvalues: UserAgreementUtils (val), u39 (val), Roact (val), UserAgreementsListItem (val)
    -- upvalues: GetFFlagVngTOSRevisedEnabled (val), FitFrame (val)
    local v1, v2
    local margin = self.props.margin
    local v3 = {}
    local v4 = {}

    for i, v in ipairs(self.props.agreements) do
        if not UserAgreementUtils.CheckAgreementTypeExists(v.agreementType) then
            table.insert(v4, v)
        else
            table.insert(v3, v)
        end
    end

    local v5 = {true, false}
    local v6 = 0
    local v7 = {}
    local v8 = self

    for i2, i3 in ipairs({v3, v4}) do
        for i4, j in ipairs(i3) do
            v1 = v5[i2]
            v6 = v6 + 1

            if not u39 then
                v2 = "Item." .. j.id
                v7[v2] = (Roact.createElement(
                    UserAgreementsListItem,
                    {
                        LayoutOrder = v6,
                        Size = if GetFFlagVngTOSRevisedEnabled() then nil else UDim2.new(1, 0, 0, 55),
                        minHeight = if not GetFFlagVngTOSRevisedEnabled() then nil else 55,
                        agreement = j,
                        agreementTypeExists = v1,
                        margin = FitFrame.Rect.quad(0, margin.right, 0, margin.left),
                        useChevronArrow = v8.props.useChevronArrow,
                        useBoldTitle = v8.props.useBoldTitle,
                    }
                ))
            else
                table.insert(
                    v7,
                    (Roact.createElement(
                        UserAgreementsListItem,
                        {
                            LayoutOrder = v6,
                            Size = if GetFFlagVngTOSRevisedEnabled() then nil else UDim2.new(1, 0, 0, 55),
                            minHeight = if not GetFFlagVngTOSRevisedEnabled() then nil else 55,
                            agreement = j,
                            agreementTypeExists = v1,
                            margin = FitFrame.Rect.quad(0, margin.right, 0, margin.left),
                            useChevronArrow = v8.props.useChevronArrow,
                            useBoldTitle = v8.props.useBoldTitle,
                        }
                    ))
                )
            end
        end
    end

    return v7
end

function v1:checkBoxPropsExist() -- Line: 370
    local v1 = false

    if self.props.checkBoxStates ~= nil then
        v1 = false

        if self.props.setCheckBoxStates ~= nil then
            v1 = self.props.isAgreeAllChecked ~= nil
        end
    end

    return v1
end

function v1:shouldReturnScrollableFrame() -- Line: 376; upvalues: FFlagEnableModularizedUserAgreementsList (val)
    local useScrollableFrame = self.props.useScrollableFrame
    return FFlagEnableModularizedUserAgreementsList and (useScrollableFrame or false)
end

function v1.render(a1)
    -- Line: 381
    -- upvalues: withStyle (val), Roact (val), FitFrame (val), setLayoutOrderPreservingExistingOrder (val)
    -- upvalues: withLocalization (val), Text (val), normalizeFontFace (val)
    return withStyle(function(a1_2)
        -- Line: 382
        -- upvalues: a1 (val), Roact (upval), FitFrame (upval), setLayoutOrderPreservingExistingOrder (upval)
        -- upvalues: withLocalization (upval), Text (upval), normalizeFontFace (upval)
        local u116, u124, v1
        local Theme = a1_2.Theme
        local LayoutOrder = a1.props.LayoutOrder
        local margin = a1.props.margin
        local u12 = a1:getListItems(Theme)

        if not a1:shouldReturnScrollableFrame() then
            return Roact.createElement(
                FitFrame.FitFrameVertical,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = LayoutOrder,
                    width = UDim.new(1, 0),
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    margin = FitFrame.Rect.quad(margin.top, 0, margin.bottom, 0),
                },
                u12
            )
        end

        local u42 = a1.props.separateRequiredOptional or false
        local v2 = a1.props.verticalSpaceOffset or 0
        local Tokens = a1_2.Tokens
        local v3 = {}

        if not a1:checkBoxPropsExist() then
            v1 = a1:getListItems(Theme)
        else
            v1 = a1:getListItemsWithCheckBoxes(Theme, 0, "REQUIRED", Tokens, a1.props.checkBoxStates, a1.props.setCheckBoxStates)
            v3 = a1:getListItemsWithCheckBoxes(Theme, getTableCount(u12), "OPTIONAL", Tokens, a1.props.checkBoxStates, a1.props.setCheckBoxStates)
        end

        if not a1.props.agreementTypeOrder then
            u116 = setLayoutOrder(v1, 1)
            u124 = setLayoutOrder(v3, getTableCount(u12) + 4)
        else
            u116 = setLayoutOrderPreservingExistingOrder(v1, 1)
            u124 = setLayoutOrderPreservingExistingOrder(v3, getTableCount(u12) + 4)
        end

        local u128 = a1.props.disableInnerScrolling or false
        local u130 = if not u128 then "ScrollingFrame" else "Frame"
        local u131 = {BackgroundTransparency = 1, BorderSizePixel = 0, LayoutOrder = LayoutOrder}
        local v4 = if not u128 then UDim2.new(1, 0, 1, -v2) else UDim2.new(1, 0, 0, 0)
        u131.Size = v4
        u131.AutomaticSize = if not u128 then nil else Enum.AutomaticSize.Y
        u131.ScrollingEnabled = if not u128 then true else nil
        u131.CanvasSize = if not u128 then UDim2.new(1, 0, 1, 0) else nil
        u131.ScrollingDirection = if not u128 then Enum.ScrollingDirection.Y else nil
        u131.ScrollBarThickness = if not u128 then 2 else nil

        return (withLocalization({
            required = "CommonUI.UserAgreements.Popup.Agreement.Required",
            optional = "CommonUI.UserAgreements.Popup.Agreement.Optional",
        })(function(a1_3)
            -- Line: 461
            -- upvalues: Roact (upval), u130 (val), u131 (val), u42 (val), a1 (upval), Tokens (val), u128 (val)
            -- upvalues: Text (upval), a1_2 (val), normalizeFontFace (upval), u116 (ref), u12 (val), u124 (ref)
            local v1, v2
            local createElement = Roact.createElement
            local v3 = {}
            local createElement_2 = Roact.createElement
            local v4 = {SortOrder = Enum.SortOrder.LayoutOrder}
            v3.UIListLayout = createElement_2("UIListLayout", v4)
            local v5 = u42

            if v5 then
                local createElement_3 = Roact.createElement
                v4 = {
                    LayoutOrder = 0,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
                v1 = {
                    Padding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, a1.props.horizontalPadding or Tokens.Size.Size_600),
                            PaddingTop = UDim.new(0, if not u128 then Tokens.Size.Size_200 else 0),
                            PaddingBottom = UDim.new(0, if not a1.props.listItemHeight then Tokens.Size.Size_200 else Tokens.Size.Size_300),
                        }
                    ),
                }
                v2 = if not a1.props.useLabelMediumSectionTitles then
                    Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            Text = a1_3.required,
                            TextSize = Tokens.FontSize.FontSize_400,
                            TextColor3 = Tokens.Color.Content.Emphasis.Color3,
                            TextTransparency = a1_2.Theme.TextDefault.Transparency,
                            FontFace = normalizeFontFace(Tokens.Typography.HeadingSmall.Font),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, 0),
                        }
                    )
                else
                    Roact.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                            Text = a1_3.required,
                        }
                    )
                v1.TextLabel = v2
                v5 = createElement_3("Frame", v4, v1)
            end

            v3.RequiredTitleText = v5
            v3.ItemsRequired = Roact.createFragment(u116)

            if not a1.props.requiredSectionEndRef then
                v5 = nil
            else
                local createElement_7 = Roact.createElement
                v4 = {
                    LayoutOrder = getTableCount(u12) + 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                }
                v4[Roact.Ref] = a1.props.requiredSectionEndRef
                v5 = createElement_7("Frame", v4)
            end

            v3.RequiredSectionEnd = v5
            v5 = u42

            if v5 then
                local createElement_8 = Roact.createElement
                v4 = {
                    BackgroundTransparency = 1,
                    LayoutOrder = getTableCount(u12) + 2,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                }
                v1 = {
                    Padding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, a1.props.horizontalPadding or Tokens.Size.Size_600),
                            PaddingTop = UDim.new(0, if not a1.props.listItemHeight then Tokens.Size.Size_200 else Tokens.Size.Size_500),
                            PaddingBottom = UDim.new(0, if not a1.props.listItemHeight then Tokens.Size.Size_200 else Tokens.Size.Size_300),
                        }
                    ),
                }
                v2 = if not a1.props.useLabelMediumSectionTitles then
                    Roact.createElement(
                        "TextLabel",
                        {
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            Text = a1_3.optional,
                            TextSize = Tokens.FontSize.FontSize_400,
                            TextColor3 = Tokens.Color.Content.Emphasis.Color3,
                            TextTransparency = a1_2.Theme.TextDefault.Transparency,
                            FontFace = normalizeFontFace(Tokens.Typography.HeadingSmall.Font),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.new(1, 0, 0, 0),
                        }
                    )
                else
                    Roact.createElement(
                        Text,
                        {
                            tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                            Text = a1_3.optional,
                        }
                    )
                v1.TextLabel = v2
                v5 = createElement_8("Frame", v4, v1)
            end

            v3.OptionalTitleText = v5
            v3.OptionalItems = u42 and Roact.createFragment(u124)

            return createElement(u130, u131, v3)
        end))
    end)
end

return v1