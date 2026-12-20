-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getGuiObjectBackgroundTransparency
-- Decompile time: 0.48 ms

return function(a1) -- Line: 5; types: a1: userdata
    local success, err = pcall(function() -- Line: 6; upvalues: a1 (val)
        return a1:GetStyled("BackgroundTransparency")
    end)

    if success and type(err) == "number" then
        return err
    end

    return a1.BackgroundTransparency
end