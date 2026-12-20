-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.useBubbleTextConstraint
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local React = require(Parent.React)
local Sizing = require(script.Parent.Parent.Sizing)

return function() -- Line: 7; upvalues: Sizing (val), React (val)
    local contentMaxWidth = Sizing.useSizing().bubble.contentMaxWidth
    return React.useMemo(
        function() -- Line: 9; upvalues: contentMaxWidth (val)
            return {
                MinSize = Vector2.new(0, 0),
                MaxSize = Vector2.new(contentMaxWidth, (1 / 0)),
            }
        end,
        {contentMaxWidth}
    )
end