-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.unpackContent
-- Decompile time: 0.44 ms

require(script.Parent.Parent.Types)
return function(a1) -- Line: 9
    if type(a1) ~= "table" then
        return nil, nil
    end

    local v1, v2 = next(a1)

    if type(v1) == "string" and v2 ~= nil and next(a1, v1) == nil then
        return v1, v2
    end

    return nil, nil
end