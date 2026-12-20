-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.lib.url
-- Decompile time: 14.95 ms

local u0 = {
    version = "0.9.0",
    options = {separator = "&"},
    services = {
        acap = 674,
        cap = 1026,
        dict = 2628,
        ftp = 21,
        gopher = 70,
        http = 80,
        https = 443,
        iax = 4569,
        icap = 1344,
        imap = 143,
        ipp = 631,
        ldap = 389,
        mtqp = 1038,
        mupdate = 3905,
        news = 2009,
        nfs = 2049,
        nntp = 119,
        rtsp = 554,
        sip = 5060,
        snmp = 161,
        telnet = 23,
        tftp = 69,
        vemmi = 575,
        afs = 1483,
        jms = 5673,
        rsync = 873,
        prospero = 191,
        videotex = 516,
    },
}
local u4 = {
    ["-"] = true,
    _ = true,
    ["."] = true,
    ["!"] = true,
    ["~"] = true,
    ["*"] = true,
    ["'"] = true,
    ["("] = true,
    [")"] = true,
    [":"] = true,
    ["@"] = true,
    ["&"] = true,
    ["="] = true,
    ["+"] = true,
    ["$"] = true,
    [","] = true,
    [";"] = true,
}

local function decode(a1, a2) -- Line: 60
    local v1 = a1

    if not a2 then
        v1 = v1:gsub("+", " ")
    end

    return (v1:gsub(
        "%%(%x%x)",
        function(a1) -- Line: 65
            return (string.char((tonumber(a1, 16))))
        end
    ))
end

local function encode(a1) -- Line: 70
    return (a1:gsub(
        "([^A-Za-z0-9%_%.%-%~])",
        function(a1) -- Line: 71
            return string.upper(string.format("%%%02x", string.byte(a1)))
        end
    ))
end

local function encodeValue(a1) -- Line: 77
    return (a1:gsub(
        "([^A-Za-z0-9%_%.%-%~])",
        function(a1) -- Line: 71
            return string.upper(string.format("%%%02x", string.byte(a1)))
        end
    )):gsub("%%20", "+")
end

local function encodeSegment(a1) -- Line: 82; upvalues: u4 (val)
    return a1:gsub(
        "([^a-zA-Z0-9])",
        function(a1) -- Line: 83; upvalues: u4 (upval)
            if u4[a1] then
                return a1
            end

            return (a1:gsub(
                "([^A-Za-z0-9%_%.%-%~])",
                function(a1) -- Line: 71
                    return string.upper(string.format("%%%02x", string.byte(a1)))
                end
            ))
        end
    )
end

local function concat(a1, a2) -- Line: 92
    return a1 .. a2:build()
end

function u0:build() -- Line: 98; upvalues: encodeSegment (val), u0 (val)
    local v1 = ""

    if self.path then
        local path = self.path
        path:gsub(
            "([^/]+)",
            function(a1) -- Line: 102; upvalues: encodeSegment (upval)
                return encodeSegment(a1)
            end
        )

        v1 = v1 .. tostring(path)
    end

    if self.query then
        local v2 = tostring(self.query)

        if v2 ~= "" then
            v1 = v1 .. "?" .. v2
        end
    end

    if self.host then
        local host = self.host

        if self.port and self.scheme and u0.services[self.scheme] ~= self.port then
            host = host .. ":" .. self.port
        end

        local user = nil

        if self.user and self.user ~= "" then
            user = self.user

            if self.password then
                user = user .. ":" .. self.password
            end
        end

        if user and user ~= "" then
            host = user .. "@" .. host
        end

        if host then
            v1 = if v1 == "" then "//" .. host else "//" .. host .. "/" .. v1:gsub("^/+", "")
        end
    end

    if self.scheme then
        v1 = self.scheme .. ":" .. v1
    end

    if self.fragment then
        v1 = v1 .. "#" .. self.fragment
    end

    return v1
end

