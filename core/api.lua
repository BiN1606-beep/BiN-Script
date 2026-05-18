--[[
    messy
]]

local function GetModules(CONFIG)
    local module = {}
    local adminModule = {}

    module.utils = {}
    module.stageData = {}

    function module.utils.TrueTable(t)
        local r = {}
        for i, v in ipairs(t) do
            r[v] = true
        end
        return r
    end
    local TrueTable = module.utils.TrueTable

    local coreFunctions = {}
    local coreFunctionMT = {}
    function coreFunctionMT:__call(...)
        return coreFunctions[self.f](...)
    end

    function module.SetCoreFunction (k, f) assert(type(f)=="function", "cannot set core function to non-function", 2)
        coreFunctions[k] = f
    end

    function module.GetCoreFunction (k)
        local f = coreFunctions[k]
        if not f then
            error("no core function: "..tostring(k), 2)
        end
        return setmetatable({f = k}, coreFunctionMT)
    end



    module.stageData.tokenize = {
        whitespace = TrueTable{" ","\t","\n","\r"},
        compound_chars = TrueTable{
            "==",
            ">=",
            "<=",
            "=>",
            "->",
            "<-",
            "::",
            "..",
            "|>",
            "<|",
            
            "...",
            "===",
            "<=>",
            "<->",
        }
    }

    module.stageData.evaluate = {}

    module.stageData.preparse = {
        ["command prefix"] = CONFIG.userPreferences.preparse["command prefix"],
        commands = {
            ["paste"] = function (api, path)
                local f = assert(io.open(path), "failed to open path")
                local r = f:read("a")
                f:close()
                return r
            end,
            ["import"] = function (api, path)
                local module = require(path)(api)

            end
        }
    }



    return module, adminModule
end

return GetModules