-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.unescapeRichText
-- Decompile time: 1.20 ms

local u0 = {
    ["&amp;"] = "&",
    ["&lt;"] = "<",
    ["&gt;"] = ">",
    ["&quot;"] = "\"",
    ["&apos;"] = "'",
}
return function(a1) -- Line: 14; upvalues: u0 (val); types: a1: string
    return (string.gsub(
        a1,
        "&%a+;",
        function(a1) -- Line: 15; upvalues: u0 (upval)
            return u0[a1] or a1
        end
    ))
end