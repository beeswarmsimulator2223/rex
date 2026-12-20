-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.System.SystemTypes
-- Decompile time: 0.42 ms

local Parent = (script:FindFirstAncestor("ChatUIPrimitives")).Parent
local t = require(Parent.t)

return {
    isValid = t.strictInterface({
        text = t.string,
        iconName = t.optional(t.string),
        richText = t.optional(t.boolean),
    }),
}