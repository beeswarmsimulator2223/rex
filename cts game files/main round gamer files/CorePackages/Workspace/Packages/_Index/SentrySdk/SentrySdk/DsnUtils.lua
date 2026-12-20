-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SentrySdk.SentrySdk.DsnUtils
-- Decompile time: 1.96 ms

local Version = require(script.Parent.Version)
return {
    parse_dsn = function(a1) -- Line: 14; types: a1: string
        if a1 and a1 ~= "" then
            local v1, v2, v3 = a1:match("^(https?)://([^@]+)@(.+)$")

            if v1 and v2 and v3 then
                local v4, v5 = v2:match("^([^:]+):(.+)$")

                if not v4 then
                    v4 = v2
                    v5 = ""
                end

                if v4 and v4 ~= "" then
                    local v6, v7 = v3:match("^([^/]+)(.*)$")

                    if v6 and v7 and v7 ~= "" then
                        local v8 = v7:match("/([%d]+)$")

                        if not v8 then
                            return nil, "Could not extract project ID from DSN"
                        end

                        return {
                            protocol = v1,
                            public_key = v4,
                            secret_key = v5 or "",
                            host = v6,
                            path = v7,
                            project_id = v8,
                        }, nil
                    end

                    return nil, "Invalid DSN format"
                end

                return nil, "Invalid DSN format"
            end

            return nil, "Invalid DSN format"
        end

        return nil, "DSN is required"
    end,
    build_ingest_url = function(a1) -- Line: 59; types: a1: table
        return (("https://%*/api/%*/store/"):format(a1.host, a1.project_id))
    end,
    build_envelope_url = function(a1) -- Line: 63; types: a1: table
        return (("https://%*/api/%*/envelope/"):format(a1.host, a1.project_id))
    end,
    build_auth_header = function(a1) -- Line: 67; upvalues: Version (val); types: a1: table
        return (("Sentry sentry_version=%*, sentry_key=%*, sentry_client=sentry-lua/%*"):format(Version.SENTRY_VERSION, a1.public_key, Version.SDK_VERSION))
    end,
}