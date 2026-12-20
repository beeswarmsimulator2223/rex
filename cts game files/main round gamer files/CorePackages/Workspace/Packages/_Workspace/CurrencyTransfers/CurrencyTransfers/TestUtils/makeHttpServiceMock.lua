-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CurrencyTransfers.CurrencyTransfers.TestUtils.makeHttpServiceMock
-- Decompile time: 1.00 ms

local HttpService = game:GetService("HttpService")
return function(a1, a2) -- Line: 3; upvalues: HttpService (val); types: a1: number
    return {
        RequestInternal = function(a1_2, a2_2) -- Line: 9; upvalues: HttpService (upval), a2 (val), a1 (val)
            a1_2.lastRequestParams = a2_2
            return {
                Start = function(a1_2, a2_2) -- Line: 12; upvalues: HttpService (upval), a2 (upval), a1 (upval)
                    task.defer(function()
                        -- Line: 13
                        -- upvalues: HttpService (upval), a2 (upval), a1 (upval), a2_2 (val)
                        a2_2(
                            true,
                            {
                                Body = HttpService:JSONEncode(
                                    a2 or {}
                                ),
                                StatusCode = a1,
                            }
                        )
                    end)
                end,
            }
        end,
        JSONEncode = function(self, a2) -- Line: 24; upvalues: HttpService (upval)
            self.lastEncodedBody = a2
            return HttpService:JSONEncode(a2)
        end,
        JSONDecode = function(a1, a2) -- Line: 29; upvalues: HttpService (upval)
            return HttpService:JSONDecode(a2)
        end,
    }
end