--[[
    edit text file, handle commands starting with a reserved prefix
]]

if not table.unpack then
    table.unpack = unpack
end

local PREFIX = "#"

local function GetModule (API)
    local module = {}

    PREFIX = API.stageData.preparse["command prefix"]

    local Tokenize = API.GetCoreFunction("Tokenize")

    function module.Preparse (str)
        local pl = 1
        local pf = 1

        while pf <= #str do

            if str:sub(pf, pf) == PREFIX and str:sub(pf-1, pf-1) ~= [[\]] then
                pf = pf + 1

                local commands = API.stageData.preparse.commands

                local found = false
                local foundName = ""
                for i, v in pairs(commands) do
                    if i == str:sub(pf, pf+#i-1) then
                        found = v
                        foundName = i
                    end
                end

                if found then

                    pf = pf + #foundName
                    local npl = pf

                    while str:sub(pf,pf) ~= "\n" do
                        pf = pf + 1
                    end

                    local t = Tokenize(str:sub(npl, pf))
                    local s = found(API, table.unpack(t))

                    str = str:sub(1, pl-1)..(s or "")..str:sub(pf, -1)
                    pf = pl - 1

                elseif str:sub(pf, pf+1) == "#[" then

                    local lines = 0
                    while str:sub(pf, pf+2) ~= "]##" do
                        pf = pf + 1
                        if str:sub(pf, pf) == "\n" then
                            lines = lines + 1
                        end
                    end
                    pf = pf + 2
                    str = str:sub(1, pl-1).." "..string.rep("\n", lines)..str:sub(pf+1, -1)
                    pf = pl

                elseif str:sub(pf,pf) == "#" then

                    while str:sub(pf, pf) ~= "\n" do
                        pf = pf + 1
                    end
                    str = str:sub(1, pl-1)..str:sub(pf, -1)
                    pf = pl

                else
                    local s = ""
                    local p = pf-1
                    while str:sub(p,p) ~= "\n" do
                        p = p + 1
                    end
                    error("unknown preparse command: "..str:sub(pf-1, p))
                end

            end

            pf = pf + 1
            pl = pf
        end

        return str
    end

    return module
end

return GetModule