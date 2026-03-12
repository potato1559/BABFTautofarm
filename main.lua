-- OpenSource Autofarm
-- By im.frog
-- discord.gg/autobuild

local plr = game:GetService("Players").LocalPlayer
local VirtualUser = game:GetService("VirtualUser")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local stages = workspace.BoatStages.NormalStages
local goldchest = workspace.BoatStages.NormalStages.TheEnd.GoldenChest.Trigger

local farming = false
local antiak = false
local farms = 0
local seshstart = tick()
local ismin = false

print("OpenSource Autofarm | By im.frog | discord.gg/autobuild")

local gui = Instance.new("ScreenGui")
gui.Name = "frogfarm"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = game.CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0,320,0,340)
main.Position = UDim2.new(0.5,-160,0.5,-170)
main.BackgroundColor3 = Color3.fromRGB(10,10,18)
main.BorderSizePixel = 0
main.Parent = gui
Instance.new("UICorner",main).CornerRadius = UDim.new(0,12)

local outstroke = Instance.new("UIStroke",main)
outstroke.Color = Color3.fromRGB(255,185,0)
outstroke.Thickness = 1.5
outstroke.Transparency = 0.35

local topbar = Instance.new("Frame")
topbar.Size = UDim2.new(1,0,0,44)
topbar.BackgroundColor3 = Color3.fromRGB(255,185,0)
topbar.BorderSizePixel = 0
topbar.Parent = main
Instance.new("UICorner",topbar).CornerRadius = UDim.new(0,12)

local tbfix = Instance.new("Frame")
tbfix.Size = UDim2.new(1,0,0.5,0)
tbfix.Position = UDim2.new(0,0,0.5,0)
tbfix.BackgroundColor3 = Color3.fromRGB(255,185,0)
tbfix.BorderSizePixel = 0
tbfix.Parent = topbar

local titlelbl = Instance.new("TextLabel")
titlelbl.Size = UDim2.new(1,-100,1,0)
titlelbl.Position = UDim2.new(0,14,0,0)
titlelbl.BackgroundTransparency = 1
titlelbl.Text = "⛵  FROG AUTOFARM"
titlelbl.TextColor3 = Color3.fromRGB(10,10,18)
titlelbl.TextSize = 14
titlelbl.Font = Enum.Font.GothamBold
titlelbl.TextXAlignment = Enum.TextXAlignment.Left
titlelbl.Parent = topbar

local bylbl = Instance.new("TextLabel")
bylbl.Size = UDim2.new(1,-100,0,14)
bylbl.Position = UDim2.new(0,14,1,-15)
bylbl.BackgroundTransparency = 1
bylbl.Text = "by im.frog"
bylbl.TextColor3 = Color3.fromRGB(30,30,50)
bylbl.TextSize = 10
bylbl.Font = Enum.Font.Gotham
bylbl.TextXAlignment = Enum.TextXAlignment.Left
bylbl.Parent = topbar

local minbtn = Instance.new("TextButton")
minbtn.Size = UDim2.new(0,30,0,24)
minbtn.Position = UDim2.new(1,-38,0.5,-12)
minbtn.BackgroundColor3 = Color3.fromRGB(10,10,18)
minbtn.BackgroundTransparency = 0.25
minbtn.Text = "—"
minbtn.TextColor3 = Color3.fromRGB(255,185,0)
minbtn.TextSize = 13
minbtn.Font = Enum.Font.GothamBold
minbtn.BorderSizePixel = 0
minbtn.Parent = topbar
Instance.new("UICorner",minbtn).CornerRadius = UDim.new(0,6)

local body = Instance.new("Frame")
body.Size = UDim2.new(1,0,1,-44)
body.Position = UDim2.new(0,0,0,44)
body.BackgroundTransparency = 1
body.Parent = main

local statsf = Instance.new("Frame")
statsf.Size = UDim2.new(1,-24,0,76)
statsf.Position = UDim2.new(0,12,0,10)
statsf.BackgroundColor3 = Color3.fromRGB(18,18,30)
statsf.BorderSizePixel = 0
statsf.Parent = body
Instance.new("UICorner",statsf).CornerRadius = UDim.new(0,10)
local ss = Instance.new("UIStroke",statsf)
ss.Color = Color3.fromRGB(255,185,0)
ss.Thickness = 1
ss.Transparency = 0.7

