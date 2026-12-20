-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagHomepagePromptsPaddingFix
-- Decompile time: 0.93 ms

local FFlagHomePagePromptsHandlerEnabled_2 = require(script.Parent.FFlagHomePagePromptsHandlerEnabled)
return game:DefineFastFlag("HomepagePromptsPaddingFix", false) and FFlagHomePagePromptsHandlerEnabled_2