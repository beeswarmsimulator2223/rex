-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.isEventValid
-- Decompile time: 0.78 ms

return function(a1) -- Line: 1; types: a1: table
    if a1.title == nil or a1.imageUrl == nil or a1.pagePath == nil then
        return false
    end

    return true
end