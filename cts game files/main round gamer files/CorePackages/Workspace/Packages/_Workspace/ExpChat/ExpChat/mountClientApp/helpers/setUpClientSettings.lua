-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.setUpClientSettings
-- Decompile time: 1.15 ms

local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Actions = script:FindFirstAncestor("ExpChat").Actions
local ClientSettingsLoaded = require(Actions.ClientSettingsLoaded)
local ClientSettingsChanged = require(Actions.ClientSettingsChanged)

return function(a1)
    -- Line: 9
    -- upvalues: ClientSettingsLoaded (val), UserGameSettings (val), ClientSettingsChanged (val)
    a1:dispatch(
        (ClientSettingsLoaded({preferredTransparency = UserGameSettings.PreferredTransparency}))
    )

    ;(UserGameSettings:GetPropertyChangedSignal("PreferredTransparency")):Connect(function()
        -- Line: 14
        -- upvalues: a1 (val), ClientSettingsChanged (upval), UserGameSettings (upval)
        a1:dispatch((ClientSettingsChanged("preferredTransparency", UserGameSettings.PreferredTransparency)))
    end)
end