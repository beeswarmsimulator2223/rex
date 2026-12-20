-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.ReactPageFactory
-- Decompile time: 1.21 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local v1 = {}

local function createNewPage(a1) -- Line: 19; upvalues: React (val); types: a1: string
    local u1 = {name = a1}

    function u1.setPage(a1, a2) -- Line: 26; upvalues: u1 (val)
        u1.page = a2
    end

    function u1.createPage(a1, a2) -- Line: 30; upvalues: u1 (val), React (upval)
        if not u1.page then
            return nil
        end

        return React.createElement(u1.page, a2)
    end

    return u1
end

function v1.createNewPage(a1, a2) -- Line: 41; upvalues: createNewPage (val); types: a1: table, a2: string
    return (createNewPage(a2))
end

return v1