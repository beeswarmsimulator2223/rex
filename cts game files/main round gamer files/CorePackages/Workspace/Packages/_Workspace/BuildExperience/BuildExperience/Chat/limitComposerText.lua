-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.limitComposerText
-- Decompile time: 0.60 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local getComposerMaxUtf16Length = require(script.Parent.getComposerMaxUtf16Length)
local limitUtf16Length = require(BuildExperience.utils.limitUtf16Length)

return function(a1) -- Line: 6; upvalues: limitUtf16Length (val), getComposerMaxUtf16Length (val); types: a1: string
    return limitUtf16Length(a1, getComposerMaxUtf16Length())
end