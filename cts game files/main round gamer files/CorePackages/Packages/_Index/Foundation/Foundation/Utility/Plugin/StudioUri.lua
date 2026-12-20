-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.Plugin.StudioUri
-- Decompile time: 6.18 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local join = (require(Parent.Dash)).join
local u10 = {}
local u11 = {}

function u11.equals(a1, a2) -- Line: 26; types: a1: table, a2: table
    if rawequal(a1, a2) then
        return true
    end

    local v1 = false

    if a1.DataModel == a2.DataModel then
        v1 = false

        if a1.PluginType == a2.PluginType then
            v1 = false

            if a1.PluginId == a2.PluginId then
                v1 = false

                if a1.Category == a2.Category then
                    v1 = a1.ItemId == a2.ItemId
                end
            end
        end
    end

    return v1
end

u11.RESTRICTED_Mt = table.freeze({
    __eq = function(a1, a2) -- Line: 39; upvalues: u11 (val); types: a1: table, a2: table
        return u11.equals(a1, a2)
    end,
})

function u11.wrap(a1) -- Line: 45; upvalues: u11 (val); types: a1: table
    if table.isfrozen(a1) and (getmetatable(a1)) == u11.RESTRICTED_Mt then
        return a1
    end

    return table.freeze((setmetatable(if not table.isfrozen(a1) then a1 else table.clone(a1), u11.RESTRICTED_Mt)))
end

function u11.join(a1, a2) -- Line: 57; upvalues: u11 (val), join (val); types: a1: table, a2: table
    return u11.wrap(join(a1, a2))
end

function u11.toString(a1) -- Line: 61; upvalues: u10 (val); types: a1: table?
    local v1 = table.create(5)
    local v2 = a1 or u10

    if not v2 then
        return ""
    end

    if v2.DataModel then
        table.insert(v1, (("DataModel:%*"):format(v2.DataModel)))
    end

    if v2.PluginType then
        table.insert(v1, (("PluginType:%*"):format(v2.PluginType)))
    end

    if v2.PluginId then
        table.insert(v1, (("PluginId:%*"):format(v2.PluginId)))
    end

    if v2.Category then
        table.insert(v1, (("Category:%*"):format(v2.Category)))
    end

    if v2.ItemId then
        table.insert(v1, (("ItemId:%*"):format(v2.ItemId)))
    end

    return table.concat(v1, ", ")
end

function u11.child(a1, a2) -- Line: 89; upvalues: u11 (val); types: a1: table, a2: string
    return u11.join(
        a1,
        {ItemId = if not a1.ItemId then a2 else ("%*/%*"):format(a1.ItemId, a2)}
    )
end

function u11.isNull(a1) -- Line: 95; types: a1: table
    return a1.DataModel == "Null"
end

function u11.isValid(a1) -- Line: 99
    return type(a1) == "table"
end

function u11.isStudioUri(a1) -- Line: 105
    if type(a1) ~= "table" then
        return false
    end

    local v1 = true

    if a1.DataModel == nil then
        v1 = true

        if a1.PluginType == nil then
            v1 = true

            if a1.PluginId == nil then
                v1 = true

                if a1.Category == nil then
                    v1 = a1.ItemId ~= nil
                end
            end
        end
    end

    return v1
end

function u11.fromAction(a1, a2) -- Line: 116; upvalues: u11 (val); types: a1: string, a2: string
    return u11.wrap({DataModel = "Standalone", Category = "Actions", PluginId = a1, ItemId = a2})
end

function u11.fromSetting(a1, a2) -- Line: 125; upvalues: u11 (val); types: a1: string, a2: string
    return u11.wrap({DataModel = "Standalone", Category = "Settings", PluginId = a1, ItemId = a2})
end

function u11.fromWidget(a1, a2) -- Line: 134; upvalues: u11 (val); types: a1: string, a2: string
    return u11.wrap({DataModel = "Standalone", Category = "Widgets", PluginId = a1, ItemId = a2})
end

function u11.fromPanel(a1, a2) -- Line: 143; upvalues: u11 (val); types: a1: string, a2: string
    return u11.wrap({DataModel = "Standalone", Category = "Panels", PluginId = a1, ItemId = a2})
end

return u11