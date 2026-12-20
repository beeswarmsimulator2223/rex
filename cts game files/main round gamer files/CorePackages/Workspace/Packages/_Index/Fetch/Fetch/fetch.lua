-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Fetch.Fetch.fetch
-- Decompile time: 2.39 ms

local Parent = script.Parent.Parent
local Error = (require(Parent.LuauPolyfill)).Error
local Promise = require(Parent.Promise)
local Response = require(script.Parent.Response).Response
local Request = (require(script.Parent.Request)).Request

local function parseResponse(a1) -- Line: 34; upvalues: Response (val); types: a1: table
    return Response.new(
        a1.Body,
        {
            status = a1.StatusCode,
            statusText = a1.StatusMessage,
            headers = a1.Headers,
        }
    )
end

return function(a1)
    -- Line: 44
    -- upvalues: Promise (val), Request (val), Error (val), Response (val)
    -- types: a1: userdata
    return function(a1_2, a2)
        -- Line: 45
        -- upvalues: Promise (upval), Request (upval), Error (upval), a1 (val), Response (upval)
        return Promise.new(function(a1_3, a2_2)
            -- Line: 46
            -- upvalues: Request (upval), a1_2 (val), a2 (val), Error (upval), a1 (upval), Response (upval)
            local success, err = pcall(function() -- Line: 47; upvalues: Request (upval), a1_2 (upval), a2 (upval)
                return Request.new(a1_2, a2)
            end)

            if not success then
                a2_2(Error.new(err))
                return
            end

            ;(a1:RequestInternal({
                Url = err.url,
                Method = err.method,
                Body = err.body,
                Headers = err.headers.headerList,
                CachePolicy = err.cache,
            })):Start(function(a1, a2)
                -- Line: 66
                -- upvalues: err (val), a2_2 (val), Error (upval), Response (upval), a1_3 (val)
                if not a1 then
                    err.signal:fire()
                    a2_2(Error.new(a2.ErrorMessage))

                    return
                end

                local Body = a2.Body
                a1_3(
                    (Response.new(
                        Body,
                        {
                            status = a2.StatusCode,
                            statusText = a2.StatusMessage,
                            headers = a2.Headers,
                        }
                    ))
                )
            end)
        end)
    end
end