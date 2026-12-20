-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.lib.html.ElementNode
-- Decompile time: 19.81 ms

local u0 = {}
u0.mt = {__index = u0}

function u0.new(a1, a2) -- Line: 5; upvalues: u0 (val)
    local v1 = {}
    local v2 = nil

    if (getmetatable(a2)) == u0.mt then
        v2 = true
    end

    if type(a2) ~= "table" then
        if a2 ~= nil then
            v1 = {[a2] = true}
        end
    elseif v2 then
        for k in pairs(a2) do
            v1[k] = true
        end
    elseif not (#a2 > 0) then
        for k2 in pairs(a2) do
            v1[k2] = true
        end
    else
        for i, v in ipairs(a2) do
            v1[v] = true
        end
    end

    return (setmetatable(v1, u0.mt))
end

function u0:add(a2) -- Line: 22
    if a2 ~= nil then
        self[a2] = true
    end

    return self
end

function u0:remove(a2) -- Line: 28
    if a2 ~= nil then
        self[a2] = nil
    end

    return self
end

function u0.tolist(a1) -- Line: 34
    local v1 = {}

    for k in pairs(a1) do
        table.insert(v1, k)
    end

    return v1
end

u0.to_list = u0.tolist

function u0.mt.__add(a1, a2) -- Line: 42; upvalues: u0 (val)
    local v1 = u0:new()
    local v2 = u0:new(a1)
    local v3 = u0:new(a2)

    for k in pairs(v2) do
        v1[k] = true
    end

    for k2 in pairs(v3) do
        v1[k2] = true
    end

    return v1
end

function u0.mt.__sub(a1, a2) -- Line: 50; upvalues: u0 (val)
    local v1 = u0:new()
    local v2 = u0:new(a1)
    local v3 = u0:new(a2)

    for k in pairs(v2) do
        v1[k] = true
    end

    for k2 in pairs(v3) do
        v1[k2] = nil
    end

    return v1
end

function u0.mt.__mul(a1, a2) -- Line: 58; upvalues: u0 (val)
    local v1 = u0:new()
    local v2 = u0:new(a1)
    local v3 = u0:new(a2)

    for k in pairs(v2) do
        v1[k] = v3[k]
    end

    return v1
end

function u0.mt.__tostring(a1) -- Line: 65
    local v1 = "{"
    local v2 = ""

    for k in pairs(a1) do
        v1 = v1 .. v2 .. tostring(k)
        v2 = ", "
    end

    return v1 .. "}"
end

local u15 = {}
u15.mt = {__index = u15}

function u15.new(a1, a2, a3, a4, a5, a6, a7) -- Line: 77; upvalues: u0 (val), u15 (val)
    local v1 = {level = 0, index = a2, name = a3}
    v1.nodes = {}
    v1._openstart = a6
    v1._openend = a7
    v1._closestart = a6
    v1._closeend = a7
    v1.attributes = {}
    v1.classes = {}
    v1.deepernodes = u0:new()
    v1.deeperelements = {}
    v1.deeperattributes = {}
    v1.deeperids = {}
    v1.deeperclasses = {}
    v1.attrs = v1.attributes
    v1.children = v1.nodes
    v1.descendants = v1.deepernodes
    v1.descendant_elements = v1.deeperelements
    v1.descendant_attrs = v1.deeperattributes
    v1.descendent_ids = v1.deeperids
    v1.descendant_classes = v1.deeperclasses

    if not a4 then
        v1.name = "root"
        v1.root = v1
        v1._text = a3
        local v2 = string.len(a3)
        v1._openstart = 1
        v1._openend = v2
        v1._closestart = 1
        v1._closeend = v2
    elseif not a5 then
        v1.root = a4.root
        v1.parent = a4.parent or a4
        v1.level = a4.level

        table.insert(a4.parent and a4.parent.nodes or a4.nodes, v1)
    else
        v1.root = a4.root
        v1.parent = a4
        v1.level = a4.level + 1

        table.insert(a4.nodes, v1)
    end

    return (setmetatable(v1, u15.mt))
end

function u15:text() -- Line: 128
    return (string.sub(self.root._text, self._openstart, self._closeend))
end

u15.gettext = u15.text

function u15.settext(a1, a2) -- Line: 133
    a1.root._text = a2
end

function u15.textonly(a1) -- Line: 135
    return (a1:text():gsub("<[^>]*>", ""))
end

function u15.content(a1) -- Line: 137
    return (string.sub(a1.root._text, a1._openend + 1, a1._closestart - 1))
end

u15.getcontent = u15.content

function u15.addattribute(a1, a2, a3) -- Line: 142
    a1.attributes[a2] = a3

    if string.lower(a2) == "id" then
        a1.id = a3
        return
    end

    if string.lower(a2) == "class" then
        for i in string.gmatch(a3, "%S+") do
            table.insert(a1.classes, i)
        end
    end
end

function u15.links(a1) -- Line: 154
    local v1 = {}

    for i, v in ipairs(a1:select("a[href]")) do
        if #v.attributes.href > 0 then
            table.insert(v1, v.attributes.href)
        end
    end

    return v1
end

function u15.absolutelinks(a1, a2) -- Line: 166
    local href
    local v1 = (a2 or a1.page_url or ""):split("?")[1]:split("#")[1]
    local v2 = v1:split("://")
    v2 = v2[#v2]:split("/")[1]
    local v3 = v1:find("://") and v1:split("://")[1] or "http"

    while v1:sub(-1, -1) == "/" do
        v1 = v1:sub(1, -2)
    end

    local v4 = {}

    for i, v in ipairs(a1:select("a[href]")) do
        if #v.attributes.href > 0 then
            href = v.attributes.href

            if not href:find("://") then
                href = if href:sub(1, 2) ~= "//" then
                    if href:sub(1, 1) ~= "/" then
                        v1 .. "/" .. href
                    else
                        v3 .. "://" .. v2 .. href
                else
                    v3 .. ":" .. href
            end

            table.insert(v4, href)
        end
    end

    return v4
end

u15.absolute_links = u15.absolutelinks

local function insert(a1, a2, a3) -- Line: 208; upvalues: u0 (val)
    local v1 = a1[a2] or u0:new()
    a1[a2] = v1

    a1[a2]:add(a3)
end

function u15.close(a1, a2, a3) -- Line: 213; upvalues: u0 (val)
    local deeperattributes, deeperclasses, deeperelements, deeperids, id, name, v1, v2

    if a2 and a3 then
        a1._closestart = a2
        a1._closeend = a3
    end

    local parent = a1
    local v3 = a1

    while true do
        parent = parent.parent

        if not parent then
            break
        end

        parent.deepernodes:add(v3)

        deeperelements = parent.deeperelements
        name = v3.name
        v2 = deeperelements[name] or u0:new()
        deeperelements[name] = v2

        deeperelements[name]:add(v3)

        for k in pairs(v3.attributes) do
            deeperattributes = parent.deeperattributes
            v1 = deeperattributes[k] or u0:new()
            deeperattributes[k] = v1

            deeperattributes[k]:add(v3)
        end

        if v3.id then
            deeperids = parent.deeperids
            id = v3.id
            v2 = deeperids[id] or u0:new()
            deeperids[id] = v2

            deeperids[id]:add(v3)
        end

        for i, v in ipairs(v3.classes) do
            deeperclasses = parent.deeperclasses
            v1 = deeperclasses[v] or u0:new()
            deeperclasses[v] = v1

            deeperclasses[v]:add(v3)
        end
    end
end

local function escape(a1) -- Line: 234
    return string.gsub(a1, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1")
end

local function select(a1, a2) -- Line: 239; upvalues: u0 (val), escape (val)
    if a2 and type(a2) == "string" and a2 ~= "" then
        local deepernodes, find, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13
        local u5 = {
            [""] = a1.deeperelements,
            ["["] = a1.deeperattributes,
            ["#"] = a1.deeperids,
            ["."] = a1.deeperclasses,
        }

        local function match(a1_2, a2) -- Line: 247; upvalues: u0 (upval), u5 (val), a1 (val), escape (upval)
            local v1, v2, v3, v4, v5, v6, v7, v8
            local dispatch = 0

            while true do
                if dispatch < 4 then
                    if dispatch < 2 then
                        if dispatch < 1 then
                            v2 = nil
                            v3 = nil
                            v4 = nil
                            dispatch = if a1_2 ~= "[" then 2 else 1
                        else
                            v5, v6, v7, v8 = string.match(a2, "([^=|%*~%$!%^]+)([|%*~%$!%^]?)(=?)(.*)")
                            a2 = v5
                            v2 = v6
                            v3 = v7
                            v4 = v8
                            dispatch = 2
                        end
                    elseif dispatch < 3 then
                        v5 = u0:new(u5[a1_2][a2])
                        dispatch = if v3 ~= "=" then 33 else 3
                    else
                        dispatch = if not (#v4 < 2) then 5 else 4
                    end
                elseif dispatch < 6 then
                    if dispatch < 5 then
                        v4 = "'" .. v4 .. "'"
                        dispatch = 5
                    else
                        v4 = string.sub(v4, 2, #v4 - 1)
                        dispatch = if v2 ~= "!" then 7 else 6
                    end
                elseif dispatch < 7 then
                    v5 = u0:new(a1.deepernodes)
                    dispatch = 7
                else
                    if not (dispatch < 33) then
                        return v5
                    end

                    local dispatchExit = nil

                    for k3 in pairs(v5) do
                        local dispatch2 = 8

                        while true do
                            if dispatch2 < 18 then
                                if dispatch2 < 13 then
                                    if dispatch2 < 10 then
                                        if dispatch2 < 9 then
                                            v1 = k3.attributes[a2]
                                            dispatch2 = if v2 ~= "" then 11 else 9
                                        else
                                            dispatch2 = if v1 == v4 then 11 else 10
                                        end
                                    elseif dispatch2 < 11 then
                                        v5:remove(k3)
                                        break
                                    else
                                        dispatch2 = if dispatch2 < 12 then
                                            if v2 ~= "!" then 14 else 12
                                        else
                                            if v1 ~= v4 then 14 else 13
                                    end
                                elseif dispatch2 < 15 then
                                    if dispatch2 < 14 then
                                        v5:remove(k3)
                                        break
                                    else
                                        dispatch2 = if v2 ~= "|" then 17 else 15
                                    end
                                elseif dispatch2 < 16 then
                                    dispatch2 = if string.match(v1, "^[^-]*") == v4 then 17 else 16
                                elseif dispatch2 < 17 then
                                    v5:remove(k3)
                                    break
                                else
                                    dispatch2 = if v2 ~= "*" then 20 else 18
                                end
                            elseif dispatch2 < 26 then
                                if dispatch2 < 20 then
                                    if not (dispatch2 < 19) then
                                        v5:remove(k3)
                                        break
                                    end

                                    dispatch2 = if string.match(v1, escape(v4)) == v4 then
                                        20
                                    else
                                        19
                                elseif dispatch2 < 21 then
                                    dispatch2 = if v2 ~= "~" then 26 else 21
                                else
                                    if not (dispatch2 < 25) then
                                        break
                                    end

                                    v5:remove(k3)

                                    local dispatchExit2 = nil

                                    for i14 in string.gmatch(v1, "%S+") do
                                        local dispatch3 = 22

                                        while true do
                                            if not (dispatch3 < 23) then
                                                v5:add(k3)

                                                dispatchExit2 = 32
                                                break
                                            end

                                            if i14 ~= v4 then
                                                break
                                            else
                                                dispatch3 = 23
                                            end
                                        end

                                        if dispatchExit2 then
                                            break
                                        end
                                    end

                                    if dispatchExit2 == 32 then
                                        break
                                    else
                                        dispatch2 = 25
                                    end
                                end
                            elseif dispatch2 < 29 then
                                if dispatch2 < 27 then
                                    dispatch2 = if v2 ~= "^" then 29 else 27
                                else
                                    if not (dispatch2 < 28) then
                                        v5:remove(k3)
                                        break
                                    end

                                    dispatch2 = if string.match(v1, "^" .. string.gsub(v4, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1"))
                                        == v4 then
                                        29
                                    else
                                        28
                                end
                            elseif not (dispatch2 < 30) then
                                if not (dispatch2 < 31) then
                                    v5:remove(k3)
                                    break
                                end

                                if string.match(v1, string.gsub(v4, "([%^%$%(%)%%%.%[%]%*%+%-%?])", "%%%1") .. "$")
                                    == v4 then
                                    break
                                else
                                    dispatch2 = 31
                                end
                            elseif v2 ~= "$" then
                                break
                            else
                                dispatch2 = 30
                            end
                        end

                        if dispatchExit then
                            break
                        end
                    end

                    if not dispatchExit then end

                    dispatch = 33
                end
            end
        end

        local v14, v15, v16 = u0:new({a1})

        for i in string.gmatch(a2, "%S+") do
            if i ~= ">" then
                v15 = u0:new()

                for k in pairs(v14) do
                    deepernodes = k.deepernodes

                    if v16 then
                        deepernodes = u0:new(k.nodes)
                    end

                    v15 = v15 + deepernodes
                end

                v16 = false

                if i ~= "*" then
                    v1, v2 = u0:new()
                    v3 = 0

                    while true do
                        v7, v8, v9, v10, v11, v12, v13 = string.find(i, "(%(?%)?)([:%[#.]?)([%w-_\\]+)([|%*~%$!%^]?=?)(['\"]?)", v3 + 1)
                        v3 = v8
                        v4 = v10
                        v5 = v11
                        v6 = v13

                        if not v5 then
                            break
                        end

                        if v4 ~= ":" then
                            if v9 == ")" then
                                v2 = nil
                            end

                            if v4 == "[" and v6 ~= "" then
                                find = string.find
                                v10 = "(%b" .. v6 .. v6 .. ")]"
                                v8, v9, v10 = find(i, v10, v3)
                                v3 = v9
                                v5 = v5 .. v12 .. v10
                            end

                            v7 = match(v4, v5)

                            if v2 ~= "not" then
                                v15 = v15 * v7
                            else
                                v1 = v1 + v7
                            end
                        else
                            v2 = v5
                        end
                    end

                    v15 = v15 - v1
                    v14 = u0:new(v15)
                end
            else
                v16 = true
            end
        end

        v15 = v15:tolist()
        table.sort(
            v15,
            function(a1, a2) -- Line: 365
                return a1.index < a2.index
            end
        )

        return v15
    end

    return u0:new()
end

function u15.select(a1, a2) -- Line: 371; upvalues: select (val)
    return select(a1, a2)
end

u15.mt.__call = select

return u15