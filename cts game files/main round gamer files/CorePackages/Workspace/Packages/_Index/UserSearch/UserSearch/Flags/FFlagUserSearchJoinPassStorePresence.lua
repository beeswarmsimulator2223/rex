-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Flags.FFlagUserSearchJoinPassStorePresence
-- Decompile time: 0.54 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local FFlagUserSearchPresenceStoreMigration_2 = require(UserSearch.Flags.FFlagUserSearchPresenceStoreMigration)

return game:DefineFastFlag("UserSearchJoinPassStorePresence", false) and FFlagUserSearchPresenceStoreMigration_2