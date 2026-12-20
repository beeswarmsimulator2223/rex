-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ClientSettings.useInterpolatedClientSettings
-- Decompile time: 1.36 ms

local Parent_2 = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent_2.React)
local Parent = require(script.Parent)
local ClientSettingsUtility = require(script.Parent.ClientSettingsUtility)

return function(a1) -- Line: 9; upvalues: React (val), Parent (val), ClientSettingsUtility (val)
    local u4 = React.useContext(Parent)
    local v1, u19 = React.useState({
        BackgroundColor3 = ClientSettingsUtility.getBackgroundColor(a1, u4),
        BackgroundTransparency = ClientSettingsUtility.getBackgroundTransparency(a1, u4),
    })
    local v2 = {a1, u4}

    React.useEffect(
        function() -- Line: 17; upvalues: u19 (val), ClientSettingsUtility (upval), a1 (val), u4 (val)
            u19({
                BackgroundColor3 = ClientSettingsUtility.getBackgroundColor(a1, u4),
                BackgroundTransparency = ClientSettingsUtility.getBackgroundTransparency(a1, u4),
            })
        end,
        v2
    )

    return v1
end