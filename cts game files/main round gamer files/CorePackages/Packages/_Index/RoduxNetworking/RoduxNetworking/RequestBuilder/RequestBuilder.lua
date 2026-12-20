-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.RequestBuilder.RequestBuilder
-- Decompile time: 6.78 ms

local concatArguments
local Cryo = require(script.Parent.Cryo)
local u5 = {}
u5.__index = u5

function u5.new(a1, a2, a3) -- Line: 7; upvalues: u5 (val)
    return (setmetatable(
        {ids = u5.makeArray(a2), delimiter = a3},
        a1
    ))
end

function u5:setIds(a2) -- Line: 14; upvalues: u5 (val)
    self.ids = u5.makeArray(a2)
end

function u5.makeArray(a1) -- Line: 18
    if type(a1) == "table" then
        return a1
    end

    return {a1}
end

function u5.__tostring(a1) -- Line: 25
    return table.concat(a1.ids, a1.delimiter)
end

local u10 = {}
u10.__index = u10

function u10.new(self, a2) -- Line: 54; upvalues: u10 (val); types: self: string
    local v1 = {
        idsDelimiter = ",",
        baseUrl = self:gsub("/*$", ""),
        args = {},
        pathElements = {},
        namedIds = {},
        options = {},
        useExpandedForm = {},
        additionalData = a2 or {},
    }
    setmetatable(v1, u10)

    return v1
end

function u10.path(a1, a2) -- Line: 80; types: a2: string
    table.insert(a1.pathElements, ((a2:gsub("^/", "")):gsub("/$", "")))
    return a1
end

function u10.id(a1, a2, a3) -- Line: 87; upvalues: u5 (val)
    if not a3 and #a1.pathElements < 1 then
        warn("Cannot name id or ids because there is no leading path segment and no name is provided")
    end

    local v1 = a3 or a1.pathElements[#a1.pathElements]
    a1.namedIds[v1] = a2
    a1.configurableIds = u5:new(a2, a1.idsDelimiter)

    table.insert(a1.pathElements, a1.configurableIds)

    return a1
end

function u10:queryArgWithIds(a2, a3) -- Line: 99; upvalues: Cryo (val), u5 (val)
    local v1 = Cryo.List.join(
        a3,
        self.namedIds[a2] or {}
    )
    self.namedIds[a2] = v1
    self.configurableIds = u5:new(v1, self.idsDelimiter)
    local join_2 = Cryo.Dictionary.join
    local args = self.args
    local v2 = {}
    v2[a2] = self.configurableIds
    self.args = join_2(args, v2)

    return self
end

function u10.expandedQueryArgsWithIds(a1, a2, a3) -- Line: 109
    a1.useExpandedForm[a2] = true
    a1:queryArgWithIds(a2, a3)

    return a1
end

function u10.queryArgs(a1, a2) -- Line: 115; upvalues: Cryo (val)
    a1.args = Cryo.Dictionary.join(a1.args, a2)
    a1.options.queryArgs = Cryo.Dictionary.join(
        a2,
        a1.options.queryArgs or {}
    )

    return a1
end

function u10.body(a1, a2) -- Line: 121
    a1.options.postBody = a2
    return a1
end

function u10.headers(a1, a2) -- Line: 126; types: a2: table
    a1.options.headers = a2
    return a1
end

function u10.makeKeyMapper(a1) -- Line: 131
    return function(a1_2) -- Line: 132; upvalues: a1 (val)
        return a1:getStatusIds() and a1:makeStatusUrl(a1_2) or a1:makeNamedIdsUrl(a1_2)
    end
end

function u10._normalize(a1, a2) -- Line: 139
    return a2:gsub("/+", "/")
end

function u10:makeUri() -- Line: 143
    local v1 = ""

    for i, v in ipairs(self.pathElements) do
        v1 = v1 .. "/" .. tostring(v)
    end

    return self:_normalize(v1)
end

function concatArguments(a1, a2, a3, a4)
    -- Line: 151
    -- upvalues: concatArguments (val)
    -- types: a1: string, a2: string, a4: boolean?
    if a4 then
        local v1 = a1

        for k, v in pairs(a3.ids) do
            v1 = concatArguments(v1, a2, v)
        end

        return v1
    end

    local v2 = (tostring(a2)) .. "=" .. tostring(a3)

    if 1 < (a1:len()) then
        return a1 .. "&" .. v2
    end

    return v2
end

function u10:makeQueryArgs(a2, a3) -- Line: 168; upvalues: concatArguments (val); types: a3: boolean?
    self:_plugInConfigurableIds(a2)

    local v1 = ""
    local v2, v3 = a3, self

    for k, v in pairs(self.args) do
        if not v2 then
            if not v2 then
                v1 = concatArguments(v1, k, v, v3.useExpandedForm[k])
            end
        elseif v3.namedIds[k] or not v2 then
            v1 = concatArguments(v1, k, v, v3.useExpandedForm[k])
        end
    end

    if 1 < (v1:len()) then
        return "?" .. v1
    end

    return ""
end

function u10:makeUrl(a2, a3) -- Line: 184; types: a3: boolean?
    self:_plugInConfigurableIds(a2)
    return self.baseUrl .. (self:makeUri()) .. self:makeQueryArgs(a2, a3)
end

function u10:makeStatusUrl(a2) -- Line: 190
    local v1 = self.baseUrl .. self:makeUri()

    if not a2 then
        return v1
    end

    local v2 = not (type(a2) ~= "table") and a2 or {a2}
    local v3 = ""

    for k, v in pairs(v2) do
        v3 = k > 1 and v3 .. "&" .. v or v
    end

    return v1 .. "?" .. v3
end

function u10:makeNamedIdsUrl(a2) -- Line: 205
    return self:makeUrl(a2, true)
end

function u10.makeOptions(a1) -- Line: 209
    return a1.options
end

function u10:_plugInConfigurableIds(a2) -- Line: 213
    if a2 ~= nil and self.configurableIds then
        self.configurableIds:setIds(a2)
    end
end

function u10.getIds(a1) -- Line: 219
    if a1.configurableIds and a1.configurableIds.ids then
        return a1.configurableIds.ids
    end

    if a1.statusIds then
        return a1.statusIds
    end

    return {}
end

function u10.getNamedIds(a1) -- Line: 229
    return a1.namedIds
end

function u10.setStatusIds(a1, a2) -- Line: 233; upvalues: Cryo (val)
    if a1.configurableIds then
        warn("Cannot set statusIds because ids already provided in URl")
        return a1
    end

    a1.statusIds = Cryo.List.join(
        a1.statusIds or {},
        a2
    )

    return a1
end

function u10:getStatusIds() -- Line: 242
    if self.configurableIds then
        return nil
    end

    return self.statusIds
end

function u10.getAdditionalData(a1) -- Line: 250
    return a1.additionalData or {}
end

return u10