local function statblock(xoff, ltext, defval)
	local c = Instance.new("Frame")
	c.Size = UDim2.new(0.33,0,1,0)
	c.Position = UDim2.new(xoff,0,0,0)
	c.BackgroundTransparency = 1
	c.Parent = statsf
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1,0,0,16)
	l.Position = UDim2.new(0,0,0,10)
	l.BackgroundTransparency = 1
	l.Text = ltext
	l.TextColor3 = Color3.fromRGB(140,140,165)
	l.TextSize = 10
	l.Font = Enum.Font.Gotham
	l.Parent = c
	local v = Instance.new("TextLabel")
	v.Size = UDim2.new(1,0,0,28)
	v.Position = UDim2.new(0,0,0,30)
	v.BackgroundTransparency = 1
	v.Text = defval
	v.TextColor3 = Color3.fromRGB(255,185,0)
	v.TextSize = 20
	v.Font = Enum.Font.GothamBold
	v.Parent = c
	return v
end

local farmlbl = statblock(0,"FARMS","0")
local blocklbl = statblock(0.335,"GOLD BLOCKS","0")
local timelbl = statblock(0.67,"SESSION","00:00")

for _,x in ipairs({0.335,0.67}) do
	local d = Instance.new("Frame")
	d.Size = UDim2.new(0,1,0.6,0)
	d.Position = UDim2.new(x,0,0.2,0)
	d.BackgroundColor3 = Color3.fromRGB(255,185,0)
	d.BackgroundTransparency = 0.75
	d.BorderSizePixel = 0
	d.Parent = statsf
end

local statusbar = Instance.new("Frame")
statusbar.Size = UDim2.new(1,-24,0,30)
statusbar.Position = UDim2.new(0,12,0,96)
statusbar.BackgroundColor3 = Color3.fromRGB(18,18,30)
statusbar.BorderSizePixel = 0
statusbar.Parent = body
Instance.new("UICorner",statusbar).CornerRadius = UDim.new(0,8)

local sdot = Instance.new("Frame")
sdot.Size = UDim2.new(0,8,0,8)
sdot.Position = UDim2.new(0,10,0.5,-4)
sdot.BackgroundColor3 = Color3.fromRGB(80,80,110)
sdot.BorderSizePixel = 0
sdot.Parent = statusbar
Instance.new("UICorner",sdot).CornerRadius = UDim.new(1,0)

local stxt = Instance.new("TextLabel")
stxt.Size = UDim2.new(1,-28,1,0)
stxt.Position = UDim2.new(0,26,0,0)
stxt.BackgroundTransparency = 1
stxt.Text = "Idle"
stxt.TextColor3 = Color3.fromRGB(150,150,175)
stxt.TextSize = 11
stxt.Font = Enum.Font.Gotham
stxt.TextXAlignment = Enum.TextXAlignment.Left
stxt.Parent = statusbar

local function setstatus(txt, on)
	stxt.Text = txt
	sdot.BackgroundColor3 = on and Color3.fromRGB(80,220,120) or Color3.fromRGB(80,80,110)
end

local startbtn = Instance.new("TextButton")
startbtn.Size = UDim2.new(1,-24,0,40)
startbtn.Position = UDim2.new(0,12,0,136)
startbtn.BackgroundColor3 = Color3.fromRGB(255,185,0)
startbtn.Text = "▶  START FARM"
startbtn.TextColor3 = Color3.fromRGB(10,10,18)
startbtn.TextSize = 13
startbtn.Font = Enum.Font.GothamBold
startbtn.BorderSizePixel = 0
startbtn.Parent = body
Instance.new("UICorner",startbtn).CornerRadius = UDim.new(0,10)

local aafkbtn = Instance.new("TextButton")
aafkbtn.Size = UDim2.new(0.5,-15,0,40)
aafkbtn.Position = UDim2.new(0,12,0,186)
aafkbtn.BackgroundColor3 = Color3.fromRGB(20,20,34)
aafkbtn.Text = "🛡  ANTI-AFK: OFF"
aafkbtn.TextColor3 = Color3.fromRGB(200,200,220)
aafkbtn.TextSize = 12
aafkbtn.Font = Enum.Font.GothamBold
aafkbtn.BorderSizePixel = 0
aafkbtn.Parent = body
Instance.new("UICorner",aafkbtn).CornerRadius = UDim.new(0,10)
local aafkstroke = Instance.new("UIStroke",aafkbtn)
aafkstroke.Color = Color3.fromRGB(60,60,90)
aafkstroke.Thickness = 1

local discordbtn = Instance.new("TextButton")
discordbtn.Size = UDim2.new(0.5,-15,0,40)
discordbtn.Position = UDim2.new(0.5,3,0,186)
discordbtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
discordbtn.Text = "🔗  COPY DISCORD"
discordbtn.TextColor3 = Color3.fromRGB(255,255,255)
discordbtn.TextSize = 12
discordbtn.Font = Enum.Font.GothamBold
discordbtn.BorderSizePixel = 0
discordbtn.Parent = body
Instance.new("UICorner",discordbtn).CornerRadius = UDim.new(0,10)

