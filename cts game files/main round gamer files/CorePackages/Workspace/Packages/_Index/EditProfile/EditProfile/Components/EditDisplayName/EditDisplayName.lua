-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditDisplayName.EditDisplayName
-- Decompile time: 5.39 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local TextInput = Foundation.TextInput
local IconName = Foundation.Enums.IconName
local TextKeys = require(EditProfile.Common.TextKeys)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Constants = require(EditProfile.Common.Constants)
local useDisplayNameText = require(EditProfile.Hooks.useDisplayNameText)
local LuauPolyfill = require(Parent.LuauPolyfill)
local clearTimeout = LuauPolyfill.clearTimeout
local setTimeout = LuauPolyfill.setTimeout
local AnalyticsServiceV2 = require(EditProfile.Analytics.AnalyticsServiceV2)
local u48 = game:DefineFastInt("MaxDisplayNameCharacters", 20)
local u54 = game:DefineFastInt("MinDisplayNameCharacters", 3)
local u60 = game:DefineFastInt("DisplayNameValidationNetworkDelay", 500)

return function(a1)
    -- Line: 33
    -- upvalues: useLocalization (val), TextKeys (val), useDisplayNameText (val), React (val), setTimeout (val)
    -- upvalues: u60 (val), Constants (val), clearTimeout (val), u54 (val), AnalyticsServiceV2 (val), u48 (val)
    -- upvalues: View (val), Text (val), TextInput (val), IconName (val)
    -- types: a1: table
    local v1 = useLocalization({DisplayNameCaption = TextKeys.DisplayNameCaption})
    local u7 = useDisplayNameText()
    local v2, u12 = React.useState(a1.initialDisplayName)
    local u16, u17 = React.useState(false)
    local v3, u22 = React.useState(u7.displayNameChangeError)
    local u26, u27 = React.useState(false)
    local u34 = React.useRef(
        setTimeout(
            function() -- Line: 42
            end,
            u60
        )
    )
    local v4 = {u16, u26}

    React.useEffect(
        function() -- Line: 44; upvalues: a1 (val), u16 (val), u26 (val)
            if a1.updateErrorState then
                a1.updateErrorState(u16 or u26)
            end
        end,
        v4
    )

    local useEffect_2 = React.useEffect
    v4 = {a1.initialDisplayName}

    useEffect_2(
        function() -- Line: 50; upvalues: u12 (val), a1 (val)
            u12(a1.initialDisplayName)
        end,
        v4
    )

    local function getErrorMessage(a1) -- Line: 54; upvalues: Constants (upval), u7 (val); types: a1: number
        local v1 = {}
        v1[Constants.DisplayNameValidationErrorCodes.TooShort] = u7.nameTooShortError
        v1[Constants.DisplayNameValidationErrorCodes.TooLong] = u7.nameTooLongError
        v1[Constants.DisplayNameValidationErrorCodes.InvalidCharacters] = u7.nameUnsupportedCharsError
        v1[Constants.DisplayNameValidationErrorCodes.Moderated] = u7.nameInappropriateError
        v1[Constants.DisplayNameValidationErrorCodes.Throttled] = u7.nameHasChangedError
        v1[Constants.DisplayNameValidationErrorCodes.InvalidCharacterSetCombination] = u7.displayNameChangeMixedCharactersError
        v1[Constants.DisplayNameValidationErrorCodes.NameNotAvailable] = u7.nameNotAvailableError

        return v1[a1] or u7.displayNameChangeError
    end

    local function textChanged(a1_2)
        -- Line: 67
        -- upvalues: clearTimeout (upval), u34 (val), u12 (val), u17 (val), u27 (val), u54 (upval)
        -- upvalues: AnalyticsServiceV2 (upval), u22 (val), u7 (val), u48 (upval), setTimeout (upval), a1 (val)
        -- upvalues: getErrorMessage (val), u60 (upval)
        -- types: a1_2: string
        clearTimeout(u34.current)

        local u5 = a1_2 or ""
        local v1 = utf8.len(u5) or 0

        u12(u5)
        u17(false)
        u27(false)

        if v1 < u54 then
            AnalyticsServiceV2.sendDisplayNameTooShort(u5)
            u22(u7.nameTooShortError)
            u17(true)

            return
        end

        if u48 < v1 then
            u22(u7.nameTooLongError)
            u17(true)

            return
        end

        u27(true)

        u34.current = setTimeout(
            function()
                -- Line: 88
                -- upvalues: a1 (upval), u5 (ref), u17 (upval), u27 (upval), AnalyticsServiceV2 (upval), u22 (upval)
                -- upvalues: getErrorMessage (upval)
                local v1 = u5
                ;((a1.validateDisplayName(v1)):andThen(function(a1_2)
                    -- Line: 91
                    -- upvalues: u17 (upval), u27 (upval), a1 (upval), u5 (upval)
                    u17(false)
                    u27(false)
                    a1.onDataChange(u5)
                end)):catch(function(a1)
                    -- Line: 96
                    -- upvalues: AnalyticsServiceV2 (upval), u5 (upval), u22 (upval), getErrorMessage (upval)
                    -- upvalues: u17 (upval), u27 (upval)
                    local v1 = -1

                    if a1 and a1.errors and a1.errors[1] then
                        v1 = a1.errors[1].code or -1
                    end

                    AnalyticsServiceV2.sendFilteredDisplayName(u5)
                    u22((getErrorMessage(v1)))
                    u17(true)
                    u27(false)
                end)
            end,
            u60
        )
    end

    local createElement = React.createElement
    local v5 = {
        tag = "auto-y col gap-medium bg-transparent",
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 0),
    }
    local v6 = {
        Caption = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "text-body-medium text-wrap size-full-0 auto-y text-align-x-left",
                Text = v1.DisplayNameCaption,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v7 = {
        LayoutOrder = 2,
        label = "",
        tag = "text-body-medium text-wrap size-full-0 auto-y text-align-x-left",
        text = v2,
        width = UDim.new(1, 0),
        placeholder = a1.initialDisplayName,
    }
    v7.hint = if not u16 then
        string.format("%d/%d", utf8.len(v2 or "") or 0, u48)
    else
        v3

    function v7.onChanged(a1) -- Line: 131; upvalues: textChanged (val); types: a1: string
        textChanged(a1)
    end

    v7.hasError = u16
    v7.iconTrailing = if not v2 or not (#v2 > 0) then
        nil
    else
        {
            name = IconName.CircleX,
            onActivated = function() -- Line: 138; upvalues: textChanged (val)
                textChanged("")
            end,
        }
    v7.textBoxRef = a1.textBoxRef
    v6.DisplayNameInput = createElement_3(TextInput, v7)

    return createElement(View, v5, v6)
end