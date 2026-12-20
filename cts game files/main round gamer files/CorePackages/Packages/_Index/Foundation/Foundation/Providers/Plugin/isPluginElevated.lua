-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Plugin.isPluginElevated
-- Decompile time: 0.42 ms

return function(a1) -- Line: 5; types: a1: userdata
    return (pcall(function() -- Line: 6; upvalues: a1 (val)
        return a1:GetPluginComponent("Panels")
    end))
end