-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ContentKinds.System.SystemContentModel
-- Decompile time: 0.89 ms

require(script.Parent.Parent.Parent.Types)
require(script.Parent.SystemTypes)

local unpackContent = require(script.Parent.Parent.unpackContent)
local u18 = {}

function u18.fromSystem(a1, a2) -- Line: 9; types: a1: string, a2: string?
    return {system = {text = a1, iconName = a2}}
end

function u18.fromRichText(a1, a2) -- Line: 19; upvalues: u18 (val); types: a1: string, a2: string?
    local v1 = u18.fromSystem(a1, a2)
    v1.system.richText = true

    return v1
end

function u18.getDetail(a1) -- Line: 27
    return a1.system
end

function u18.isSystemMessage(a1) -- Line: 32; upvalues: unpackContent (val); types: a1: table
    local v1 = a1.contents[1]
    local v2 = false

    if v1 ~= nil then
        v2 = unpackContent(v1) == "system"
    end

    return v2
end

return u18