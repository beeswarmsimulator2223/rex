-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsRevokedAccessDialog.ContactsRevokedAccessDialog
-- Decompile time: 2.78 ms

local Parent = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local t = dependencies.t
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local withLocalization = dependencies.withLocalization
local RoactRodux = dependencies.RoactRodux
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local withStyle = UIBlox.Style.withStyle
local TextKeys = require(Parent.Common.TextKeys)
local Constants = require(Parent.Common.Constants)
local getFFlagPassNavigationToContactsRevoked = require(Parent.Flags.getFFlagPassNavigationToContactsRevoked)
local v1 = Roact.PureComponent:extend("ContactsRevokedAccessDialog")
v1.validateProps = t.strictInterface({navigation = t.table, screenSize = t.Vector2})

function v1.render(a1)
    -- Line: 31
    -- upvalues: withLocalization (val), TextKeys (val), withStyle (val), Constants (val)
    -- upvalues: getFFlagPassNavigationToContactsRevoked (val), Roact (val), InteractiveAlert (val), ButtonType (val)
    return withLocalization({
        titleText = TextKeys.CONTACTS_LIST_TITLE,
        revokedFlow = TextKeys.CONTACTS_REVOKED_FLOW,
        closeModalOk = TextKeys.CLOSE_MODAL_OK,
    })(function(a1_2)
        -- Line: 36
        -- upvalues: withStyle (upval), a1 (val), Constants (upval), getFFlagPassNavigationToContactsRevoked (upval)
        -- upvalues: Roact (upval), InteractiveAlert (upval), ButtonType (upval)
        return withStyle(function(a1_3)
            -- Line: 37
            -- upvalues: a1 (upval), Constants (upval), getFFlagPassNavigationToContactsRevoked (upval), Roact (upval)
            -- upvalues: InteractiveAlert (upval), a1_2 (val), ButtonType (upval)
            local props = a1.props
            local navigation = props.navigation
            local pop = navigation.getParam(Constants.CLOSE_MODAL)

            if not pop then
                pop = getFFlagPassNavigationToContactsRevoked()

                if pop then
                    pop = navigation.pop
                end
            end

            return Roact.createElement(
                InteractiveAlert,
                {
                    title = a1_2.titleText,
                    screenSize = props.screenSize,
                    buttonStackInfo = {
                        buttonHeight = 48,
                        buttons = {
                            {
                                buttonType = ButtonType.Secondary,
                                props = {
                                    onActivated = function() -- Line: 51; upvalues: pop (val)
                                        pop()
                                    end,
                                    text = a1_2.closeModalOk,
                                },
                            },
                        },
                        forcedFillDirection = Enum.FillDirection.Vertical,
                    },
                    bodyText = a1_2.revokedFlow,
                }
            )
        end)
    end)
end

return RoactRodux.connect(
    function(a1) -- Line: 67
        return {screenSize = a1.ScreenSize}
    end,
    nil
)(v1)