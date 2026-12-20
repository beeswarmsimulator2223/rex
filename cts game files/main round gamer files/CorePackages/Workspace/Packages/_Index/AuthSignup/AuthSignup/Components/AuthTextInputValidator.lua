-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Components.AuthTextInputValidator
-- Decompile time: 13.05 ms

local AuthSignup = script:FindFirstAncestor("AuthSignup")
local Parent = AuthSignup.Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = (require(Parent.RoactServiceTags)).RoactNetworking
local UIBlox = require(Parent.UIBlox)
local useDesignTokens = require(Parent.Style).useDesignTokens
local useStyle = UIBlox.Core.Style.useStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local Foundation = require(Parent.Foundation)
local TextInput = Foundation.TextInput
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AuthCommon = require(Parent.AuthCommon)
local InputValidity = AuthCommon.Enums.InputValidity
local IssueCondition = AuthCommon.Enums.IssueCondition
local UIConstants = AuthCommon.Common.UIConstants
local debounce = require(AuthSignup.Util.debounce)
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagEnableMultiPageSignupV2Updates = SharedFlags.GetFFlagEnableMultiPageSignupV2Updates
local GetFFlagEnableLuafiedRecoveryFlow = SharedFlags.GetFFlagEnableLuafiedRecoveryFlow
local FFlagAuthStrictNilGuards = SharedFlags.FFlagAuthStrictNilGuards

