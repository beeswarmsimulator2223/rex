-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AccountSettingsEntryPoints.AccountSettingsEntryPoints.QrDialogHost
-- Decompile time: 7.33 ms

local Parent = script.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Foundation = require(Parent_2.Foundation)
local QrCodePresenter = require(Parent.QrCodePresenter)

return function(a1)
    -- Line: 22
    -- upvalues: React (val), QrCodePresenter (val), Parent (val), Foundation (val)
    -- types: a1: table
    local u4, u5 = React.useState(nil)
    React.useEffect(
        function() -- Line: 25; upvalues: QrCodePresenter (upval), u5 (val)
            return QrCodePresenter.attachHost(u5)
        end,
        {}
    )

    local u14 = React.useRef(nil)
    local v1 = {u4}

    React.useEffect(
        function() -- Line: 31; upvalues: u14 (val), u4 (val), QrCodePresenter (upval)
            local current = u14.current
            u14.current = u4

            if current and u4 == nil then
                QrCodePresenter.restoreSelection(current.previousSelection)
            end
        end,
        v1
    )

    if u4 == nil then
        return nil
    end

    return React.createElement(
        "Folder",
        {Name = "AccountSettingsQrCode"},
        {
            FoundationProvider = React.createElement(
                Foundation.FoundationProvider,
                {colorMode = Foundation.Enums.ColorMode.Dark},
                {
                    QrDialog = React.createElement(
                        require(Parent.AccountSettingsQrDialog),
                        {page = u4.page, onClose = u4.onClose}
                    ),
                }
            ),
        }
    )
end