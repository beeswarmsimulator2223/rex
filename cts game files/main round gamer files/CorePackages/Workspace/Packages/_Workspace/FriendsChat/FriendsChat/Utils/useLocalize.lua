-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Utils.useLocalize
-- Decompile time: 1.38 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local Localization = require(Parent.Localization)
local LocalizationRoactContext = Localization.LocalizationRoactContext
local localizeStrings = Localization.localizeStrings

return function() -- Line: 12; upvalues: React (val), LocalizationRoactContext (val), localizeStrings (val)
    local u3 = React.useContext(LocalizationRoactContext)
    return React.useCallback(
        function(a1) -- Line: 14; upvalues: u3 (val), localizeStrings (upval)
            if u3 == nil then
                return ""
            end

            local success, err = pcall(function() -- Line: 18; upvalues: localizeStrings (upval), u3 (upval), a1 (val)
                return localizeStrings(
                    u3,
                    {value = a1}
                ).value
            end)

            if success and typeof(err) == "string" then
                return err
            end

            return ""
        end,
        {u3}
    )
end