return function(a1)
    -- Line: 69
    -- upvalues: useDesignTokens (val), useTokens (val), useDispatch (val), useRoactService (val), RoactNetworking (val)
    -- upvalues: useStyle (val), React (val), InputValidity (val), debounce (val)
    -- upvalues: GetFFlagEnableLuafiedRecoveryFlow (val), IssueCondition (val)
    -- upvalues: GetFFlagEnableMultiPageSignupV2Updates (val), FFlagAuthStrictNilGuards (val), UIConstants (val)
    -- upvalues: useLocalization (val), Text (val), StyledTextLabel (val), TextInput (val)
    -- types: a1: table
    local v1 = useDesignTokens()
    local v2 = useTokens()
    local u6 = useDispatch()
    local u9 = useRoactService(RoactNetworking)
    local v3 = useStyle()
    local u15, u16 = React.useState("")
    local u20, u21 = React.useState("")
    local u27, u28 = React.useState(a1.validator.getDefaultIssues())
    local u32, u33 = React.useState(true)
    local u38, u39 = React.useState(InputValidity.Unvalidated)
    local v4, u44 = React.useState(nil)
    local u48, u49 = React.useState(false)
    local u59 = React.useCallback(
        debounce(
            function(a1) -- Line: 88; upvalues: u21 (val); types: a1: string
                u21(a1)
            end,
            a1.debounceTime or 0.5
        ),
        {u21}
    )
    local v5 = {u15}

    React.useEffect(
        function() -- Line: 93; upvalues: u20 (val), u15 (val), u59 (val)
            if u20 ~= u15 then
                u59(u15)
            end
        end,
        v5
    )

    local v6 = {u20}

    if GetFFlagEnableLuafiedRecoveryFlow() then
        local validationDependencies = a1.validationDependencies

        if validationDependencies then
            v5 = #validationDependencies

            for i = 1, v5 do
                v6[#v6 + 1] = validationDependencies[i]
            end
        end
    end

    React.useEffect(
        function()
            -- Line: 109
            -- upvalues: u20 (val), u39 (val), InputValidity (upval), u28 (val), a1 (val), u6 (val), u9 (val), u27 (val)
            -- upvalues: u15 (val), u16 (val)
            if #u20 ~= 0 then
                (u6((a1.validator.validateFunction(u9, u20, u27, a1.validatorAdditionalProps)))):andThen(function(a1_2)
                    -- Line: 118
                    -- upvalues: InputValidity (upval), u15 (upval), a1 (upval), u28 (upval), u39 (upval), u16 (upval)
                    local Valid = if not a1_2.InputValid then
                        InputValidity.Invalid
                    else
                        InputValidity.Valid

                    if u15 == a1_2.Input and a1.onTextChanged then
                        a1.onTextChanged(a1_2.Input, Valid)
                    end

                    u28(a1_2.IssueCondition)
                    u39(Valid)
                    u16(a1_2.Input)
                end)
                return
            end

            u39(InputValidity.Unvalidated)
            u28(a1.validator.getDefaultIssues())
        end,
        v6
    )

    local v7 = {u38}
    React.useEffect(
        function()
            -- Line: 134
            -- upvalues: u38 (val), InputValidity (upval), u44 (val), a1 (val), u27 (val), IssueCondition (upval)
            if u38 ~= InputValidity.Invalid then
                u44(nil)
                return
            end

            local v1 = nil

            if not a1.validatorIssuePriorityList then
                for k, v in pairs(u27) do
                    if v == IssueCondition.Problematic then
                        v1 = k
                        break
                    end
                end
            else
                for i, i2 in ipairs(a1.validatorIssuePriorityList) do
                    if u27[i2] == IssueCondition.Problematic then
                        if i2 == nil then
                            u44(nil)
                            return
                        end

                        if a1.onErrorShown then
                            a1.onErrorShown(v1)
                        end

                        if a1.validatorIssueMessageList then
                            u44(a1.validatorIssueMessageList[v1])
                            return
                        end

                        u44(a1.validator.getIssueMessageList()[v1])

                        return
                    end
                end
            end

            if v1 == nil then
                u44(nil)
                return
            end

            if a1.onErrorShown then
                a1.onErrorShown(v1)
            end

            if a1.validatorIssueMessageList then
                u44(a1.validatorIssueMessageList[v1])
                return
            end

            u44(a1.validator.getIssueMessageList()[v1])
        end,
        v7
    )

    v7 = {u48}
    React.useEffect(
        function()
            -- Line: 175
            -- upvalues: GetFFlagEnableMultiPageSignupV2Updates (upval), u48 (val), a1 (val)
            -- upvalues: FFlagAuthStrictNilGuards (upval), u49 (val)
            if GetFFlagEnableMultiPageSignupV2Updates() and u48 then
                local textBoxRef = a1.textBoxRef

                if not FFlagAuthStrictNilGuards then
                    if textBoxRef.current and textBoxRef.current.focus then
                        textBoxRef.current.focus()
                    end
                elseif textBoxRef and typeof(textBoxRef) == "table" and textBoxRef.current then
                    textBoxRef.current.focus()
                end

                u49(false)
            end
        end,
        v7
    )

    local function v8(a1_2)
        -- Line: 196
        -- upvalues: a1 (val), InputValidity (upval), u39 (val), u16 (val)
        -- types: a1_2: string
        a1.onTextChanged(a1_2, InputValidity.Unvalidated)
        u39(InputValidity.Unvalidated)
        u16(a1_2)
    end

    local function getTextInputType() -- Line: 202; upvalues: a1 (val), u32 (val)
        if a1.textInputType ~= Enum.TextInputType.Password then
            return a1.textInputType
        end

        if u32 then
            return Enum.TextInputType.Password
        end

        return Enum.TextInputType.PasswordShown
    end

    local function getShowPasswordIconButton()
        -- Line: 212
        -- upvalues: a1 (val), u32 (val), UIConstants (upval), u33 (val), GetFFlagEnableMultiPageSignupV2Updates (upval)
        -- upvalues: u49 (val)
        if a1.textInputType ~= Enum.TextInputType.Password then
            return nil, nil
        end

        if u32 then
            return UIConstants.HIDE_PASSWORD_ICON,
                function()
                    -- Line: 216
                    -- upvalues: u33 (upval), GetFFlagEnableMultiPageSignupV2Updates (upval), u49 (upval)
                    u33(false)

                    if GetFFlagEnableMultiPageSignupV2Updates() then
                        u49(true)
                    end
                end
        end

        return UIConstants.SHOW_PASSWORD_ICON,
            function()
                -- Line: 224
                -- upvalues: u33 (upval), GetFFlagEnableMultiPageSignupV2Updates (upval), u49 (upval)
                u33(true)

                if GetFFlagEnableMultiPageSignupV2Updates() then
                    u49(true)
                end
            end
    end

    local v9 = useLocalization({errorText = v4})
    local v10, v11 = getShowPasswordIconButton()
    local v12 = if u38 ~= InputValidity.Invalid or not GetFFlagEnableLuafiedRecoveryFlow() then
        if u38 ~= InputValidity.Invalid then
            nil
        else
            React.createElement(
                StyledTextLabel,
                {
                    textWrapped = true,
                    text = v9.errorText or "",
                    fontStyle = v3.Font.BodySmall,
                    colorStyle = v3.Theme.Alert,
                    automaticSize = Enum.AutomaticSize.XY,
                }
            )
    else
        if a1.useFoundationTextForIssue then
            React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, v2.Size.Size_200),
                },
                {
                    IssuePadding = React.createElement(
                        "UIPadding",
                        {PaddingTop = UDim.new(0, a1.foundationIssueTextPadding or 0)}
                    ),
                    IssueText = React.createElement(
                        Text,
                        {
                            Text = v9.errorText or "",
                            fontStyle = v2.Typography.CaptionSmall,
                            textStyle = v2.Color.System.Alert,
                            Size = UDim2.new(1, 0, 0, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Center,
                        }
                    ),
                }
            )
        else
            if u38 ~= InputValidity.Invalid then
                nil
            else
                React.createElement(
                    StyledTextLabel,
                    {
                        textWrapped = true,
                        text = v9.errorText or "",
                        fontStyle = v3.Font.BodySmall,
                        colorStyle = v3.Theme.Alert,
                        automaticSize = Enum.AutomaticSize.XY,
                    }
                )
    local Size_100 = v1.Size.Size_100

    if GetFFlagEnableLuafiedRecoveryFlow() then
        Size_100 = a1.customPadding or v1.Size.Size_100
    end

    local createElement_5 = React.createElement
    local v13 = {
        BackgroundTransparency = 1,
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v14 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, Size_100),
                HorizontalFlex = Enum.UIFlexAlignment.Fill,
            }
        ),
    }
    local createElement_7 = React.createElement
    local v15 = {
        LayoutOrder = 1,
        label = "",
        textInputType = if a1.textInputType ~= Enum.TextInputType.Password then
            a1.textInputType
        else
            if not u32 then
                Enum.TextInputType.PasswordShown
            else
                Enum.TextInputType.Password,
        width = UDim.new(1, 0),
        text = a1.initialText or "",
        placeholder = a1.placeholder,
        onChanged = v8,
    }
    v15.iconTrailing = if not GetFFlagEnableLuafiedRecoveryFlow() then
        if not v10 or not v11 then nil else {name = v10, onActivated = v11}
    else
        if a1.hideIconButton or not v10 or not v11 then nil else {name = v10, onActivated = v11}
    local v16 = false

    if u38 == InputValidity.Invalid then
        v16 = #u15 > 0
    end

    v15.hasError = v16
    v15.textBoxRef = a1.textBoxRef
    v15.size = a1.size
    v14.TextInputBox = createElement_7(TextInput, v15)
    v14.IssueWrapper = React.createElement(
        "Frame",
        {
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, GetFFlagEnableLuafiedRecoveryFlow() and a1.issueHeight or v1.Size.Size_400),
        },
        {Issue = v12}
    )

    return createElement_5("Frame", v13, v14)
end