local drag,dragstart,startpos
topbar.InputBegan:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 then
		drag = true
		dragstart = inp.Position
		startpos = main.Position
	end
end)
topbar.InputChanged:Connect(function(inp)
	if drag and inp.UserInputType == Enum.UserInputType.MouseMovement then
		local d = inp.Position - dragstart
		main.Position = UDim2.new(startpos.X.Scale,startpos.X.Offset+d.X,startpos.Y.Scale,startpos.Y.Offset+d.Y)
	end
end)
topbar.InputEnded:Connect(function(inp)
	if inp.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
end)

minbtn.MouseButton1Click:Connect(function()
	ismin = not ismin
	if ismin then
		body.Visible = false
		main.Size = UDim2.new(0,320,0,44)
		minbtn.Text = "▢"
	else
		body.Visible = true
		main.Size = UDim2.new(0,320,0,340)
		minbtn.Text = "—"
	end
end)

discordbtn.MouseButton1Click:Connect(function()
	setclipboard("discord.gg/autobuild")
	local og = discordbtn.Text
	discordbtn.Text = "✓  COPIED!"
	discordbtn.BackgroundColor3 = Color3.fromRGB(60,200,120)
	task.wait(1.5)
	discordbtn.Text = og
	discordbtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
end)

aafkbtn.MouseButton1Click:Connect(function()
	antiak = not antiak
	if antiak then
		aafkbtn.Text = "🛡  ANTI-AFK: ON"
		aafkbtn.BackgroundColor3 = Color3.fromRGB(30,80,40)
		aafkstroke.Color = Color3.fromRGB(80,200,100)
		aafkbtn.TextColor3 = Color3.fromRGB(100,240,130)
	else
		aafkbtn.Text = "🛡  ANTI-AFK: OFF"
		aafkbtn.BackgroundColor3 = Color3.fromRGB(20,20,34)
		aafkstroke.Color = Color3.fromRGB(60,60,90)
		aafkbtn.TextColor3 = Color3.fromRGB(200,200,220)
	end
end)

startbtn.MouseButton1Click:Connect(function()
	farming = not farming
	if farming then
		startbtn.Text = "⏹  STOP FARM"
		startbtn.BackgroundColor3 = Color3.fromRGB(220,60,60)
		startbtn.TextColor3 = Color3.fromRGB(255,255,255)
		setstatus("Farm running...", true)
	else
		startbtn.Text = "▶  START FARM"
		startbtn.BackgroundColor3 = Color3.fromRGB(255,185,0)
		startbtn.TextColor3 = Color3.fromRGB(10,10,18)
		setstatus("Idle", false)
	end
end)

RunService.Heartbeat:Connect(function()
	local e = tick()-seshstart
	timelbl.Text = string.format("%02d:%02d",math.floor(e/60),math.floor(e%60))
	farmlbl.Text = tostring(farms)
	blocklbl.Text = tostring(farms)
	if antiak then
		VirtualUser:CaptureController()
		VirtualUser:ClickButton2(Vector2.new())
	end
end)

local function dowin()
	repeat task.wait() until plr.Character
	local char = plr.Character or plr:WaitForChild("Character")
	repeat task.wait() until char:FindFirstChild("HumanoidRootPart")
	local root = char:FindFirstChild("HumanoidRootPart")
	repeat task.wait() until char:FindFirstChild("Humanoid")
	local hum = char:FindFirstChildWhichIsA("Humanoid")

	setstatus("going thru caves...", true)
	for i = 1,10 do
		local s = stages:FindFirstChild("CaveStage"..tostring(i))
		if not s then continue end
		local bp = s:FindFirstChild("DarknessPart")
		if not bp then continue end
		for _ = 1,20 do
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
			root.CFrame = bp.CFrame
			root.AssemblyLinearVelocity = Vector3.new(0,0,0)
			task.wait(0.1)
		end
	end

	setstatus("grabbing chest...", true)
	for i = 1,300 do
		root.CFrame = goldchest.CFrame
		root.AssemblyLinearVelocity = Vector3.new(0,0,0)
		task.wait(0.1)
		if not (string.sub(root:GetFullName():lower(),1,9) == "workspace") then break end
		if i >= 200 then hum.Health = 0 end
	end
end

task.spawn(function()
	while task.wait() do
		if farming then
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
			dowin()
			farms += 1
			setstatus("done run #"..tostring(farms)..", looping...", true)
			task.wait(1)
		end
	end
end)
