-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.reportVersionLoaded
-- Decompile time: 0.29 ms

return function(a1, a2) -- Line: 1
    a1.reportCounter(
        string.format(
            "ExpChatV%sCount",
            (string.gsub(
                a2 or "0",
                "%p",
                {["."] = "_"}
            ))
        )
    )
end