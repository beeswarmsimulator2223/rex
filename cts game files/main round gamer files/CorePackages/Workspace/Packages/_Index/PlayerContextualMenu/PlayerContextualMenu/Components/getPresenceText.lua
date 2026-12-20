-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayerContextualMenu.PlayerContextualMenu.Components.getPresenceText
-- Decompile time: 0.61 ms

require(script.Parent.Types)
return function(a1) -- Line: 3
    if not a1 then
        return ""
    end

    if a1.status ~= "InGame" and a1.status ~= "InStudio" then
        if a1.status == "Online" then
            return "Online"
        end

        return "Offline"
    end

    return a1.locationString
end