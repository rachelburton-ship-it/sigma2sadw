local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- default skins
local savedata = {Skin = {
 ["Assault Rifle"] = { Skin = "Boneclaw Rifle"},
 ["Handgun"] = { Skin = ""},
 ["Grenade"] = { Skin = "Water Balloon"},
 ["Exogun"] = { Skin = "Singularity"},
 ["Sniper"] = { Skin = "Keyper"},
 ["Scythe"] = { Skin = "Bug Net"},
 ["Knife"] = { Skin = "Candy Cane"},
 ["Revolver"] = { Skin = "Boneclaw Revolver"},
 ["Spray"] = { Skin = "Spray Bottle"},
 ["Energy Pistols"] = { Skin = "Void Pistols"},
 ["Shotgun"] = { Skin = "Shotkey"},
 ["Uzi"] = { Skin = "Keyzi"},
 ["Bow"] = { Skin = ""},
 ["Katana"] = { Skin = "Keytana"},
 ["Medkit"] = { Skin = ""},
 ["Trowel"] = { Skin = "Paintbrush"},
 ["Fists"] = { Skin = "Brass Knuckles" },
 ["Warper"] = { Skin = "" },
 ["Warpstone"] = { Skin = "Warpeye" },
 ["Freeze Ray"] = { Skin = "" }
}}

-- GUI SAFE
local playerGui = player:WaitForChild("PlayerGui")

local gui = Instance.new("ScreenGui")
gui.Name = "RivalsSkinMenu"
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Parent = gui
main.Size = UDim2.new(0,500,0,350)
main.Position = UDim2.new(.5,-250,.5,-175)
main.BackgroundColor3 = Color3.fromRGB(18,18,25)
main.BorderSizePixel = 0

local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.new(1,0,0,40)
title.Text = "RIVALS SKIN PICKER"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.TextScaled = true

local weaponList = Instance.new("ScrollingFrame")
weaponList.Parent = main
weaponList.Size = UDim2.new(.4,0,1,-50)
weaponList.Position = UDim2.new(0,5,0,45)
weaponList.CanvasSize = UDim2.new(0,0,5,0)
weaponList.BackgroundColor3 = Color3.fromRGB(25,25,35)

local skinList = Instance.new("ScrollingFrame")
skinList.Parent = main
skinList.Size = UDim2.new(.58,0,1,-50)
skinList.Position = UDim2.new(.42,0,0,45)
skinList.CanvasSize = UDim2.new(0,0,5,0)
skinList.BackgroundColor3 = Color3.fromRGB(25,25,35)

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Parent = weaponList
UIListLayout.Padding = UDim.new(0,4)

local UIListLayout2 = Instance.new("UIListLayout")
UIListLayout2.Parent = skinList
UIListLayout2.Padding = UDim.new(0,4)

-- fake skins
local allSkins = {
["Assault Rifle"]={"Boneclaw Rifle","Keyper Rifle","Void Rifle"},
["Knife"]={"Candy Cane","Bone Knife","Gold Knife"},
["Shotgun"]={"Shotkey","Bone Shotgun"},
["Uzi"]={"Keyzi","Void Uzi"},
["Katana"]={"Keytana","Void Katana"}
}

-- save
local function save()
if writefile then
if not isfolder("Celeste") then makefolder("Celeste") end
if not isfolder("Celeste/Rivals") then makefolder("Celeste/Rivals") end
if not isfolder("Celeste/Rivals/Config") then makefolder("Celeste/Rivals/Config") end

writefile(
"Celeste/Rivals/Config/Skins.txt",
HttpService:JSONEncode(savedata)
)
end
end

-- show skins
local function showSkins(weapon)

for _,v in pairs(skinList:GetChildren()) do
if not v:IsA("UIListLayout") then
v:Destroy()
end
end

for _,skin in pairs(allSkins[weapon] or {}) do
local b = Instance.new("TextButton")
b.Parent = skinList
b.Size = UDim2.new(1,-6,0,32)
b.Text = skin
b.BackgroundColor3 = Color3.fromRGB(45,45,65)
b.TextColor3 = Color3.new(1,1,1)

b.MouseButton1Click:Connect(function()
savedata.Skin[weapon] = savedata.Skin[weapon] or {Skin = ""}
savedata.Skin[weapon].Skin = skin
save()
end)

end
end

-- weapon buttons
for weapon,_ in pairs(savedata.Skin) do
local b = Instance.new("TextButton")
b.Parent = weaponList
b.Size = UDim2.new(1,-6,0,32)
b.Text = weapon
b.BackgroundColor3 = Color3.fromRGB(45,45,65)
b.TextColor3 = Color3.new(1,1,1)

b.MouseButton1Click:Connect(function()
showSkins(weapon)
end)
end

-- toggle key
game:GetService("UserInputService").InputBegan:Connect(function(i,g)
if g then return end
if i.KeyCode == Enum.KeyCode.RightShift then
main.Visible = not main.Visible
end
end)