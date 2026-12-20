-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditBio.EditBio
-- Decompile time: 2.37 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local TextArea = Foundation.TextArea
local TextKeys = require(EditProfile.Common.TextKeys)
local Constants = require(EditProfile.Common.Constants)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

return function(a1)
    -- Line: 23
    -- upvalues: useLocalization (val), TextKeys (val), React (val), Constants (val), View (val), Text (val)
    -- upvalues: TextArea (val)
    -- types: a1: table
    local v1 = useLocalization({
        AboutModalCaption = TextKeys.AboutModalCaption,
        AboutPlaceholder = TextKeys.AboutPlaceholder,
        PinLocked = TextKeys.PinLocked,
        ThrottleError = TextKeys.TooManyAttemptsTryAgainLater,
    })
    local v2, u16 = React.useState(a1.bioText)
    local v3, u28 = React.useState(1000 <= (string.len(a1.bioText)))

    local function textChanged(a1_2) -- Line: 34; upvalues: u16 (val), u28 (val), a1 (val); types: a1_2: string
        local v1 = string.len(a1_2)
        u16(a1_2)
        u28(v1 > 1000)

        if a1.onDataChange then
            a1.onDataChange((string.sub(a1_2, 1, 1000)))
        end
    end

    return React.createElement(
        View,
        {tag = "col size-full-0 auto-y gap-large"},
        {
            Caption = React.createElement(
                Text,
                {
                    tag = "text-body-medium text-wrap size-full-0 auto-y text-align-x-left",
                    Text = v1.AboutModalCaption,
                }
            ),
            BioTextArea = React.createElement(
                TextArea,
                {
                    label = "",
                    numLines = 4,
                    text = v2,
                    width = UDim.new(1, 0),
                    onChanged = function(a1_2) -- Line: 60; upvalues: u16 (val), u28 (val), a1 (val)
                        local v1 = string.len(a1_2)
                        u16(a1_2)
                        u28(v1 > 1000)

                        if a1.onDataChange then
                            a1.onDataChange((string.sub(a1_2, 1, 1000)))
                        end
                    end,
                    hint = if not a1.errorCode then
                        string.format("%d/%d", string.len(v2), 1000)
                    else
                        if a1.errorCode ~= Constants.DescriptionErrorCodes.PinLocked then
                            v1.ThrottleError
                        else
                            v1.PinLocked,
                    placeholder = v1.AboutPlaceholder,
                    hasError = v3 or a1.errorCode ~= nil,
                    textBoxRef = a1.textBoxRef,
                }
            ),
        }
    )
end