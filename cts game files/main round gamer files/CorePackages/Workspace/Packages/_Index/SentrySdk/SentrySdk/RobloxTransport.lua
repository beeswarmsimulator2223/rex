-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SentrySdk.SentrySdk.RobloxTransport
-- Decompile time: 3.43 ms

local DsnUtils = require(script.Parent.DsnUtils)
local u5 = {}
u5.__index = u5

function u5.new(a1, a2, a3) -- Line: 47; upvalues: DsnUtils (val), u5 (val); types: a1: table, a2: string, a3: table
    local v1, v2 = DsnUtils.parse_dsn(a2 or "")

    if not v1 then
        error("Invalid DSN: " .. (v2 or "Unknown error"))
    end

    return (setmetatable(
        {
            httpServiceImpl = a3,
            dsn = v1,
            endpoint = DsnUtils.build_ingest_url(v1),
            headers = {["X-Sentry-Auth"] = DsnUtils.build_auth_header(v1)},
        },
        u5
    ))
end

function u5.send(a1, a2, a3) -- Line: 64; types: a1: table, a3: function?
    local u7 = a1.httpServiceImpl:JSONEncode(a2)
    local success, err = pcall(function() -- Line: 68; upvalues: a1 (val), u7 (val), a3 (val)
        (a1.httpServiceImpl:RequestInternal({Method = "POST", Url = a1.endpoint, Headers = a1.headers, Body = u7})):Start(function(a1, a2)
            -- Line: 76
            -- upvalues: a3 (upval)
            if a3 then
                if a1 then
                    a3(
                        true,
                        {body = a2}
                    )
                    return
                end

                local v1 = {error = "HTTP request failed: " .. tostring(a2)}
                a3(false, v1)
            end
        end)
    end)

    if not success and a3 then
        a3(
            false,
            {error = "Failed to create HTTP request: " .. tostring(err)}
        )
    end
end

function u5.send_attachments(a1, a2, a3, a4)
    -- Line: 110
    -- upvalues: DsnUtils (val)
    -- types: a1: table, a2: string, a3: table, a4: function?
    local httpServiceImpl = a1.httpServiceImpl

    if a2 and #a3 ~= 0 then
        local v1 = {
            (httpServiceImpl:JSONEncode({event_id = a2, sent_at = os.date("!%Y-%m-%dT%H:%M:%SZ")})),
        }

        for i, v in ipairs(a3) do
            table.insert(
                v1,
                (httpServiceImpl:JSONEncode({
                    type = "attachment",
                    length = string.len(v.data),
                    filename = v.filename,
                    content_type = v.content_type or "application/octet-stream",
                }))
            )

            table.insert(v1, v.data)
        end

        local u31 = table.concat(v1, "\n")
        local u36 = DsnUtils.build_envelope_url(a1.dsn)
        local success, err = pcall(function()
            -- Line: 154
            -- upvalues: httpServiceImpl (val), u36 (val), a1 (val), u31 (val), a4 (val)
            (httpServiceImpl:RequestInternal({Method = "POST", Url = u36, Headers = a1.headers, Body = u31})):Start(function(a1, a2)
                -- Line: 162
                -- upvalues: a4 (upval)
                if a4 then
                    if a1 then
                        a4(
                            true,
                            {body = a2}
                        )
                        return
                    end

                    local v1 = {error = "HTTP request failed: " .. tostring(a2)}
                    a4(false, v1)
                end
            end)
        end)

        if not success and a4 then
            a4(
                false,
                {error = "Failed to create HTTP request: " .. tostring(err)}
            )
        end

        return
    end

    if a4 then
        a4(
            false,
            {error = "eventId and attachments are required"}
        )
    end
end

return u5