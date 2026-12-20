-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.MessageList.isObservingAuthor
-- Decompile time: 0.67 ms

require(script.Parent.Parent.Types)
return function(a1, a2) -- Line: 5; types: a2: string?
    if a1 ~= nil and a2 ~= nil then
        return a1.userId == a2
    end

    return false
end