-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsListInviteEntry.ContactsListInviteEntry
-- Decompile time: 5.09 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local dependencies = require(ContactImporter.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local React = dependencies.React
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local TextKeys = require(ContactImporter.Common.TextKeys)
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local SMSProtocol = dependencies.SMSProtocol
local Dash = dependencies.Dash
local useStyle = dependencies.useStyle
local useLocalization = dependencies.useLocalization
local getFFlagContactsListEntryUpdatedTruncationFix = require(ContactImporter.Flags.getFFlagContactsListEntryUpdatedTruncationFix)
local sendInviteLink = require(script.Parent.sendInviteLink)
local u42 = {smsProtocol = SMSProtocol.default}

function ContactsListInviteEntry(a1)
    -- Line: 42
    -- upvalues: Dash (val), u42 (val), useLocalization (val), TextKeys (val), useStyle (val), sendInviteLink (val)
    -- upvalues: SMSProtocol (val), React (val), Roact (val), getFFlagContactsListEntryUpdatedTruncationFix (val)
    -- upvalues: StyledTextLabel (val), Button (val), ButtonType (val), StandardButtonSize (val)
    -- types: a1: table
    local v1 = Dash.join(u42, a1)
    local v2 = useLocalization({invite = TextKeys.INVITE_BUTTON_TEXT})
    local v3 = useStyle()
    local v4 = sendInviteLink({
        address = v1.phoneNumber,
        deviceContactId = v1.deviceContactId,
        smsProtocol = SMSProtocol.default,
    })
    local v5, u24 = React.useState(0)
    local createElement = Roact.createElement
    local v6 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Name = v1.deviceContactId,
        Size = UDim2.new(1, 0, 0, 72),
    }
    local v7 = {}
    local createElement_2 = Roact.createElement
    local v8 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v9 = {}
    local createElement_3 = Roact.createElement
    local v10 = {PaddingTop = UDim.new(0, 26), PaddingBottom = UDim.new(0, 26)}
    v9.padding = createElement_3("UIPadding", v10)
    local v11 = if not getFFlagContactsListEntryUpdatedTruncationFix() then
        Roact.createElement(
            StyledTextLabel,
            {
                lineHeight = 1,
                automaticSize = Enum.AutomaticSize.Y,
                colorStyle = v3.Theme.TextEmphasis,
                fontStyle = v3.Font.Header2,
                text = v1.contactName,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Bottom,
            }
        )
    else
        Roact.createElement(
            StyledTextLabel,
            {
                lineHeight = 1,
                fluidSizing = false,
                richText = false,
                textWrapped = false,
                size = UDim2.new(1, v5, 0, 20),
                colorStyle = v3.Theme.TextEmphasis,
                fontStyle = v3.Font.Header2,
                text = v1.contactName,
                textXAlignment = Enum.TextXAlignment.Left,
                textYAlignment = Enum.TextYAlignment.Bottom,
                textTruncate = Enum.TextTruncate.AtEnd,
            }
        )
    v9.contactNameLabel = v11

    if v1.hasSentRequest then
        local createElement_7 = Roact.createElement
        v10 = {
            buttonType = ButtonType.Secondary,
            position = UDim2.new(1, -1, 0.5, 0),
            anchorPoint = Vector2.new(1, 0.5),
            standardSize = StandardButtonSize.XSmall,
            isDisabled = true,
            text = v2.invite,
            onActivated = Dash.noop,
        }

        v10[React.Change.AbsoluteSize] = function(a1)
            -- Line: 122
            -- upvalues: getFFlagContactsListEntryUpdatedTruncationFix (upval), u24 (val)
            if getFFlagContactsListEntryUpdatedTruncationFix() then
                u24(0 - (a1.AbsoluteSize.X + 10))
            end
        end

        v11 = createElement_7(Button, v10)
    else
        local createElement_6 = Roact.createElement
        v10 = {
            buttonType = ButtonType.PrimarySystem,
            position = UDim2.new(1, -1, 0.5, 0),
            anchorPoint = Vector2.new(1, 0.5),
            standardSize = StandardButtonSize.XSmall,
            fitContent = true,
            text = v2.invite,
            isDisabled = v4.isLoading,
            onActivated = v4.sendInvite,
        }

        v10[React.Change.AbsoluteSize] = function(a1)
            -- Line: 108
            -- upvalues: getFFlagContactsListEntryUpdatedTruncationFix (upval), u24 (val)
            if getFFlagContactsListEntryUpdatedTruncationFix() then
                u24(0 - (a1.AbsoluteSize.X + 10))
            end
        end

        v11 = createElement_6(Button, v10)
    end

    v9.sendInviteButton = v11
    v7.entryContent = createElement_2("Frame", v8, v9)
    v7.divider = if not v1.hasDivider then
        nil
    else
        Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 1, 0),
                BackgroundColor3 = v3.Theme.Divider.Color,
                BackgroundTransparency = v3.Theme.Divider.Transparency,
            }
        )

    return createElement("Frame", v6, v7)
end

return ContactsListInviteEntry