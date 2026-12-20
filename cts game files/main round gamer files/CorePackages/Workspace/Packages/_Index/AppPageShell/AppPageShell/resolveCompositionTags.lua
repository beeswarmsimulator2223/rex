-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppPageShell.AppPageShell.resolveCompositionTags
-- Decompile time: 0.88 ms

local AppPageShell = script:FindFirstAncestor("AppPageShell")
local Parent = AppPageShell.Parent
local AppComposition = require(Parent.AppComposition)

require(AppPageShell.PageTypes)

local CompositionTags = AppComposition.CompositionTags
local u15 = table.freeze({})

return function(a1) -- Line: 20; upvalues: u15 (val), CompositionTags (val)
    if a1 and a1.enabled == false then
        return u15
    end

    local layout = a1 and a1.layout or CompositionTags.Layout.Discovery

    return {
        root = ("%* %*"):format(CompositionTags.ContentRegion.Root, layout),
        body = CompositionTags.ContentRegion.Body,
        header = CompositionTags.ContentRegion.Header,
    }
end