function u0.buildQuery(a1, a2, a3) -- Line: 148; upvalues: u0 (val)
    local v1, v2, v3
    local v4 = {}

    if not a2 then
        a2 = u0.options.separator or "&"
    end

    local v5 = {}

    for k in pairs(a1) do
        v5[#v5 + 1] = k
    end

    table.sort(v5)

    local v6, v7 = a1, a3

    for i, v in ipairs(v5) do
        v1 = v6[v]
        v3 = tostring(v):gsub(
            "([^A-Za-z0-9%_%.%-%~])",
            function(a1) -- Line: 71
                return string.upper(string.format("%%%02x", string.byte(a1)))
            end
        )

        if v7 then
            v3 = string.format("%s[%s]", tostring(v7), (tostring(v3)))
        end

        if type(v1) ~= "table" then
            v2 = (tostring(v1):gsub(
                "([^A-Za-z0-9%_%.%-%~])",
                function(a1) -- Line: 71
                    return string.upper(string.format("%%%02x", string.byte(a1)))
                end
            )):gsub("%%20", "+")

            if v2 == "" then
                v4[#v4 + 1] = v3
            else
                v4[#v4 + 1] = (string.format("%s=%s", v3, v2))
            end
        else
            v4[#v4 + 1] = (u0.buildQuery(v1, a2, v3))
        end
    end

    return table.concat(v4, a2)
end

function u0.parseQuery(a1, a2) -- Line: 185; upvalues: u0 (val)
    local v1, v2, v3

    if not a2 then
        a2 = u0.options.separator or "&"
    end

    local v4 = {}

    for i, j in a1:gmatch((string.format("([^%q=]+)(=*[^%q=]*)", a2, a2))) do
        v1 = i:gsub("+", " "):gsub(
            "%%(%x%x)",
            function(a1) -- Line: 65
                return (string.char((tonumber(a1, 16))))
            end
        )
        local u194 = {}
        v3 = v1:gsub(
            "%[([^%]]*)%]",
            function(a1) -- Line: 194; upvalues: u194 (val)
                table.insert(
                    u194,
                    if not string.find(a1, "^-?%d+$") then
                        a1:gsub("+", " "):gsub(
                            "%%(%x%x)",
                            function(a1) -- Line: 65
                                return (string.char((tonumber(a1, 16))))
                            end
                        )
                    else
                        tonumber(a1)
                )
                return "="
            end
        ):gsub("=+.*$", ""):gsub("%s", "_")
        v2 = j:gsub("^=+", "")

        if not v4[v3] then
            v4[v3] = {}
        end

        if not (#u194 > 0) then
            if #u194 == 0 and type(v4[v3]) == "table" then
                v4[v3] = (v2:gsub("+", " "):gsub(
                    "%%(%x%x)",
                    function(a1) -- Line: 65
                        return (string.char((tonumber(a1, 16))))
                    end
                ))
            end
        elseif type(v4[v3]) ~= "table" then
            v4[v3] = {}
        elseif #u194 == 0 and type(v4[v3]) == "table" then
            v4[v3] = (v2:gsub("+", " "):gsub(
                "%%(%x%x)",
                function(a1) -- Line: 65
                    return (string.char((tonumber(a1, 16))))
                end
            ))
        end

        v1 = v4[v3]

        for i2, v in ipairs(u194) do
            if type(v1) ~= "table" then
                v1 = {}
            end

            if v == "" then
                v = #v1 + 1
            end

            if not v1[v] then
                v1[v] = {}
            end

            if i2 == #u194 then
                v1[v] = (v2:gsub("+", " "):gsub(
                    "%%(%x%x)",
                    function(a1) -- Line: 65
                        return (string.char((tonumber(a1, 16))))
                    end
                ))
            end

            v1 = v1[v]
        end
    end

    local v5 = {__tostring = u0.buildQuery}
    setmetatable(v4, v5)

    return v4
end

function u0.setQuery(a1, a2) -- Line: 241; upvalues: u0 (val)
    local v1 = a2

    if type(v1) == "table" then
        v1 = u0.buildQuery(v1)
    end

    a1.query = u0.parseQuery(v1)

    return v1
end

function u0:setAuthority(a2) -- Line: 254
    self.authority = a2
    self.port = nil
    self.host = nil
    self.userinfo = nil
    self.user = nil
    self.password = nil
    local v1 = ((a2:gsub(
        "^([^@]*)@",
        function(a1) -- Line: 262; upvalues: self (val)
            self.userinfo = a1
            return ""
        end
    )):gsub(
        "^%[[^%]]+%]",
        function(a1) -- Line: 266; upvalues: self (val)
            self.host = a1
            return ""
        end
    )):gsub(
        ":([^:]*)$",
        function(a1) -- Line: 271; upvalues: self (val)
            self.port = tonumber(a1)
            return ""
        end
    )

    if v1 ~= "" and not self.host then
        self.host = v1:lower()
    end

    if self.userinfo then
        self.user = self.userinfo:gsub(
            ":([^:]*)$",
            function(a1) -- Line: 280; upvalues: self (val)
                self.password = a1
                return ""
            end
        )
    end

    return v1
end

function u0.parse(a1) -- Line: 295; upvalues: u0 (val), concat (val)
    local u1 = {}
    u0.setAuthority(u1, "")
    u0.setQuery(u1, "")

    u1.path = ((((tostring(a1 or "")):gsub(
        "#(.*)$",
        function(a1) -- Line: 301; upvalues: u1 (val)
            u1.fragment = a1
            return ""
        end
    )):gsub(
        "^([%w][%w%+%-%.]*)%:",
        function(a1) -- Line: 305; upvalues: u1 (val)
            u1.scheme = a1:lower()
            return ""
        end
    )):gsub(
        "%?(.*)",
        function(a1) -- Line: 309; upvalues: u0 (upval), u1 (val)
            u0.setQuery(u1, a1)
            return ""
        end
    )):gsub(
        "^//([^/]*)",
        function(a1) -- Line: 313; upvalues: u0 (upval), u1 (val)
            u0.setAuthority(u1, a1)
            return ""
        end
    ):gsub(
        "%%(%x%x)",
        function(a1) -- Line: 65
            return (string.char((tonumber(a1, 16))))
        end
    )
    local v1 = {__index = u0, __concat = concat, __tostring = u0.build}

    setmetatable(u1, v1)

    return u1
end

function u0.removeDotSegments(a1) -- Line: 331
    local u1 = {}

    if string.len(a1) == 0 then
        return ""
    end

    local v1 = false
    local v2 = false

    if string.sub(a1, 1, 1) == "/" then
        v1 = true
    end

    if 1 < (string.len(a1)) then
        if string.sub(a1, -1) == "/" then
            v2 = true
        end
    elseif not v1 and string.sub(a1, -1) == "/" then
        v2 = true
    end

    a1:gsub(
        "[^/]+",
        function(a1) -- Line: 345; upvalues: u1 (val)
            table.insert(u1, a1)
        end
    )

    local v3 = {}
    local v4 = 0

    for i, v in ipairs(u1) do
        if v ~= ".." then
            if v ~= "." then
                v4 = v4 + 1
                v3[v4] = v
            end
        elseif v4 > 0 then
            v4 = v4 - 1
        end
    end

    local v5 = if not (#v3 > 0) then
        ""
    else
        if not (v4 > 0) then "" else table.concat(v3, "/", 1, v4)

    if v1 then
        v5 = "/" .. v5
    end

    if v2 then
        v5 = v5 .. "/"
    end

    return v5
end

local function absolutePath(a1, a2) -- Line: 375
    if string.sub(a2, 1, 1) == "/" then
        return "/" .. string.gsub(a2, "^[%./]+", "")
    end

    local v1 = a1

    if a2 ~= "" then
        v1 = "/" .. v1:gsub("[^/]*$", "")
    end

    v1 = (v1 .. a2):gsub(
        "([^/]*%./)",
        function(a1) -- Line: 384
            if a1 ~= "./" then
                return a1
            end

            return ""
        end
    )
    v1 = string.gsub(v1, "/%.$", "/")
    local v2 = nil

    while v2 ~= v1 do
        v1 = string.gsub(
            v1,
            "([^/]*/%.%./)",
            function(a1) -- Line: 391
                if a1 ~= "../../" then
                    return ""
                end

                return a1
            end
        )
    end

    v1 = string.gsub(
        v1,
        "([^/]*/%.%.?)$",
        function(a1) -- Line: 395
            if a1 ~= "../.." then
                return ""
            end

            return a1
        end
    )
    local v3 = nil

    while v3 ~= v1 do
        v1 = string.gsub(v1, "^/?%.%./", "")
    end

    return "/" .. v1
end

function u0.resolve(a1, a2) -- Line: 409; upvalues: u0 (val), absolutePath (val)
    if type(a1) == "string" then
        a1 = u0.parse(a1)
    end

    local v1 = if type(a2) ~= "string" then a2 else u0.parse(a2)

    if v1.scheme then
        return v1
    end

    v1.scheme = a1.scheme

    if v1.authority and v1.authority ~= "" then
        return v1
    end

    v1:setAuthority(a1.authority)

    if v1.path and v1.path ~= "" then
        v1.path = absolutePath(a1.path, v1.path)
        return v1
    end

    v1.path = a1.path
    local query = v1.query

    if query and next(query) then
        return v1
    end

    v1.query = a1.query

    return v1
end

function u0.normalize(a1) -- Line: 439; upvalues: u0 (val), absolutePath (val)
    if type(a1) == "string" then
        a1 = u0.parse(a1)
    end

    if a1.path then
        a1.path = string.gsub(absolutePath(a1.path, ""), "//+", "/")
    end

    return a1
end

return u0