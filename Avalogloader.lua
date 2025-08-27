pcall(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Babyhamsta/RBLX_Scripts/main/Universal/CloneRef.lua", true))()
end)

local Avalog = game:GetObjects("rbxassetid://122214542643927")[1]

local charset = {}
for i = 48, 57 do table.insert(charset, string.char(i)) end
for i = 65, 90 do table.insert(charset, string.char(i)) end
for i = 97,122 do table.insert(charset, string.char(i)) end
function RandomCharacters(length)
    if length > 0 then
        return RandomCharacters(length - 1) .. charset[math.random(1, #charset)]
    else
        return ""
    end
end
Avalog.Name = RandomCharacters(math.random(5, 15))

if gethui then
    Avalog.Parent = gethui()
elseif syn and syn.protect_gui then
    syn.protect_gui(Avalog)
    Avalog.Parent = cloneref(game:GetService("CoreGui"))
else
    Avalog.Parent = cloneref(game:GetService("CoreGui"))
end

local function Load(Obj)
    local function GiveOwnGlobals(Func, Script)
        local Fenv = {}
        local RealFenv = {script = Script}
        setmetatable(Fenv, {
            __index = function(_, k)
                return RealFenv[k] or getfenv()[k]
            end,
            __newindex = function(_, k, v)
                if RealFenv[k] == nil then
                    getfenv()[k] = v
                else
                    RealFenv[k] = v
                end
            end
        })
        setfenv(Func, Fenv)
        return Func
    end

    local function LoadScripts(Script)
        if Script:IsA("LocalScript") or Script:IsA("Script") then
            task.spawn(GiveOwnGlobals(loadstring(Script.Source, "=" .. Script:GetFullName()), Script))
        end
        for _, child in ipairs(Script:GetChildren()) do
            LoadScripts(child)
        end
    end

    LoadScripts(Obj)
end

Load(Avalog)
