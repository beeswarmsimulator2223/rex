-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.getDefaultCooldownKey
-- Decompile time: 0.38 ms

require(script.Parent.UniversalMessage.Types)
return function(a1) -- Line: 6
    if a1.kind == "preset" then
        return "preset"
    end

    return nil
end