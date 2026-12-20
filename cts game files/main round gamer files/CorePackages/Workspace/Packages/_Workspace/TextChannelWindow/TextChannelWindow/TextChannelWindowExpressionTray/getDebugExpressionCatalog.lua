-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChannelWindowExpressionTray.getDebugExpressionCatalog
-- Decompile time: 1.49 ms

local Parent = (script:FindFirstAncestor("TextChannelWindow")).Parent
require(Parent.ChatUIPrimitives.ExpressionCatalogResource)

local u10 = {
    status = "enabled",
    version = "studio-debug",
    categoryGroups = {
        {
            categoryGroupId = "quick-words",
            name = "Quick Words",
            categories = {
                {
                    categoryId = "general",
                    name = "General",
                    items = {
                        {content = {kind = "preset", presetId = "studio-follow-me", text = "Follow me"}},
                        {
                            content = {kind = "preset", presetId = "studio-good-game", text = "Good game!"},
                        },
                        {content = {kind = "preset", presetId = "studio-this-way", text = "This way"}},
                    },
                },
                {
                    categoryId = "reactions",
                    name = "Reactions",
                    items = {
                        {content = {kind = "preset", presetId = "studio-awesome", text = "Awesome!"}},
                        {content = {kind = "preset", presetId = "studio-oops", text = "Oops!"}},
                    },
                },
            },
        },
    },
}

return function() -- Line: 37; upvalues: u10 (val)
    return u10
end