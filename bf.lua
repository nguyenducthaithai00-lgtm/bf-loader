-- Deobfuscated by ccjvwsod on Discord
-- Detected obfuscation: Luraph v15
-- Local names are inferred from use (the original names are not in the bytecode)

local n = 44831187

if getgenv().LoadScript then
	print("[Teddy Hub] Script is already running")
	return
end

local function fn()
	if type(syn) == "table" then
		if type(syn.request) == "function" then
			return syn.request
		end
	end

	if type(request) ~= "function" then
		if type(http_request) ~= "function" then
			if type(http) == "table" then
				if type(http.request) == "function" then
					return http.request
				end
			end

			return nil
		end

		return http_request
	end

	return request
end

local tbl = {}
local genv = getgenv()
local v = nil
local v2 = nil

local function fn2(arg, namecall)
	setreadonly(arg, false)
	arg.__namecall = namecall
	setreadonly(arg, true)
end

tbl.setAimRemoteHook = function(arg)
	if not arg then
		if not v then
			return
		end
	end

	local v3 = getrawmetatable(game)

	if arg then
		if v then
			return
		end
		local namecall = v3.__namecall
		local v4 = nil

		v4 = newcclosure(function(arg2, ...)
			local v5 = table.pack(...)
			if v ~= v4 then
				return namecall(arg2, ...)
			end

			if getnamecallmethod() ~= "FireServer" then
				return namecall(arg2, ...)
			end

			if type(genv.__TeddyResolveAim) ~= "function" then
				return namecall(arg2, ...)
			end
			local str

			if arg2.Name ~= "RemoteEvent" and arg2.Name ~= "LegacyRemoteEvent" then
				if arg2.Name ~= "LeftClickRemote" then
					return namecall(arg2, ...)
				end
				str = "M1"
				local v6 = ...
				if typeof(v6) ~= "Vector3" then
					return namecall(arg2, table.unpack(v5, 1, v5.n))
				end
			else
				str = "Skill"
				local v6 = ...
				local kind = typeof(v6)

				if kind ~= "Vector3" then
					if kind ~= "CFrame" then
						return namecall(arg2, table.unpack(v5, 1, v5.n))
					end
				end
			end

			local v6 = getnamecallmethod()
			local ok, result = pcall(genv.__TeddyResolveAim, arg2, str)
			local str2, pack, v7, v8, flag

			if type(setnamecallmethod) ~= "function" then
				local v9, v10, position, unpack_, n2

				if str ~= "M1" then
					str2 = "CFrame"

					if ok then
						if typeof(result) ~= str2 then
							return namecall(arg2, table.unpack(v5, 1, v5.n))
						end
						pack = table.pack
						v7 = pack(table.unpack(v5, 1, v5.n))

						while true do
							if str ~= "M1" then
								v9 = typeof
								v10 = v7[1]

								if v9(v10) ~= "Vector3" then
									v8 = typeof
									str = v7[1]
									flag = v8(str) == "CFrame"
									str2 = str2 ~= "CFrame"
									if str2 then
										v7 = pack(table.unpack(flag, 1, flag.n))
										continue
									end

									if flag then
										v7[1] = result
									end

									break
								end

								position = result.Position
								v7[1] = position
								break
							else
								v7[1] = result
								break
							end
						end

						unpack_ = table.unpack
						n2 = v7.n
						return namecall(arg2, unpack_(v7, 1, n2))
					end
				else
					str2 = "Vector3"

					if ok then
						if typeof(result) ~= str2 then
							return namecall(arg2, table.unpack(v5, 1, v5.n))
						end
						pack = table.pack
						v7 = pack(table.unpack(v5, 1, v5.n))

						while true do
							if str ~= "M1" then
								v9 = typeof
								v10 = v7[1]

								if v9(v10) ~= "Vector3" then
									v8 = typeof
									str = v7[1]
									flag = v8(str) == "CFrame"
									str2 = str2 ~= "CFrame"
									if str2 then
										v7 = pack(table.unpack(flag, 1, flag.n))
										continue
									end

									if flag then
										v7[1] = result
									end

									break
								end

								position = result.Position
								v7[1] = position
								break
							else
								v7[1] = result
								break
							end
						end

						unpack_ = table.unpack
						n2 = v7.n
						return namecall(arg2, unpack_(v7, 1, n2))
					end
				end
			else
				setnamecallmethod(v6)

				if str ~= "M1" then
					str2 = "CFrame"

					if ok then
						if typeof(result) ~= str2 then
							return namecall(arg2, table.unpack(v5, 1, v5.n))
						end
						pack = table.pack
						v7 = pack(table.unpack(v5, 1, v5.n))

						while true do
							if str ~= "M1" then
								if typeof(v7[1]) ~= "Vector3" then
									v8 = typeof
									str = v7[1]
									flag = v8(str) == "CFrame"
									str2 = str2 ~= "CFrame"
									if str2 then
										v7 = pack(table.unpack(flag, 1, flag.n))
										continue
									end

									if flag then
										v7[1] = result
									end

									break
								end

								v7[1] = result.Position
								break
							else
								v7[1] = result
								break
							end
						end

						return namecall(arg2, table.unpack(v7, 1, v7.n))
					end
				else
					str2 = "Vector3"

					if ok then
						if typeof(result) ~= str2 then
							return namecall(arg2, table.unpack(v5, 1, v5.n))
						end
						pack = table.pack
						v7 = pack(table.unpack(v5, 1, v5.n))

						while true do
							if str ~= "M1" then
								if typeof(v7[1]) ~= "Vector3" then
									v8 = typeof
									str = v7[1]
									flag = v8(str) == "CFrame"
									str2 = str2 ~= "CFrame"
									if str2 then
										v7 = pack(table.unpack(flag, 1, flag.n))
										continue
									end

									if flag then
										v7[1] = result
									end

									break
								end

								v7[1] = result.Position
								break
							else
								v7[1] = result
								break
							end
						end

						return namecall(arg2, table.unpack(v7, 1, v7.n))
					end
				end
			end

			return namecall(arg2, table.unpack(v5, 1, v5.n))
		end)

		fn2(v3, v4)
		v = v4
		v2 = namecall
		return
	end

	local v4 = v
	local v5 = v2
	v = nil
	v2 = nil
	if v3.__namecall ~= v4 then
		return
	end
	fn2(v3, v5)
end

local tbl2

tbl2 = {
	bringTarget = nil,
	bringTargetCFrame = nil,
	collectedChestCount = 0,
	activeBoatTweens = 0,
	boatSpeedState = nil,
	upgradeBlacksmith = nil,
	dracoQuestStates = { "V2InProgress", "V3InProgress", "V2TurnInReady", "V3TurnInReady" },
	tikiBoatRoute = {
		Vector3.new(7415.8325, 24.000849, -6664.6826),
		Vector3.new(-4703.16, 24.00002, -7.8222027),
		Vector3.new(-8762.331, 23.999748, -452.25867),
		Vector3.new(-15018.063, 23.999054, 199.03154),
		Vector3.new(-16065.729, 23.999151, 421.89822),
	},
	hydraBoatRoute = {
		Vector3.new(7415.8325, 24.000849, -6664.6826),
		Vector3.new(1162.8353, 24.000189, -1825.8121),
		Vector3.new(2517.8875, 24.000118, 5109.431),
		Vector3.new(5172.726, 23.999813, 3893.6245),
		Vector3.new(5203.809, 24.00104, 2013.0905),
	},
	tikiMobNames = { "Isle Champion", "Serpent Hunter", "Skull Slayer", "Sun-kissed Warrior" },
	protectedCall = pcall,
	restoreThreadCapabilities = function(arg)
		if type(setthreadidentity) ~= "function" then
			return
		end

		if arg == nil then
			if type(getthreadidentity) == "function" then
				local ok, result = pcall(getthreadidentity)

				if ok then
					if type(result) == "number" then
						arg = result
					end
				end
			end
		end

		if type(arg) ~= "number" then
			return
		end
		pcall(setthreadidentity, arg)
	end,
	callGameModule = function(arg, ...)
		local v3 = nil

		if type(getthreadidentity) == "function" then
			local ok, result = pcall(getthreadidentity)
			v3 = nil

			if ok then
				v3 = nil

				if type(result) == "number" then
					v3 = result
				end
			end
		end

		local pack = table.pack
		local v4 = pcall
		local v5 = table.pack(...)
		v5.n = 2 + v5.n - 1
		table.move(v5, 1, v5.n, 2, v5)
		v5[1] = arg
		local v6 = pack(v4(table.unpack(v5, 1, v5.n)))
		tbl2.restoreThreadCapabilities(v3)
		return table.unpack(v6, 1, v6.n)
	end,
	callAsGameScript = function(arg, ...)
		local kind = type(getthreadidentity)
		local v3 = nil

		if kind ~= "function" then
			if v3 then
				if v3 > 2 then
					if type(setthreadidentity) == "function" then
						pcall(setthreadidentity, 2)
					end
				end
			end
		else
			local ok, result = pcall(getthreadidentity)
			v3 = nil

			if ok then
				v3 = nil

				if type(result) ~= "number" then
					if v3 then
						if v3 > 2 then
							if type(setthreadidentity) == "function" then
								pcall(setthreadidentity, 2)
							end
						end
					end
				else
					v3 = result

					if v3 then
						if v3 > 2 then
							if type(setthreadidentity) == "function" then
								pcall(setthreadidentity, 2)
							end
						end
					end
				end
			elseif v3 then
				if v3 > 2 then
					if type(setthreadidentity) == "function" then
						pcall(setthreadidentity, 2)
					end
				end
			end
		end

		local pack = table.pack
		local v4 = pcall
		local v5 = table.pack(...)
		v5.n = 2 + v5.n - 1
		table.move(v5, 1, v5.n, 2, v5)
		v5[1] = arg
		local v6 = pack(v4(table.unpack(v5, 1, v5.n)))
		tbl2.restoreThreadCapabilities(v3)
		return table.unpack(v6, 1, v6.n)
	end,
	nextEntry = next,
	toNumber = tonumber,
	iteratePairs = pairs,
	iterateArray = ipairs,
	valueType = typeof,
}

local v3 = tostring

tbl2.toText = function(arg)
	local kind = type(arg)

	if kind ~= "string" then
		if kind ~= "number" then
			if kind ~= "boolean" then
				local v4, v5 = tbl2.protectedCall(v3, arg)
				if v4 then
					return v5
				end
				return ""
			end

			return "" .. arg
		end

		return "" .. arg
	end

	return arg
end

game:GetService("HttpService")

local function fn3()
	local localPlayer = tbl2.localPlayer

	if not localPlayer then
		localPlayer = game:GetService("Players").LocalPlayer
		if not localPlayer then
			return localPlayer
		end
	end

	return (localPlayer:FindFirstChild("Backpack"))
end

local function fn4(arg)
	local v4 = fn3()

	if v4 then
		if type(arg) == "string" then
			local v5 = v4:FindFirstChild(arg)
			if v5 then
				return v5
			end
		end
	end

	return nil
end

_ = function()
	local v4 = fn3()

	if v4 then
		local children = v4:GetChildren()
		if children then
			return children
		end
	end

	return {}
end

_ = function(arg, arg2, arg3)
	local v4 = fn4(arg)

	if v4 then
		v4 = v4:FindFirstChild(arg2)
		if v4 then
			return (v4:FindFirstChild(arg3))
		end
	end

	return v4
end

local function fn5()
	local localPlayer = tbl2.localPlayer
	local character, humanoid, humanoidRootPart

	if localPlayer then
		character = localPlayer.Character

		if character then
			humanoid = character:FindFirstChildOfClass("Humanoid")
			humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

			if humanoid then
				if not (humanoid.Health <= 0) then
					if humanoidRootPart then
						return character, humanoid, humanoidRootPart
					end
					return nil
				end

				return nil
			end
		end

		return nil
	else
		localPlayer = game:GetService("Players").LocalPlayer

		if localPlayer then
			character = localPlayer.Character

			if character then
				humanoid = character:FindFirstChildOfClass("Humanoid")
				humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

				if humanoid then
					if not (humanoid.Health <= 0) then
						if humanoidRootPart then
							return character, humanoid, humanoidRootPart
						end
						return nil
					end

					return nil
				end

				return nil
			end
		end
	end

	return nil
end

tbl2.seaPilotSeated = function(arg, arg2, arg3)
	local flag = arg ~= nil

	if flag then
		flag = arg2 ~= nil

		if flag then
			flag = arg3 ~= nil

			if flag then
				flag = arg.Health > 0

				if flag then
					flag = arg.Sit == true

					if flag then
						flag = arg.SeatPart == arg2

						if flag then
							flag = arg2.Occupant == arg
							if flag then
								return (arg3.Position - arg2.Position).Magnitude <= 12
							end
						end
					end
				end
			end
		end
	end

	return flag
end

_ = function()
	local v4 = fn5()
	local stun, busy

	if v4 then
		stun = v4:FindFirstChild("Stun")
		busy = v4:FindFirstChild("Busy")
	else
		stun = v4
		busy = v4
	end

	local flag = v4 ~= nil

	if flag then
		if stun then
			flag = stun.Value == 0

			if flag then
				flag = not busy
				if busy then
					return busy.Value ~= true
				end
			end
		else
			flag = not busy
			if busy then
				return busy.Value ~= true
			end
		end
	end

	return flag
end

local function fn6(arg)
	if arg then
		if arg.Parent then
			local humanoid = arg:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")

			if humanoid then
				if not (humanoid.Health <= 0) then
					if humanoidRootPart then
						return humanoidRootPart, humanoid
					end
					return nil
				end

				return nil
			end

			return nil
		end

		return nil
	end

	return nil
end

local function fn7(arg)
	if arg then
		if arg.Parent then
			local name = arg.Name
			local v4 = nil
			local humanoidRootPart, health, humanoid, health2, flag, v5, str

			if name ~= "SeaBeast1" then
				local name2 = arg.Name
				v4 = nil
				local isA, findFirstChild, findFirstChildOfClass, health3, isA2, v6, value, name3, findFirstChild2, findFirstChild3, findFirstChild4, v7, text, text2, match, gsub

				if name2 ~= "Terrorshark" then
					local engine = arg:FindFirstChild("Engine")
					v4 = nil
					local findFirstChild5

					if engine then
						local isA3 = engine.IsA
						v4 = nil

						if isA3(engine, "BasePart") then
							v4 = engine
							humanoidRootPart = v4
							isA = humanoidRootPart.IsA

							if isA(humanoidRootPart, "BasePart") then
								findFirstChild = arg.FindFirstChild
								health = findFirstChild(arg, "Health")
								findFirstChildOfClass = arg.FindFirstChildOfClass
								humanoid = findFirstChildOfClass(arg, "Humanoid")

								if humanoid then
									health3 = humanoid.Health
									if health3 <= 0 then
										return nil
									end
								end

								if health then
									isA2 = health.IsA

									if isA2(health, "ValueBase") then
										v6 = tonumber
										value = health.Value
										health2 = v6(value) or humanoid and humanoid.Health
									else
										health2 = humanoid and humanoid.Health
									end
								else
									health2 = humanoid and humanoid.Health
								end

								if health2 == nil then
									name3 = arg.Name

									if name3 == "SeaBeast1" then
										findFirstChild2 = arg.FindFirstChild
										health2 = findFirstChild2(arg, "HealthBBG")

										if health2 then
											findFirstChild3 = health2.FindFirstChild
											health2 = findFirstChild3(health2, "Frame")

											if health2 then
												findFirstChild4 = health2.FindFirstChild
												health2 = findFirstChild4(health2, "TextLabel")

												if health2 then
													v7 = type
													text = health2.Text
													flag = v7(text) == "string"

													if flag then
														text2 = health2.Text
														match = text2.match
														health2 = match(text2, "^%s*([%d,]+)%s*/")

														if health2 then
															v5 = tonumber
															gsub = health2.gsub
															str = gsub(health2, ",", "")
															health2 = v5(str)
														end
													else
														health2 = flag
													end
												end
											end
										end
									end
								end

								if type(health2) ~= "number" then
									return nil
								end

								if health2 ~= health2 then
									return nil
								end

								if not (health2 <= 0) then
									return humanoidRootPart, health2, humanoid, v4 ~= nil
								end
								return nil
							end

							return nil
						end

						if not v4 then
							findFirstChild5 = arg.FindFirstChild
							humanoidRootPart = findFirstChild5(arg, "HumanoidRootPart")

							if humanoidRootPart then
								isA = humanoidRootPart.IsA

								if isA(humanoidRootPart, "BasePart") then
									findFirstChild = arg.FindFirstChild
									health = findFirstChild(arg, "Health")
									findFirstChildOfClass = arg.FindFirstChildOfClass
									humanoid = findFirstChildOfClass(arg, "Humanoid")

									if humanoid then
										health3 = humanoid.Health
										if health3 <= 0 then
											return nil
										end
									end

									if health then
										isA2 = health.IsA

										if isA2(health, "ValueBase") then
											v6 = tonumber
											value = health.Value
											health2 = v6(value) or humanoid and humanoid.Health
										else
											health2 = humanoid and humanoid.Health
										end
									else
										health2 = humanoid and humanoid.Health
									end

									if health2 == nil then
										name3 = arg.Name

										if name3 == "SeaBeast1" then
											findFirstChild2 = arg.FindFirstChild
											health2 = findFirstChild2(arg, "HealthBBG")

											if health2 then
												findFirstChild3 = health2.FindFirstChild
												health2 = findFirstChild3(health2, "Frame")

												if health2 then
													findFirstChild4 = health2.FindFirstChild
													health2 = findFirstChild4(health2, "TextLabel")

													if health2 then
														v7 = type
														text = health2.Text
														flag = v7(text) == "string"

														if flag then
															text2 = health2.Text
															match = text2.match
															health2 = match(text2, "^%s*([%d,]+)%s*/")

															if health2 then
																v5 = tonumber
																gsub = health2.gsub
																str = gsub(health2, ",", "")
																health2 = v5(str)
															end
														else
															health2 = flag
														end
													end
												end
											end
										end
									end

									if type(health2) ~= "number" then
										return nil
									end

									if health2 ~= health2 then
										return nil
									end

									if not (health2 <= 0) then
										return humanoidRootPart, health2, humanoid, v4 ~= nil
									end
									return nil
								end

								return nil
							end

							return nil
						end

						humanoidRootPart = v4
					else
						if not v4 then
							findFirstChild5 = arg.FindFirstChild
							humanoidRootPart = findFirstChild5(arg, "HumanoidRootPart")

							if humanoidRootPart then
								isA = humanoidRootPart.IsA

								if isA(humanoidRootPart, "BasePart") then
									findFirstChild = arg.FindFirstChild
									health = findFirstChild(arg, "Health")
									findFirstChildOfClass = arg.FindFirstChildOfClass
									humanoid = findFirstChildOfClass(arg, "Humanoid")

									if humanoid then
										health3 = humanoid.Health
										if health3 <= 0 then
											return nil
										end
									end

									if health then
										isA2 = health.IsA

										if isA2(health, "ValueBase") then
											v6 = tonumber
											value = health.Value
											health2 = v6(value) or humanoid and humanoid.Health
										else
											health2 = humanoid and humanoid.Health
										end
									else
										health2 = humanoid and humanoid.Health
									end

									if health2 == nil then
										name3 = arg.Name

										if name3 == "SeaBeast1" then
											findFirstChild2 = arg.FindFirstChild
											health2 = findFirstChild2(arg, "HealthBBG")

											if health2 then
												findFirstChild3 = health2.FindFirstChild
												health2 = findFirstChild3(health2, "Frame")

												if health2 then
													findFirstChild4 = health2.FindFirstChild
													health2 = findFirstChild4(health2, "TextLabel")

													if health2 then
														v7 = type
														text = health2.Text
														flag = v7(text) == "string"

														if flag then
															text2 = health2.Text
															match = text2.match
															health2 = match(text2, "^%s*([%d,]+)%s*/")

															if health2 then
																v5 = tonumber
																gsub = health2.gsub
																str = gsub(health2, ",", "")
																health2 = v5(str)
															end
														else
															health2 = flag
														end
													end
												end
											end
										end
									end

									if type(health2) ~= "number" then
										return nil
									end

									if health2 ~= health2 then
										return nil
									end

									if not (health2 <= 0) then
										return humanoidRootPart, health2, humanoid, v4 ~= nil
									end
									return nil
								end

								return nil
							end

							return nil
						end

						humanoidRootPart = v4
					end

					isA = humanoidRootPart.IsA

					if isA(humanoidRootPart, "BasePart") then
						findFirstChild = arg.FindFirstChild
						health = findFirstChild(arg, "Health")
						findFirstChildOfClass = arg.FindFirstChildOfClass
						humanoid = findFirstChildOfClass(arg, "Humanoid")

						if humanoid then
							health3 = humanoid.Health
							if health3 <= 0 then
								return nil
							end
						end

						if health then
							isA2 = health.IsA

							if isA2(health, "ValueBase") then
								v6 = tonumber
								value = health.Value
								health2 = v6(value) or humanoid and humanoid.Health
							else
								health2 = humanoid and humanoid.Health
							end
						else
							health2 = humanoid and humanoid.Health
						end

						if health2 == nil then
							name3 = arg.Name

							if name3 == "SeaBeast1" then
								findFirstChild2 = arg.FindFirstChild
								health2 = findFirstChild2(arg, "HealthBBG")

								if health2 then
									findFirstChild3 = health2.FindFirstChild
									health2 = findFirstChild3(health2, "Frame")

									if health2 then
										findFirstChild4 = health2.FindFirstChild
										health2 = findFirstChild4(health2, "TextLabel")

										if health2 then
											v7 = type
											text = health2.Text
											flag = v7(text) == "string"

											if flag then
												text2 = health2.Text
												match = text2.match
												health2 = match(text2, "^%s*([%d,]+)%s*/")

												if health2 then
													v5 = tonumber
													gsub = health2.gsub
													str = gsub(health2, ",", "")
													health2 = v5(str)
												end
											else
												health2 = flag
											end
										end
									end
								end
							end
						end

						if type(health2) ~= "number" then
							return nil
						end

						if health2 ~= health2 then
							return nil
						end

						if not (health2 <= 0) then
							return humanoidRootPart, health2, humanoid, v4 ~= nil
						end
						return nil
					end

					return nil
				end

				if v4 then
					humanoidRootPart = v4
					isA = humanoidRootPart.IsA

					if isA(humanoidRootPart, "BasePart") then
						findFirstChild = arg.FindFirstChild
						health = findFirstChild(arg, "Health")
						findFirstChildOfClass = arg.FindFirstChildOfClass
						humanoid = findFirstChildOfClass(arg, "Humanoid")

						if humanoid then
							health3 = humanoid.Health
							if health3 <= 0 then
								return nil
							end
						end

						if health then
							isA2 = health.IsA

							if isA2(health, "ValueBase") then
								v6 = tonumber
								value = health.Value
								health2 = v6(value) or humanoid and humanoid.Health
							else
								health2 = humanoid and humanoid.Health
							end
						else
							health2 = humanoid and humanoid.Health
						end

						if health2 == nil then
							name3 = arg.Name

							if name3 == "SeaBeast1" then
								findFirstChild2 = arg.FindFirstChild
								health2 = findFirstChild2(arg, "HealthBBG")

								if health2 then
									findFirstChild3 = health2.FindFirstChild
									health2 = findFirstChild3(health2, "Frame")

									if health2 then
										findFirstChild4 = health2.FindFirstChild
										health2 = findFirstChild4(health2, "TextLabel")

										if health2 then
											v7 = type
											text = health2.Text
											flag = v7(text) == "string"

											if flag then
												text2 = health2.Text
												match = text2.match
												health2 = match(text2, "^%s*([%d,]+)%s*/")

												if health2 then
													v5 = tonumber
													gsub = health2.gsub
													str = gsub(health2, ",", "")
													health2 = v5(str)
												end
											else
												health2 = flag
											end
										end
									end
								end
							end
						end

						if type(health2) ~= "number" then
							return nil
						end

						if health2 ~= health2 then
							return nil
						end

						if not (health2 <= 0) then
							return humanoidRootPart, health2, humanoid, v4 ~= nil
						end
						return nil
					end

					return nil
				end

				humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart then
					isA = humanoidRootPart.IsA

					if isA(humanoidRootPart, "BasePart") then
						findFirstChild = arg.FindFirstChild
						health = findFirstChild(arg, "Health")
						findFirstChildOfClass = arg.FindFirstChildOfClass
						humanoid = findFirstChildOfClass(arg, "Humanoid")

						if humanoid then
							health3 = humanoid.Health
							if health3 <= 0 then
								return nil
							end
						end

						if health then
							isA2 = health.IsA

							if isA2(health, "ValueBase") then
								v6 = tonumber
								value = health.Value
								health2 = v6(value) or humanoid and humanoid.Health
							else
								health2 = humanoid and humanoid.Health
							end
						else
							health2 = humanoid and humanoid.Health
						end

						if health2 == nil then
							name3 = arg.Name

							if name3 == "SeaBeast1" then
								findFirstChild2 = arg.FindFirstChild
								health2 = findFirstChild2(arg, "HealthBBG")

								if health2 then
									findFirstChild3 = health2.FindFirstChild
									health2 = findFirstChild3(health2, "Frame")

									if health2 then
										findFirstChild4 = health2.FindFirstChild
										health2 = findFirstChild4(health2, "TextLabel")

										if health2 then
											v7 = type
											text = health2.Text
											flag = v7(text) == "string"

											if flag then
												text2 = health2.Text
												match = text2.match
												health2 = match(text2, "^%s*([%d,]+)%s*/")

												if health2 then
													v5 = tonumber
													gsub = health2.gsub
													str = gsub(health2, ",", "")
													health2 = v5(str)
												end
											else
												health2 = flag
											end
										end
									end
								end
							end
						end

						if type(health2) ~= "number" then
							return nil
						end

						if health2 ~= health2 then
							return nil
						end

						if not (health2 <= 0) then
							return humanoidRootPart, health2, humanoid, v4 ~= nil
						end
						return nil
					end

					return nil
				end

				return nil
			end

			if v4 then
				humanoidRootPart = v4

				if humanoidRootPart:IsA("BasePart") then
					health = arg:FindFirstChild("Health")
					humanoid = arg:FindFirstChildOfClass("Humanoid")

					if humanoid then
						if humanoid.Health <= 0 then
							return nil
						end
					end

					if health and health:IsA("ValueBase") then
						health2 = tonumber(health.Value) or humanoid and humanoid.Health
					else
						health2 = humanoid and humanoid.Health
					end

					if health2 == nil then
						if arg.Name == "SeaBeast1" then
							health2 = arg:FindFirstChild("HealthBBG")

							if health2 then
								health2 = health2:FindFirstChild("Frame")

								if health2 then
									health2 = health2:FindFirstChild("TextLabel")

									if health2 then
										flag = type(health2.Text) == "string"

										if flag then
											health2 = health2.Text:match("^%s*([%d,]+)%s*/")

											if health2 then
												v5 = tonumber
												str = health2:gsub(",", "")
												health2 = v5(str)
											end
										else
											health2 = flag
										end
									end
								end
							end
						end
					end

					if type(health2) ~= "number" then
						return nil
					end

					if health2 ~= health2 then
						return nil
					end

					if not (health2 <= 0) then
						return humanoidRootPart, health2, humanoid, v4 ~= nil
					end
					return nil
				end

				return nil
			end

			humanoidRootPart = arg:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart then
				if humanoidRootPart:IsA("BasePart") then
					health = arg:FindFirstChild("Health")
					humanoid = arg:FindFirstChildOfClass("Humanoid")

					if humanoid then
						if humanoid.Health <= 0 then
							return nil
						end
					end

					if health and health:IsA("ValueBase") then
						health2 = tonumber(health.Value) or humanoid and humanoid.Health
					else
						health2 = humanoid and humanoid.Health
					end

					if health2 == nil then
						if arg.Name == "SeaBeast1" then
							health2 = arg:FindFirstChild("HealthBBG")

							if health2 then
								health2 = health2:FindFirstChild("Frame")

								if health2 then
									health2 = health2:FindFirstChild("TextLabel")

									if health2 then
										flag = type(health2.Text) == "string"

										if flag then
											health2 = health2.Text:match("^%s*([%d,]+)%s*/")

											if health2 then
												v5 = tonumber
												str = health2:gsub(",", "")
												health2 = v5(str)
											end
										else
											health2 = flag
										end
									end
								end
							end
						end
					end

					if type(health2) ~= "number" then
						return nil
					end

					if health2 ~= health2 then
						return nil
					end

					if not (health2 <= 0) then
						return humanoidRootPart, health2, humanoid, v4 ~= nil
					end
					return nil
				end

				return nil
			end

			return nil
		end

		return nil
	end

	return nil
end

_ = function(arg)
	if arg then
		local healthBBG = arg:FindFirstChild("HealthBBG")

		if healthBBG then
			local frame = healthBBG:FindFirstChild("Frame")

			if frame then
				local textLabel = frame:FindFirstChild("TextLabel")

				if textLabel then
					if type(textLabel.Text) == "string" then
						local match = textLabel.Text:match("/%s*([%d,]+)")

						if match then
							local v4 = tonumber
							local str = match:gsub(",", "")
							local v5 = v4(str)
							if v5 then
								return v5
							end
						end
					end
				end
			end
		end
	end

	return nil
end

local tbl3 = { Stopped = false, CharacterControllers = {}, BoatControllers = {}, Revisions = {} }
local n2 = n + 2147348434
local n3 = n2 % 4294967296 - n2 % 4294967296 % 1

local tbl4 = {
	["Auto Break Gifts & Kill Christmas Mobs"] = true,
	["Auto Deliver Gifts via Chimney"] = true,
	["Auto Summon & Kill Krampus"] = true,
	["Start Farm"] = true,
	["Auto Present Event"] = true,
	["Auto Festive Gacha"] = true,
	["Auto Celestial Soldier"] = true,
	["Auto Rip Commander"] = true,
	["Auto Event Halloween"] = true,
	["Auto Attack Dungeon"] = true,
	["Auto Fishing"] = true,
	["Teleport To Fruit"] = true,
	["Auto Factory"] = true,
	["Auto Pirate Raid"] = true,
	["Auto Elite Hunter"] = true,
	["Auto Touch Pad Haki"] = true,
	["Auto Summon Rip Indra"] = true,
	["Attack Rip Indra"] = true,
	["Attack Soul Reaper"] = true,
	["Attack Dough King"] = true,
	["Attack Darkbeard"] = true,
	["Auto Raid"] = true,
	["Auto Sea Event"] = true,
	["Auto Shipwright"] = true,
	["Teleport Acient Clock"] = true,
	["Auto Upgrade Race V2-V3"] = true,
	["Auto Trial"] = true,
	["Auto Get Ghoul"] = true,
	["Auto Get Cyborg"] = true,
	["Auto Pull Lever"] = true,
	["Teleport To Kitsune Island"] = true,
	["Auto Spawn Kitsune Island"] = true,
	["Auto Collect Soul Ember"] = true,
	["Auto Summon Soul Ember"] = true,
	["Auto Attack Leviathan"] = true,
	["Auto Soul Guitar"] = true,
	["Auto CDK"] = true,
	["Auto Yama"] = true,
	["Auto Tushita"] = true,
	["Auto Upgrade Sword Inventory"] = true,
	["Teleport Player"] = true,
	["Auto Chest"] = true,
	["Farm Observation"] = true,
	["Auto Upgrade Gun Inventory"] = true,
	["Kill Boss"] = true,
	["Kill Mob"] = true,
	["Auto UP Observation V2"] = true,
	["Auto New World"] = true,
	["Auto Third World"] = true,
	["Tween Safe if have Items"] = true,
	["Teleport Frozen Dimension"] = true,
	["Auto Yoru Mini"] = true,
	["Auto Quest Dojo Trainer"] = true,
	["Auto Quest Dragon Hunter"] = true,
	["Auto Crafting Volcanic Magnet"] = true,
	["Auto Find Prehistoric Island"] = true,
	["Auto Find Mirage"] = true,
	["Auto Event Prehistoric Island"] = true,
	["Auto Collect Bone"] = true,
	["Auto Collect Berry"] = true,
	["Auto Upgrade Race V2-V3 Draco"] = true,
	["Auto Trial Draco"] = true,
	["Auto Get Rainbow Haki"] = true,
	["Follow Player Select"] = true,
	["Auto Tween To Prehistoric Island"] = true,
	["Auto Kill Golem"] = true,
	["Auto Fix Volcano"] = true,
	["Multi Find Leviathan"] = true,
	["Fully Event Prehistoric Island"] = true,
	["Auto Multi Raid"] = true,
	["Auto Fire Shoot Heart Leviathan"] = true,
	["Auto Buy Chip and Attack Law"] = true,
	["Fully Trial Draco"] = true,
	["Auto Finish Train Quest"] = true,
	["Auto Destroy IDK"] = true,
	["Auto Finish Train Draco Quest"] = true,
	["Auto TTK"] = true,
	["Auto Attack All Mob and Boss"] = true,
	["Auto Collect Egg"] = true,
	["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] = true,
	["Auto Chest Hop"] = true,
	["Kill players When complete Trial"] = true,
	["Auto Quest [Katakuri/Bone/Tyrant]"] = true,
	["Summon Darkbeard"] = true,
	["Summon Soul Reaper"] = true,
	["Summon Dough King"] = true,
	["Hop Server Elite Hunter"] = true,
	["Auto Tween To Event Fishing Spot"] = true,
	["Use Click M1 Fruit For Sea Event"] = true,
	["Hop Sever Raid"] = true,
	["Account Pick Slot Raid"] = true,
	["Account Start Dungeon"] = true,
	["Auto Join Dungeon"] = true,
	["Auto Sea Event With Friend"] = true,
	["Tween Until Have Sea Event"] = true,
	["Will Back When over 10km"] = true,
	["Auto Buy Boat Beast Hunter"] = true,
	["Auto Find Leviathan"] = true,
	["Auto Start Leviathan"] = true,
	["Drive Boat To Tiki"] = true,
	["Drive Boat To Hydra"] = true,
	["Tween Boat To Frozen Dimension"] = true,
	["Auto Get Fully Cyborg"] = true,
	["Auto Saber"] = true,
	["Auto Get Cyborg Hop Collect Chest"] = true,
	["Hop Server Get Ghoul"] = true,
}

local notsave = nil
local _zv_vm_snapshot2 = n3
local _zv_vm_snapshot1_1 = 2197423013

local tbl5 = {
	["Black Leg"] = true,
	["Fishman Karate"] = true,
	Electro = true,
	DragonClaw = true,
	SuperHuman = true,
	["Death Step"] = true,
	["Sharkman Karate"] = true,
	["Electric Claw"] = true,
	["Dragon Talon"] = true,
	["God Human"] = true,
	["Sanguine Art"] = true,
	["Teleport To Island"] = true,
	["Teleport To Npc"] = true,
	["Teleport Mirage"] = true,
	["Teleport Prehistoric Island"] = true,
}

local function fn8(arg, arg2)
	local num = tonumber(arg)

	if num ~= nil then
		if num ~= num then
			return arg2
		end

		if math.abs(num) ~= math.huge then
			return num
		end
		return arg2
	end

	return arg2
end

local function fn9(arg)
	if typeof(arg) ~= "CFrame" then
		return false
	end
	local v4 = ipairs
	local tbl6 = {}
	local getComponents = arg.GetComponents

	do
		local values = table.pack(getComponents(arg))
		table.move(values, 1, values.n, 1, tbl6)
	end

	for _, v5 in v4(tbl6) do
		if v5 ~= v5 then
			return false
		end

		if math.abs(v5) ~= math.huge then
			continue
		end
		return false
	end

	return true
end

_ = function(arg)
	if arg then
		local vehicleSeat = arg:FindFirstChild("VehicleSeat")

		if vehicleSeat then
			if tbl2.boatTweens then
				local v4 = tbl2.boatTweens[vehicleSeat]

				if v4 then
					if v4.PlaybackState == Enum.PlaybackState.Playing then
						return v4
					end

					if v4.PlaybackState == Enum.PlaybackState.Paused then
						return v4
					end
				end
			end
		end
	end

	return nil
end

local function fn10(arg)
	if pcall(function()
		local v4 = arg
		arg.Cancel(v4)
	end) then
		return
	end

	pcall(function()
		local v4 = arg
		arg.Destroy(v4)
	end)
end

local obj = setmetatable({}, { __mode = "k" })
local tbl6 = {}

local function fn11()
	return obj[coroutine.running() or tbl6]
end

tbl2.dojoAllowsMovement = function(arg)
	if Settings["Auto Quest Dojo Trainer"] ~= true then
		return true
	end

	if tbl2.dojoBusy then
		if arg then
			local flag = arg.Enabled["Auto Quest Dojo Trainer"] == true

			if not flag then
				flag = next(arg.Enabled) == nil
				if flag then
					return next(arg.Temporary) == nil
				end
			end

			return flag
		end

		return true
	end

	return true
end

tbl2.canChangeSharedQuest = function()
	local flag = fn11()
	flag = flag and flag.Enabled["Auto Quest Dojo Trainer"] == true
	local sharedQuestPending = tbl2.sharedQuestPending
	local flag2 = not sharedQuestPending
	if sharedQuestPending then
		return flag2
	end
	return not (Settings["Auto Quest Dojo Trainer"] == true and tbl2.dojoBusy and not flag)
end

tbl2.changeSharedQuest = function(arg, arg2, ...)
	if tbl2.canChangeSharedQuest() then
		tbl2.sharedQuestPending = true
		local pack = table.pack
		local v4 = pcall
		local invokeServer = arg.InvokeServer
		local v5 = table.pack(...)
		v5.n = 4 + v5.n - 1
		table.move(v5, 1, v5.n, 4, v5)
		v5[1] = invokeServer
		v5[2] = arg
		v5[3] = arg2
		local v6 = pack(v4(table.unpack(v5, 1, v5.n)))
		tbl2.sharedQuestPending = false

		if not v6[1] then
			error(v6[2], 0)
		end

		return table.unpack(v6, 2, v6.n)
	end

	return nil, "quest-busy"
end

local function fn12(arg)
	if tbl3.Stopped then
		return false
	end

	if not arg then
		arg = fn11()
		if not arg then
			return true
		end
	end

	if arg.Character then
		if fn5() ~= arg.Character then
			return false
		end
	end

	for k in pairs(arg.Enabled) do
		if Settings[k] ~= true then
			return false
		end

		if (tbl3.Revisions[k] or 0) ~= arg.Versions[k] then
			return false
		end
	end

	for k in pairs(arg.Temporary) do
		if type(notsave) ~= "table" then
			return false
		end

		if notsave[k] ~= true then
			return false
		end

		if (tbl3.Revisions[k] or 0) ~= arg.Versions[k] then
			return false
		end
	end

	return true
end

local function fn13(arg)
	local tbl7 = { Enabled = {}, Temporary = {}, Versions = {} }

	if arg then
		local character = arg.Character

		if character then
			tbl7.Character = character
		else
			tbl7.Character = fn5()
			if not arg then
				return tbl7
			end
		end
	else
		tbl7.Character = fn5()
		if not arg then
			return tbl7
		end
	end

	for k, v4 in pairs(arg.Enabled) do
		tbl7.Enabled[k] = v4
	end

	for k, v4 in pairs(arg.Temporary) do
		tbl7.Temporary[k] = v4
	end

	for k, version in pairs(arg.Versions) do
		tbl7.Versions[k] = version
	end

	return tbl7
end

local function fn14(arg, arg2, arg3, ...)
	if not arg3 then
		if not fn12(arg) then
			return
		end
	end

	local v4 = coroutine.running() or tbl6
	local v5 = obj[v4]
	obj[v4] = arg
	local v6 = table.pack(pcall(arg2, ...))
	obj[v4] = v5

	if not v6[1] then
		error(v6[2], 0)
	end

	return table.unpack(v6, 2, v6.n)
end

local movementOwnerLease = tbl2.movementOwnerLease or { Thread = nil, Owner = nil, Depth = 0, AcquiredAt = 0 }
tbl2.movementOwnerLease = movementOwnerLease

local function fn15(owner)
	local v4 = coroutine.running() or tbl6

	if movementOwnerLease.Thread then
		if movementOwnerLease.Thread ~= v4 then
			if coroutine.status(movementOwnerLease.Thread) ~= "dead" then
				return false, v4
			end
			movementOwnerLease.Thread = nil
			movementOwnerLease.Owner = nil
			movementOwnerLease.Depth = 0
			movementOwnerLease.AcquiredAt = 0
		end
	end

	if not movementOwnerLease.Thread then
		movementOwnerLease.Thread = v4
		movementOwnerLease.Owner = owner
		movementOwnerLease.AcquiredAt = os.clock()
	end

	local v5 = movementOwnerLease
	v5.Depth = v5.Depth + 1
	return true, v4
end

local function fn16(arg)
	if movementOwnerLease.Thread ~= arg then
		return
	end
	local v4 = movementOwnerLease
	local max = math.max
	local depth = movementOwnerLease.Depth
	local depth2

	if depth then
		depth2 = max(0, depth - 1)
	else
		depth2 = 0
	end

	v4.Depth = depth2
	if movementOwnerLease.Depth ~= 0 then
		return
	end
	movementOwnerLease.Thread = nil
	movementOwnerLease.Owner = nil
	movementOwnerLease.AcquiredAt = 0
end

local function fn17(arg, arg2, arg3, ...)
	local v4 = fn11()

	if fn12(v4) then
		local flag, v5, versions, v6, v7, v8

		if arg3 then
			local character, temporary, enabled, revisions, n4, pack, v9, v10, v11, unpack_, n5

			if type(notsave) ~= "table" then
				flag = not arg3

				if arg3 then
					if flag == true then
						v5 = fn13(v4)
						character = v5.Character

						if character then
							if arg3 then
								temporary = v5.Temporary
								temporary[arg] = true
							else
								enabled = v5.Enabled
								enabled[arg] = true
							end

							versions = v5.Versions
							revisions = tbl3.Revisions
							n4 = revisions[arg] or 0
							versions[arg] = n4
							v6, v7 = fn15(arg)

							if v6 then
								pack = table.pack
								v8 = pack(pcall(fn14, v5, arg2, false, ...))
								fn16(v7)
								v9 = v8[1]

								if not v9 then
									v10 = error
									v11 = v8[2]
									v10(v11, 0)
								end

								unpack_ = table.unpack
								n5 = v8.n
								return unpack_(v8, 2, n5)
							end

							return
						end

						return
					end
				elseif Settings[arg] == true then
					v5 = fn13(v4)
					character = v5.Character

					if character then
						if arg3 then
							temporary = v5.Temporary
							temporary[arg] = true
						else
							enabled = v5.Enabled
							enabled[arg] = true
						end

						versions = v5.Versions
						revisions = tbl3.Revisions
						n4 = revisions[arg] or 0
						versions[arg] = n4
						v6, v7 = fn15(arg)

						if v6 then
							pack = table.pack
							v8 = pack(pcall(fn14, v5, arg2, false, ...))
							fn16(v7)
							v9 = v8[1]

							if not v9 then
								v10 = error
								v11 = v8[2]
								v10(v11, 0)
							end

							unpack_ = table.unpack
							n5 = v8.n
							return unpack_(v8, 2, n5)
						end

						return
					end

					return
				end
			else
				flag = notsave[arg]

				if flag then
					if flag == true then
						v5 = fn13(v4)
						character = v5.Character

						if character then
							if arg3 then
								temporary = v5.Temporary
								temporary[arg] = true
							else
								enabled = v5.Enabled
								enabled[arg] = true
							end

							versions = v5.Versions
							revisions = tbl3.Revisions
							n4 = revisions[arg] or 0
							versions[arg] = n4
							v6, v7 = fn15(arg)

							if v6 then
								pack = table.pack
								v8 = pack(pcall(fn14, v5, arg2, false, ...))
								fn16(v7)
								v9 = v8[1]

								if not v9 then
									v10 = error
									v11 = v8[2]
									v10(v11, 0)
								end

								unpack_ = table.unpack
								n5 = v8.n
								return unpack_(v8, 2, n5)
							end

							return
						end

						return
					end
				else
					flag = not arg3

					if flag == true then
						v5 = fn13(v4)
						character = v5.Character

						if character then
							if arg3 then
								temporary = v5.Temporary
								temporary[arg] = true
							else
								enabled = v5.Enabled
								enabled[arg] = true
							end

							versions = v5.Versions
							revisions = tbl3.Revisions
							n4 = revisions[arg] or 0
							versions[arg] = n4
							v6, v7 = fn15(arg)

							if v6 then
								pack = table.pack
								v8 = pack(pcall(fn14, v5, arg2, false, ...))
								fn16(v7)
								v9 = v8[1]

								if not v9 then
									v10 = error
									v11 = v8[2]
									v10(v11, 0)
								end

								unpack_ = table.unpack
								n5 = v8.n
								return unpack_(v8, 2, n5)
							end

							return
						end

						return
					end
				end
			end
		else
			flag = not arg3

			if arg3 then
				if flag == true then
					v5 = fn13(v4)

					if v5.Character then
						if arg3 then
							v5.Temporary[arg] = true
						else
							v5.Enabled[arg] = true
						end

						versions = v5.Versions
						versions[arg] = tbl3.Revisions[arg] or 0
						v6, v7 = fn15(arg)

						if v6 then
							v8 = table.pack(pcall(fn14, v5, arg2, false, ...))
							fn16(v7)

							if not v8[1] then
								error(v8[2], 0)
							end

							return table.unpack(v8, 2, v8.n)
						end

						return
					end

					return
				end
			elseif Settings[arg] == true then
				v5 = fn13(v4)

				if v5.Character then
					if arg3 then
						v5.Temporary[arg] = true
					else
						v5.Enabled[arg] = true
					end

					v5.Versions[arg] = tbl3.Revisions[arg] or 0
					v6, v7 = fn15(arg)

					if v6 then
						v8 = table.pack(pcall(fn14, v5, arg2, false, ...))
						fn16(v7)

						if not v8[1] then
							error(v8[2], 0)
						end

						return table.unpack(v8, 2, v8.n)
					end

					return
				end

				return
			end
		end

		return
	end
end

local tbl7 = {}
local tbl8 = {}

local function fn18(arg, arg2, arg3)
	if arg3 then
		for _, v4 in ipairs(arg2) do
			if type(v4) == "string" then
				local obj2 = arg[v4]

				if not obj2 then
					obj2 = setmetatable({}, { __mode = "k" })
					arg[v4] = obj2
				end

				obj2[arg3] = true
			end
		end

		return
	end
end

local function fn19(arg, arg2, arg3)
	if arg3 then
		for _, v4 in ipairs(arg2) do
			local v5 = arg[v4]

			if v5 then
				v5[arg3] = nil

				if not next(v5) then
					arg[v4] = nil
				end
			end
		end

		return
	end
end

local function fn20(arg, arg2)
	local v4 = arg[arg2]

	if v4 then
		arg[arg2] = nil
		local v5 = coroutine.running()

		for k in pairs(v4) do
			if k ~= v5 then
				pcall(task.cancel, k)
			end
		end

		return
	end
end

local function fn21(arg)
	local v4 = fn11()

	if v4 then
		if type(arg) == "function" then
			local tbl9 = {}

			for k in pairs(v4.Enabled or {}) do
				table.insert(tbl9, k)
			end

			for k in pairs(v4.Temporary or {}) do
				table.insert(tbl9, k)
			end

			return function(...)
				local v5 = coroutine.running()
				fn18(tbl7, tbl9, v5)
				local v6 = table.pack(pcall(fn14, v4, arg, true, ...))
				fn19(tbl7, tbl9, v5)

				if not v6[1] then
					error(v6[2], 0)
				end

				return table.unpack(v6, 2, v6.n)
			end
		end
	end

	return arg
end

local function fn22()
	local v4 = fn11()

	if v4 then
		local v5 = fn13(v4)
		v5.Settings = Settings
		v5.Scoped = true
		v5.OwnerCharacter = v5.Character
		return v5
	end

	local tbl9 = { Settings = Settings, Enabled = {}, Temporary = {}, Versions = {} }

	for k in pairs(tbl4) do
		if Settings[k] == true then
			tbl9.Enabled[k] = true
			tbl9.Versions[k] = tbl3.Revisions[k] or 0
		end
	end

	for k in pairs(tbl5) do
		if type(notsave) == "table" then
			if notsave[k] == true then
				tbl9.Temporary[k] = true
				tbl9.Versions[k] = tbl3.Revisions[k] or 0
			end
		end
	end

	return tbl9
end

local function fn23(arg)
	local v4

	if arg.Scoped then
		if tbl2.dojoAllowsMovement(arg) then
			local enabled = arg.Enabled

			if enabled["Start Farm"] then
				if tbl2.questOwnsFarm then
					if tbl2.questOwnsFarm() then
						return false
					end
				end
			end

			local v5, versions, revisions, ownerCharacter, v6, ownerCharacter2, stopped, v7, enabled2, v8, v9, temporary, v10

			if enabled["Auto Quest Dragon Hunter"] then
				if tbl2.prehistoricBusy then
					if tbl2.prehistoricBusy() then
						return false
					end
					v5 = pairs
					versions = arg.Versions or {}

					for k, version in v5(versions) do
						revisions = tbl3.Revisions
						v4 = revisions[k]

						if v4 then
							if v4 ~= version then
								return false
							end
							continue
						end

						if 0 ~= version then
							return false
						end
					end

					ownerCharacter = arg.OwnerCharacter

					if ownerCharacter then
						v6 = fn5()
						ownerCharacter2 = arg.OwnerCharacter
						if v6 ~= ownerCharacter2 then
							return false
						end
					end

					stopped = tbl3.Stopped
					if stopped then
						return false
					end
					v7 = pairs
					enabled2 = arg.Enabled

					for k in v7(enabled2) do
						v8 = Settings[k]
						if v8 ~= true then
							return false
						end
					end

					v9 = pairs
					temporary = arg.Temporary

					for k in v9(temporary) do
						if type(notsave) ~= "table" then
							return false
						end
						v10 = notsave[k]
						if v10 ~= true then
							return false
						end
					end

					return true
				end

				v5 = pairs
				versions = arg.Versions or {}

				for k, version in v5(versions) do
					revisions = tbl3.Revisions
					v4 = revisions[k]

					if v4 then
						if v4 ~= version then
							return false
						end
						continue
					end

					if 0 ~= version then
						return false
					end
				end

				ownerCharacter = arg.OwnerCharacter

				if ownerCharacter then
					v6 = fn5()
					ownerCharacter2 = arg.OwnerCharacter
					if v6 ~= ownerCharacter2 then
						return false
					end
				end

				stopped = tbl3.Stopped
				if stopped then
					return false
				end
				v7 = pairs
				enabled2 = arg.Enabled

				for k in v7(enabled2) do
					v8 = Settings[k]
					if v8 ~= true then
						return false
					end
				end

				v9 = pairs
				temporary = arg.Temporary

				for k in v9(temporary) do
					if type(notsave) ~= "table" then
						return false
					end
					v10 = notsave[k]
					if v10 ~= true then
						return false
					end
				end

				return true
			end

			if enabled["Auto Crafting Volcanic Magnet"] then
				if tbl2.prehistoricBusy then
					if tbl2.prehistoricBusy() then
						return false
					end
					v5 = pairs
					versions = arg.Versions or {}

					for k, version in v5(versions) do
						revisions = tbl3.Revisions
						v4 = revisions[k]

						if v4 then
							if v4 ~= version then
								return false
							end
							continue
						end

						if 0 ~= version then
							return false
						end
					end

					ownerCharacter = arg.OwnerCharacter

					if ownerCharacter then
						v6 = fn5()
						ownerCharacter2 = arg.OwnerCharacter
						if v6 ~= ownerCharacter2 then
							return false
						end
					end

					stopped = tbl3.Stopped
					if stopped then
						return false
					end
					v7 = pairs
					enabled2 = arg.Enabled

					for k in v7(enabled2) do
						v8 = Settings[k]
						if v8 ~= true then
							return false
						end
					end

					v9 = pairs
					temporary = arg.Temporary

					for k in v9(temporary) do
						if type(notsave) ~= "table" then
							return false
						end
						v10 = notsave[k]
						if v10 ~= true then
							return false
						end
					end

					return true
				end

				v5 = pairs
				versions = arg.Versions or {}

				for k, version in v5(versions) do
					revisions = tbl3.Revisions
					v4 = revisions[k]

					if v4 then
						if v4 ~= version then
							return false
						end
						continue
					end

					if 0 ~= version then
						return false
					end
				end

				ownerCharacter = arg.OwnerCharacter

				if ownerCharacter then
					v6 = fn5()
					ownerCharacter2 = arg.OwnerCharacter
					if v6 ~= ownerCharacter2 then
						return false
					end
				end

				stopped = tbl3.Stopped
				if stopped then
					return false
				end
				v7 = pairs
				enabled2 = arg.Enabled

				for k in v7(enabled2) do
					v8 = Settings[k]
					if v8 ~= true then
						return false
					end
				end

				v9 = pairs
				temporary = arg.Temporary

				for k in v9(temporary) do
					if type(notsave) ~= "table" then
						return false
					end
					v10 = notsave[k]
					if v10 ~= true then
						return false
					end
				end

				return true
			end

			v5 = pairs
			versions = arg.Versions or {}

			for k, version in v5(versions) do
				v4 = tbl3.Revisions[k]

				if v4 then
					if v4 ~= version then
						return false
					end
					continue
				end

				if 0 ~= version then
					return false
				end
			end

			if arg.OwnerCharacter then
				v6 = fn5()
				if v6 ~= arg.OwnerCharacter then
					return false
				end
			end

			if tbl3.Stopped then
				return false
			end
			v7 = pairs
			enabled2 = arg.Enabled

			for k in v7(enabled2) do
				if Settings[k] ~= true then
					return false
				end
			end

			v9 = pairs
			temporary = arg.Temporary

			for k in v9(temporary) do
				if type(notsave) ~= "table" then
					return false
				end

				if notsave[k] ~= true then
					return false
				end
			end

			return true
		end

		return false
	end

	for k, v5 in pairs(arg.Versions or {}) do
		v4 = tbl3.Revisions[k]

		if v4 then
			if v4 ~= v5 then
				return false
			end
			continue
		end

		if 0 ~= v5 then
			return false
		end
	end

	if arg.OwnerCharacter then
		if fn5() ~= arg.OwnerCharacter then
			return false
		end
	end

	if tbl3.Stopped then
		return false
	end

	for k in pairs(arg.Enabled) do
		if Settings[k] ~= true then
			return false
		end
	end

	for k in pairs(arg.Temporary) do
		if type(notsave) ~= "table" then
			return false
		end

		if notsave[k] ~= true then
			return false
		end
	end

	return true
end

local function fn24(arg, arg2, arg3)
	local v4 = fn11()
	local v5 = fn12(v4)
	local flag, v6

	if fn12 then
		if not v5 then
			return function()
			end
		end
		local versions, revisions, n4

		if arg3 then
			local temporary

			if type(notsave) ~= "table" then
				flag = not arg3

				if arg3 then
					if flag == true then
						v6 = fn13(v4)

						if not v4 then
							v6.Character = nil
						end

						temporary = v6.Temporary
						temporary[arg] = true
						versions = v6.Versions
						revisions = tbl3.Revisions
						n4 = revisions[arg] or 0
						versions[arg] = n4

						return function(...)
							local v7 = coroutine.running()
							fn20(tbl8, arg)
							fn18(tbl8, { arg }, v7)
							local v8 = table.pack(pcall(fn14, v6, arg2, false, ...))
							fn19(tbl8, { arg }, v7)

							if not v8[1] then
								error(v8[2], 0)
							end

							return table.unpack(v8, 2, v8.n)
						end
					end
				else
					local v7 = Settings[arg]

					if v7 == true then
						v6 = fn13(v4)

						if not v4 then
							v6.Character = nil
						end

						local enabled = v6.Enabled
						enabled[arg] = true
						versions = v6.Versions
						revisions = tbl3.Revisions
						n4 = revisions[arg] or 0
						versions[arg] = n4

						return function(...)
							local v8 = coroutine.running()
							fn20(tbl8, arg)
							fn18(tbl8, { arg }, v8)
							local v9 = table.pack(pcall(fn14, v6, arg2, false, ...))
							fn19(tbl8, { arg }, v8)

							if not v9[1] then
								error(v9[2], 0)
							end

							return table.unpack(v9, 2, v9.n)
						end
					end
				end
			else
				flag = notsave[arg]

				if flag then
					if flag == true then
						v6 = fn13(v4)

						if not v4 then
							v6.Character = nil
						end

						temporary = v6.Temporary
						temporary[arg] = true
						versions = v6.Versions
						revisions = tbl3.Revisions
						n4 = revisions[arg] or 0
						versions[arg] = n4

						return function(...)
							local v7 = coroutine.running()
							fn20(tbl8, arg)
							fn18(tbl8, { arg }, v7)
							local v8 = table.pack(pcall(fn14, v6, arg2, false, ...))
							fn19(tbl8, { arg }, v7)

							if not v8[1] then
								error(v8[2], 0)
							end

							return table.unpack(v8, 2, v8.n)
						end
					end
				else
					flag = not arg3

					if flag == true then
						v6 = fn13(v4)

						if not v4 then
							v6.Character = nil
						end

						temporary = v6.Temporary
						temporary[arg] = true
						versions = v6.Versions
						revisions = tbl3.Revisions
						n4 = revisions[arg] or 0
						versions[arg] = n4

						return function(...)
							local v7 = coroutine.running()
							fn20(tbl8, arg)
							fn18(tbl8, { arg }, v7)
							local v8 = table.pack(pcall(fn14, v6, arg2, false, ...))
							fn19(tbl8, { arg }, v7)

							if not v8[1] then
								error(v8[2], 0)
							end

							return table.unpack(v8, 2, v8.n)
						end
					end
				end
			end
		else
			flag = not arg3

			if arg3 then
				if flag == true then
					v6 = fn13(v4)

					if not v4 then
						v6.Character = nil
					end

					v6.Temporary[arg] = true
					versions = v6.Versions
					revisions = tbl3.Revisions
					n4 = revisions[arg] or 0
					versions[arg] = n4

					return function(...)
						local v7 = coroutine.running()
						fn20(tbl8, arg)
						fn18(tbl8, { arg }, v7)
						local v8 = table.pack(pcall(fn14, v6, arg2, false, ...))
						fn19(tbl8, { arg }, v7)

						if not v8[1] then
							error(v8[2], 0)
						end

						return table.unpack(v8, 2, v8.n)
					end
				end
			elseif Settings[arg] == true then
				v6 = fn13(v4)

				if not v4 then
					v6.Character = nil
				end

				v6.Enabled[arg] = true
				versions = v6.Versions
				revisions = tbl3.Revisions
				n4 = revisions[arg] or 0
				versions[arg] = n4

				return function(...)
					local v7 = coroutine.running()
					fn20(tbl8, arg)
					fn18(tbl8, { arg }, v7)
					local v8 = table.pack(pcall(fn14, v6, arg2, false, ...))
					fn19(tbl8, { arg }, v7)

					if not v8[1] then
						error(v8[2], 0)
					end

					return table.unpack(v8, 2, v8.n)
				end
			end
		end
	else
		flag = not arg3

		if arg3 then
			if flag == true then
				v6 = fn13(v4)

				if not v4 then
					v6.Character = nil
				end

				v6.Temporary[arg] = true
				v6.Versions[arg] = tbl3.Revisions[arg] or 0

				return function(...)
					local v7 = coroutine.running()
					fn20(tbl8, arg)
					fn18(tbl8, { arg }, v7)
					local v8 = table.pack(pcall(fn14, v6, arg2, false, ...))
					fn19(tbl8, { arg }, v7)

					if not v8[1] then
						error(v8[2], 0)
					end

					return table.unpack(v8, 2, v8.n)
				end
			end
		elseif Settings[arg] == true then
			v6 = fn13(v4)

			if not v4 then
				v6.Character = nil
			end

			v6.Enabled[arg] = true
			v6.Versions[arg] = tbl3.Revisions[arg] or 0

			return function(...)
				local v7 = coroutine.running()
				fn20(tbl8, arg)
				fn18(tbl8, { arg }, v7)
				local v8 = table.pack(pcall(fn14, v6, arg2, false, ...))
				fn19(tbl8, { arg }, v7)

				if not v8[1] then
					error(v8[2], 0)
				end

				return table.unpack(v8, 2, v8.n)
			end
		end
	end

	return function()
	end
end

_ = function(arg, arg2)
	if arg then
		if arg2 then
			if fn23(arg) then
				if fn23(arg2) then
					if arg.Settings ~= arg2.Settings then
						return false
					end

					if arg.OwnerCharacter ~= arg2.OwnerCharacter then
						return false
					end

					for _, v4 in ipairs({ "Enabled", "Temporary", "Versions" }) do
						for k, v5 in pairs(arg[v4] or {}) do
							if (arg2[v4] or {})[k] ~= v5 then
								return false
							end
						end

						for k, v5 in pairs(arg2[v4] or {}) do
							if (arg[v4] or {})[k] ~= v5 then
								return false
							end
						end
					end

					return true
				end

				return false
			end

			return false
		end

		return false
	end

	return false
end

local function fn25(arg, arg2)
	if arg2 then
		pcall(function()
			local v4 = arg2
			local v5 = arg2.FindFirstChild(v4, "FloatForce")
			if v5 then
				v5:Destroy()
				return
			end
		end)

		if arg then
			pcall(function()
				local v4 = arg
				local v5 = arg.FindFirstChildOfClass(v4, "Humanoid")
				if v5 then
					v5.PlatformStand = false
					return
				end
			end)

			if BFCollisionLease then
				pcall(function()
					BFCollisionLease:SetCharacter(false, "movement-character", arg)
				end)
			end
		end
	elseif arg then
		pcall(function()
			local v4 = arg
			local v5 = arg.FindFirstChildOfClass(v4, "Humanoid")
			if v5 then
				v5.PlatformStand = false
				return
			end
		end)

		if BFCollisionLease then
			pcall(function()
				BFCollisionLease:SetCharacter(false, "movement-character", arg)
			end)
		end
	end

	if not Settings.Noclip then
		local activeBoatTweens = tbl2.activeBoatTweens
		if not activeBoatTweens then
			getgenv().noclip = false
			return
		end

		if activeBoatTweens == 0 then
			getgenv().noclip = false
			return
		end
	end
end

_ = function(arg)
	local tbl9 = {}

	for k in pairs(arg) do
		table.insert(tbl9, k)
	end

	for _, v4 in ipairs(tbl9) do
		fn10(v4)
	end
end

local function fn26(arg, arg2)
	local flag = arg == "Select Method Farm"
	local v4, tbl9, characterControllers, v5, boatControllers, tbl10, enabled, v6, insert, temporary, v7, insert2, v8, v9, v10, characterControllers2, refreshWorkerLifecycle, refreshWorkerLifecycle2

	if flag then
		arg = "Start Farm"
		arg2 = false
		fn20(tbl8, arg)
		fn20(tbl7, arg)

		if not tbl4[arg] then
			if not tbl5[arg] then
				return
			end
		end

		tbl3.Revisions[arg] = (tbl3.Revisions[arg] or 0) + 1

		if flag then
			if type(FarmRuntime) ~= "table" then
				v4 = ipairs
				tbl9 = {}
				characterControllers = tbl3.CharacterControllers
				v5 = tbl3
				boatControllers = v5.BoatControllers
				tbl9[1] = characterControllers
				tbl9[2] = boatControllers

				for _, v11 in v4(tbl9) do
					tbl10 = {}

					for k, v12 in pairs(v11) do
						enabled = v12.Enabled
						v6 = enabled[arg]

						if v6 then
							insert = table.insert
							insert(tbl10, k)
						else
							temporary = v12.Temporary
							v7 = temporary[arg]

							if v7 then
								insert2 = table.insert
								insert2(tbl10, k)
							end
						end
					end

					for _, v12 in ipairs(tbl10) do
						fn10(v12)
					end
				end

				v8, _, v9 = fn5()
				v10 = next
				characterControllers2 = tbl3.CharacterControllers

				if not v10(characterControllers2) then
					fn25(v8, v9)
				end

				refreshWorkerLifecycle = tbl2.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
					return
				end

				return
			end

			if type(FarmRuntime.FrozenMobs) ~= "table" then
				v4 = ipairs
				tbl9 = {}
				characterControllers = tbl3.CharacterControllers
				v5 = tbl3
				boatControllers = v5.BoatControllers
				tbl9[1] = characterControllers
				tbl9[2] = boatControllers

				for _, v11 in v4(tbl9) do
					tbl10 = {}

					for k, v12 in pairs(v11) do
						enabled = v12.Enabled
						v6 = enabled[arg]

						if v6 then
							insert = table.insert
							insert(tbl10, k)
						else
							temporary = v12.Temporary
							v7 = temporary[arg]

							if v7 then
								insert2 = table.insert
								insert2(tbl10, k)
							end
						end
					end

					for _, v12 in ipairs(tbl10) do
						fn10(v12)
					end
				end

				v8, _, v9 = fn5()
				v10 = next
				characterControllers2 = tbl3.CharacterControllers

				if not v10(characterControllers2) then
					fn25(v8, v9)
				end

				refreshWorkerLifecycle = tbl2.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
					return
				end

				return
			end

			local v11 = pairs
			local frozenMobs = FarmRuntime.FrozenMobs

			for k in v11(frozenMobs) do
				FarmRuntime.ReleaseFrozenMob(k)
			end

			tbl2.activeFarmMob = nil
			v4 = ipairs
			tbl9 = {}
			characterControllers = tbl3.CharacterControllers
			v5 = tbl3
			boatControllers = v5.BoatControllers
			tbl9[1] = characterControllers
			tbl9[2] = boatControllers

			for _, v12 in v4(tbl9) do
				tbl10 = {}

				for k, v13 in pairs(v12) do
					enabled = v13.Enabled
					v6 = enabled[arg]

					if v6 then
						insert = table.insert
						insert(tbl10, k)
					else
						temporary = v13.Temporary
						v7 = temporary[arg]

						if v7 then
							insert2 = table.insert
							insert2(tbl10, k)
						end
					end
				end

				for _, v13 in ipairs(tbl10) do
					fn10(v13)
				end
			end

			v8, _, v9 = fn5()
			v10 = next
			characterControllers2 = tbl3.CharacterControllers

			if not v10(characterControllers2) then
				fn25(v8, v9)
			end

			refreshWorkerLifecycle = tbl2.refreshWorkerLifecycle

			if refreshWorkerLifecycle then
				refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
				refreshWorkerLifecycle2(arg, arg2)
				return
			end

			return
		end

		v4 = ipairs
		tbl9 = {}
		characterControllers = tbl3.CharacterControllers
		v5 = tbl3
		boatControllers = v5.BoatControllers
		tbl9[1] = characterControllers
		tbl9[2] = boatControllers

		for _, v11 in v4(tbl9) do
			tbl10 = {}

			for k, v12 in pairs(v11) do
				enabled = v12.Enabled
				v6 = enabled[arg]

				if v6 then
					insert = table.insert
					insert(tbl10, k)
				else
					temporary = v12.Temporary
					v7 = temporary[arg]

					if v7 then
						insert2 = table.insert
						insert2(tbl10, k)
					end
				end
			end

			for _, v12 in ipairs(tbl10) do
				fn10(v12)
			end
		end

		v8, _, v9 = fn5()
		v10 = next
		characterControllers2 = tbl3.CharacterControllers

		if not v10(characterControllers2) then
			fn25(v8, v9)
		end

		refreshWorkerLifecycle = tbl2.refreshWorkerLifecycle

		if refreshWorkerLifecycle then
			refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
			refreshWorkerLifecycle2(arg, arg2)
			return
		end

		return
	else
		if arg2 ~= false then
			if not tbl4[arg] then
				if not tbl5[arg] then
					return
				end
			end

			tbl3.Revisions[arg] = (tbl3.Revisions[arg] or 0) + 1

			if arg2 ~= true then
				if arg2 ~= false then
					refreshWorkerLifecycle = tbl2.refreshWorkerLifecycle

					if refreshWorkerLifecycle then
						refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
						refreshWorkerLifecycle2(arg, arg2)
						return
					end

					return
				end

				v4 = ipairs
				tbl9 = {}
				characterControllers = tbl3.CharacterControllers
				v5 = tbl3
				boatControllers = v5.BoatControllers
				tbl9[1] = characterControllers
				tbl9[2] = boatControllers

				for _, v11 in v4(tbl9) do
					tbl10 = {}

					for k, v12 in pairs(v11) do
						enabled = v12.Enabled
						v6 = enabled[arg]

						if v6 then
							insert = table.insert
							insert(tbl10, k)
						else
							temporary = v12.Temporary
							v7 = temporary[arg]

							if v7 then
								insert2 = table.insert
								insert2(tbl10, k)
							end
						end
					end

					for _, v12 in ipairs(tbl10) do
						fn10(v12)
					end
				end

				v8, _, v9 = fn5()
				v10 = next
				characterControllers2 = tbl3.CharacterControllers

				if not v10(characterControllers2) then
					fn25(v8, v9)
				end

				refreshWorkerLifecycle = tbl2.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
					return
				end

				return
			end

			tbl3.Stopped = false
			refreshWorkerLifecycle = tbl2.refreshWorkerLifecycle

			if refreshWorkerLifecycle then
				refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
				refreshWorkerLifecycle2(arg, arg2)
				return
			end

			return
		end

		fn20(tbl8, arg)
		fn20(tbl7, arg)

		if not tbl4[arg] then
			if not tbl5[arg] then
				return
			end
		end

		tbl3.Revisions[arg] = (tbl3.Revisions[arg] or 0) + 1

		if flag then
			if type(FarmRuntime) ~= "table" then
				v4 = ipairs
				tbl9 = {}
				characterControllers = tbl3.CharacterControllers
				v5 = tbl3
				boatControllers = v5.BoatControllers
				tbl9[1] = characterControllers
				tbl9[2] = boatControllers

				for _, v11 in v4(tbl9) do
					tbl10 = {}

					for k, v12 in pairs(v11) do
						enabled = v12.Enabled
						v6 = enabled[arg]

						if v6 then
							insert = table.insert
							insert(tbl10, k)
						else
							temporary = v12.Temporary
							v7 = temporary[arg]

							if v7 then
								insert2 = table.insert
								insert2(tbl10, k)
							end
						end
					end

					for _, v12 in ipairs(tbl10) do
						fn10(v12)
					end
				end

				v8, _, v9 = fn5()
				v10 = next
				characterControllers2 = tbl3.CharacterControllers

				if not v10(characterControllers2) then
					fn25(v8, v9)
				end

				refreshWorkerLifecycle = tbl2.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
					return
				end

				return
			end

			if type(FarmRuntime.FrozenMobs) ~= "table" then
				v4 = ipairs
				tbl9 = {}
				characterControllers = tbl3.CharacterControllers
				v5 = tbl3
				boatControllers = v5.BoatControllers
				tbl9[1] = characterControllers
				tbl9[2] = boatControllers

				for _, v11 in v4(tbl9) do
					tbl10 = {}

					for k, v12 in pairs(v11) do
						enabled = v12.Enabled
						v6 = enabled[arg]

						if v6 then
							insert = table.insert
							insert(tbl10, k)
						else
							temporary = v12.Temporary
							v7 = temporary[arg]

							if v7 then
								insert2 = table.insert
								insert2(tbl10, k)
							end
						end
					end

					for _, v12 in ipairs(tbl10) do
						fn10(v12)
					end
				end

				v8, _, v9 = fn5()
				v10 = next
				characterControllers2 = tbl3.CharacterControllers

				if not v10(characterControllers2) then
					fn25(v8, v9)
				end

				refreshWorkerLifecycle = tbl2.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
					return
				end

				return
			end

			for k in pairs(FarmRuntime.FrozenMobs) do
				FarmRuntime.ReleaseFrozenMob(k)
			end

			tbl2.activeFarmMob = nil
			v4 = ipairs
			tbl9 = {}
			characterControllers = tbl3.CharacterControllers
			boatControllers = tbl3.BoatControllers
			tbl9[1] = characterControllers
			tbl9[2] = boatControllers

			for _, v11 in v4(tbl9) do
				tbl10 = {}

				for k, v12 in pairs(v11) do
					enabled = v12.Enabled
					v6 = enabled[arg]

					if v6 then
						insert = table.insert
						insert(tbl10, k)
					else
						temporary = v12.Temporary
						v7 = temporary[arg]

						if v7 then
							insert2 = table.insert
							insert2(tbl10, k)
						end
					end
				end

				for _, v12 in ipairs(tbl10) do
					fn10(v12)
				end
			end

			v8, _, v9 = fn5()

			if not next(tbl3.CharacterControllers) then
				fn25(v8, v9)
			end

			if tbl2.refreshWorkerLifecycle then
				tbl2.refreshWorkerLifecycle(arg, arg2)
				return
			end
			return
		end

		v4 = ipairs
		tbl9 = {}
		characterControllers = tbl3.CharacterControllers
		boatControllers = tbl3.BoatControllers
		tbl9[1] = characterControllers
		tbl9[2] = boatControllers

		for _, v11 in v4(tbl9) do
			tbl10 = {}

			for k, v12 in pairs(v11) do
				enabled = v12.Enabled
				v6 = enabled[arg]

				if v6 then
					insert = table.insert
					insert(tbl10, k)
				else
					temporary = v12.Temporary
					v7 = temporary[arg]

					if v7 then
						insert2 = table.insert
						insert2(tbl10, k)
					end
				end
			end

			for _, v12 in ipairs(tbl10) do
				fn10(v12)
			end
		end

		v8, _, v9 = fn5()

		if not next(tbl3.CharacterControllers) then
			fn25(v8, v9)
		end

		if tbl2.refreshWorkerLifecycle then
			tbl2.refreshWorkerLifecycle(arg, arg2)
			return
		end
		return
	end
end

local n4 = 2677579617 + n3 + 4284051160
local n5 = n4 % 4294967296 - n4 % 4294967296 % 1
local obj2 = setmetatable({}, { __mode = "k" })

tbl2.getDescendantsCached = function(arg, arg2, arg3)
	if arg then
		if type(arg.GetDescendants) ~= "function" then
			return {}
		end
		arg2 = arg2 or "default"
		local n6 = tonumber(arg3) or 0.25
		local now = tick()
		local tbl9 = obj2[arg]

		if not tbl9 then
			tbl9 = {}
			obj2[arg] = tbl9
		end

		local v4 = tbl9[arg2]

		if v4 then
			if now - v4.At < n6 then
				return v4.Items
			end
		end

		local ok, result = pcall(arg.GetDescendants, arg)

		if ok then
			if type(result) ~= "table" then
				if v4 then
					local items = v4.Items
					if items then
						return items
					end
				end

				return {}
			end

			local tbl10 = {}

			for i, v5 in ipairs(result) do
				tbl10[i] = v5
			end

			tbl9[arg2] = { At = now, Items = tbl10 }
			return tbl10
		end

		if v4 then
			local items = v4.Items
			if items then
				return items
			end
		end

		return {}
	end

	return {}
end

_ = function(arg, ...)
	local v4 = table.pack(...)

	for i = 1, select("#", ...) do
		local value = select(i, table.unpack(v4, 1, v4.n))

		if arg then
			if type(value) ~= "string" then
				return nil
			end
			arg = arg:FindFirstChild(value)
			continue
		end

		return nil
	end

	return arg
end

tbl2.questNPCFrame = function(arg)
	local ok, result = pcall(DetectNpc, arg)

	if ok then
		if typeof(result) == "Instance" then
			if result:IsDescendantOf(workspace) then
				local humanoidRootPart = result:FindFirstChild("HumanoidRootPart")

				if humanoidRootPart then
					if humanoidRootPart:IsA("BasePart") then
						if fn9(humanoidRootPart.CFrame) then
							return humanoidRootPart.CFrame
						end
					end
				end
			end
		end
	end

	if type(NPCManager) ~= "table" then
		return nil
	end

	if type(NPCManager.getNPCsByName) ~= "function" then
		return nil
	end
	local ok2, result2 = pcall(NPCManager.getNPCsByName, arg)

	if ok2 then
		if type(result2) ~= "table" then
			return nil
		end

		for _, v4 in pairs(result2) do
			local modelState = type(v4) == "table" and v4._modelState
			if type(modelState) ~= "table" then
				continue
			end

			if fn9(modelState._targetLocation) then
				return modelState._targetLocation
			end
		end

		return
	end

	return nil
end

local function fn27(arg)
	if arg then
		for _, v4 in ipairs({ "Deandre", "Urban", "Diablo" }) do
			if arg.Name ~= v4 then
				if arg.Name:sub(1, #v4 + 2) ~= v4 .. " [" then
					continue
				end
				return v4
			end

			return v4
		end

		return
	end

	return nil
end

local n6 = 0
local v4 = nil
local v5 = nil
tbl2.eliteStep = { Stage = "Waiting for Elite" }

local function fn28()
	if v5 then
		if v5.Health <= 0 then
			v4 = nil
			v5 = nil
			local eliteStep = tbl2.eliteStep
			local eliteStep2 = tbl2.eliteStep
			eliteStep.Target = nil
			eliteStep2.Goal = nil
			return
		end
	end

	if v4 then
		if not v4.Parent then
			v4 = nil
			v5 = nil
			return
		end
	end
end

_ = function()
	if Settings["Auto Elite Hunter"] ~= true then
		return false
	end

	if fn12() then
		if Settings["Auto Quest Dojo Trainer"] then
			if tbl2.dojoBusy then
				return false
			end
		end

		local v6 = fn5
		local v7 = fn5()
		if not v7 then
			return false
		end
		local n7 = 215890638

		local function fn29()
			local flag = Settings["Auto Elite Hunter"] == true
			local dojoBusy

			if n7 + 345165955 ~= 69469001 then
				if flag then
					flag = fn12()

					if flag then
						if Settings["Auto Quest Dojo Trainer"] then
							dojoBusy = tbl2.dojoBusy
							flag = not dojoBusy
							if dojoBusy then
								return flag
							end
						end

						return fn5() == v7
					end
				end
			else
				n7 = bit32.bxor(n7, 1415663391)

				if flag then
					flag = fn12()

					if flag then
						if Settings["Auto Quest Dojo Trainer"] then
							dojoBusy = tbl2.dojoBusy
							flag = not dojoBusy
							if dojoBusy then
								return flag
							end
						end

						return fn5() == v7
					end
				end
			end

			return flag
		end

		local eliteStep = tbl2.eliteStep
		local v8 = fn28
		fn28()
		local flag = type(GetCurrentQuestData) == "function"
		local elite

		if flag then
			flag = GetCurrentQuestData()
			elite = flag and flag.Info and flag.Info.Elite
		else
			elite = flag
		end

		n7 = bit32.bxor(n7, 88565032)
		local target, v9, _zv_vm_snapshot1, cFrame, v10, v11, v12, v13, cFrame2, cframe, enemies, v14, v15, fn30

		if elite ~= "Urban" then
			local hopServerEliteHunter

			if elite ~= "Diablo" then
				local v16, name, changeSharedQuest, v17, getService, remotes, commF, changeSharedQuest2, v18, getService2, remotes2, commF2, v19, name2, v20, name3, selectWeapon, cframe2, cframe3, yPosFruit, name4, v21, cFrame3, v22, findFirstChild, isDescendantOf, name5, name6, goal, v23, goal2, cframe4

				if elite ~= "Deandre" then
					elite = nil
					target = DetectEliteHunter(elite)

					if target then
						if fn29() then
							v9 = fn6(target)

							if v9 then
								_zv_vm_snapshot1 = 0
								cFrame = v9.CFrame
								v10 = fn27(target)
								eliteStep.Target = target
								eliteStep.Goal = cFrame
								eliteStep.Name = v10
								StackFarm = false
								StackFarmOther = false
								v16 = CurrentQuestMatches
								name = eliteStep.Name
								v11 = v16(name)

								if not v11 then
									if n6 <= tick() then
										n6 = tick() + 2
										eliteStep.Stage = "Accepting Elite quest"

										if flag then
											changeSharedQuest = tbl2.changeSharedQuest
											v17 = game
											getService = v17.GetService
											remotes = getService(v17, "ReplicatedStorage").Remotes
											commF = remotes.CommF_
											changeSharedQuest(commF, "AbandonQuest")
											if not fn29() then
												return false
											end
										end

										changeSharedQuest2 = tbl2.changeSharedQuest
										v18 = game
										getService2 = v18.GetService
										remotes2 = getService2(v18, "ReplicatedStorage").Remotes
										commF2 = remotes2.CommF_
										changeSharedQuest2(commF2, "EliteHunter")
										if not fn29() then
											return false
										end
										v19 = CurrentQuestMatches
										name2 = eliteStep.Name
										v11 = v19(name2)
									end
								end

								v20 = DetectEliteHunter
								name3 = eliteStep.Name
								v12 = v20(name3) or target
								v13 = fn6(v12)

								if fn29() then
									if v13 then
										cFrame2 = v13.CFrame
										eliteStep.Target = v12
										eliteStep.Goal = cFrame2
										selectWeapon = Settings["Select Weapon"]

										if selectWeapon ~= "Blox Fruit" then
											cframe2 = CFrame.new
											cframe = cframe2(7, 20, 0)
										else
											cframe3 = CFrame.new
											yPosFruit = getgenv().YPosFruit
											cframe = cframe3(-7, fn8(yPosFruit, 20), 0)
										end

										name4 = eliteStep.Name
										eliteStep.Stage = "Traveling to " .. name4
										v21 = toTarget
										cFrame3 = v13.CFrame
										v21(cFrame3 * cframe)

										if fn29() then
											v22 = workspace
											findFirstChild = v22.FindFirstChild
											enemies = findFirstChild(v22, "Enemies")

											if v11 then
												if enemies then
													isDescendantOf = v12.IsDescendantOf

													if isDescendantOf(v12, enemies) then
														if fn6(v12) then
															name5 = eliteStep.Name
															eliteStep.Stage = "Defeating " .. name5
															v4 = v12
															_, v14 = fn6(v12)
															v5 = v14
															UsedualFlock()

															if fn29() then
																if fn6(v12) then
																	sizepart(v12)
																	ClickM1(v12)
																	fn28()
																	return true
																end

																return false
															end

															return false
														end
													end
												end
											end

											return true
										end

										return false
									end

									return true
								end

								return true
							end

							if elite then
								name6 = eliteStep.Name

								if name6 ~= elite then
									eliteStep.Target = nil
									eliteStep.Goal = nil
									eliteStep.Stage = "Waiting for Elite"
									hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

									if hopServerEliteHunter == true then
										if not elite then
											fn30 = function()
												local v24 = DetectItemPlr

												if not v24("God's Chalice") then
													if not DetectEliteHunter() then
														if fn29() then
															return HopServer(nil, function()
																local v25 = fn29()
																if v25 then
																	return not DetectEliteHunter()
																end
																return v25
															end)
														end
													end
												end
											end

											return fn17("Hop Server Elite Hunter", fn30, false)
										end
									end

									return false
								end

								goal = eliteStep.Goal

								if goal then
									eliteStep.Stage = "Traveling to Elite spawn"
									StackFarm = false
									StackFarmOther = false
									v23 = toTarget
									goal2 = eliteStep.Goal
									cframe4 = CFrame.new
									v23(goal2 * cframe4(7, 20, 0))
									return true
								end

								eliteStep.Target = nil
								eliteStep.Goal = nil
								eliteStep.Stage = "Waiting for Elite"
								hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

								if hopServerEliteHunter == true then
									if not elite then
										fn30 = function()
											local v24 = DetectItemPlr

											if not v24("God's Chalice") then
												if not DetectEliteHunter() then
													if fn29() then
														return HopServer(nil, function()
															local v25 = fn29()
															if v25 then
																return not DetectEliteHunter()
															end
															return v25
														end)
													end
												end
											end
										end

										return fn17("Hop Server Elite Hunter", fn30, false)
									end
								end

								return false
							end

							eliteStep.Target = nil
							eliteStep.Goal = nil
							eliteStep.Stage = "Waiting for Elite"
							hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

							if hopServerEliteHunter == true then
								if not elite then
									fn30 = function()
										local v24 = DetectItemPlr

										if not v24("God's Chalice") then
											if not DetectEliteHunter() then
												if fn29() then
													return HopServer(nil, function()
														local v25 = fn29()
														if v25 then
															return not DetectEliteHunter()
														end
														return v25
													end)
												end
											end
										end
									end

									return fn17("Hop Server Elite Hunter", fn30, false)
								end
							end

							return false
						end
					else
						target = not elite

						if elite then
							if fn29() then
								v9 = fn6(target)

								if v9 then
									_zv_vm_snapshot1 = 0
									cFrame = v9.CFrame
									v10 = fn27(target)
									eliteStep.Target = target
									eliteStep.Goal = cFrame
									eliteStep.Name = v10
									StackFarm = false
									StackFarmOther = false
									v16 = CurrentQuestMatches
									name = eliteStep.Name
									v11 = v16(name)

									if not v11 then
										if n6 <= tick() then
											n6 = tick() + 2
											eliteStep.Stage = "Accepting Elite quest"

											if flag then
												changeSharedQuest = tbl2.changeSharedQuest
												v17 = game
												getService = v17.GetService
												remotes = getService(v17, "ReplicatedStorage").Remotes
												commF = remotes.CommF_
												changeSharedQuest(commF, "AbandonQuest")
												if not fn29() then
													return false
												end
											end

											changeSharedQuest2 = tbl2.changeSharedQuest
											v18 = game
											getService2 = v18.GetService
											remotes2 = getService2(v18, "ReplicatedStorage").Remotes
											commF2 = remotes2.CommF_
											changeSharedQuest2(commF2, "EliteHunter")
											if not fn29() then
												return false
											end
											v19 = CurrentQuestMatches
											name2 = eliteStep.Name
											v11 = v19(name2)
										end
									end

									v20 = DetectEliteHunter
									name3 = eliteStep.Name
									v12 = v20(name3) or target
									v13 = fn6(v12)

									if fn29() then
										if v13 then
											cFrame2 = v13.CFrame
											eliteStep.Target = v12
											eliteStep.Goal = cFrame2
											selectWeapon = Settings["Select Weapon"]

											if selectWeapon ~= "Blox Fruit" then
												cframe2 = CFrame.new
												cframe = cframe2(7, 20, 0)
											else
												cframe3 = CFrame.new
												yPosFruit = getgenv().YPosFruit
												cframe = cframe3(-7, fn8(yPosFruit, 20), 0)
											end

											name4 = eliteStep.Name
											eliteStep.Stage = "Traveling to " .. name4
											v21 = toTarget
											cFrame3 = v13.CFrame
											v21(cFrame3 * cframe)

											if fn29() then
												v22 = workspace
												findFirstChild = v22.FindFirstChild
												enemies = findFirstChild(v22, "Enemies")

												if v11 then
													if enemies then
														isDescendantOf = v12.IsDescendantOf

														if isDescendantOf(v12, enemies) then
															if fn6(v12) then
																name5 = eliteStep.Name
																eliteStep.Stage = "Defeating " .. name5
																v4 = v12
																_, v14 = fn6(v12)
																v5 = v14
																UsedualFlock()

																if fn29() then
																	if fn6(v12) then
																		sizepart(v12)
																		ClickM1(v12)
																		fn28()
																		return true
																	end

																	return false
																end

																return false
															end
														end
													end
												end

												return true
											end

											return false
										end

										return true
									end

									return true
								end

								if elite then
									name6 = eliteStep.Name

									if name6 ~= elite then
										eliteStep.Target = nil
										eliteStep.Goal = nil
										eliteStep.Stage = "Waiting for Elite"
										hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

										if hopServerEliteHunter == true then
											if not elite then
												fn30 = function()
													local v24 = DetectItemPlr

													if not v24("God's Chalice") then
														if not DetectEliteHunter() then
															if fn29() then
																return HopServer(nil, function()
																	local v25 = fn29()
																	if v25 then
																		return not DetectEliteHunter()
																	end
																	return v25
																end)
															end
														end
													end
												end

												return fn17("Hop Server Elite Hunter", fn30, false)
											end
										end

										return false
									end

									goal = eliteStep.Goal

									if goal then
										eliteStep.Stage = "Traveling to Elite spawn"
										StackFarm = false
										StackFarmOther = false
										v23 = toTarget
										goal2 = eliteStep.Goal
										cframe4 = CFrame.new
										v23(goal2 * cframe4(7, 20, 0))
										return true
									end

									eliteStep.Target = nil
									eliteStep.Goal = nil
									eliteStep.Stage = "Waiting for Elite"
									hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

									if hopServerEliteHunter == true then
										if not elite then
											fn30 = function()
												local v24 = DetectItemPlr

												if not v24("God's Chalice") then
													if not DetectEliteHunter() then
														if fn29() then
															return HopServer(nil, function()
																local v25 = fn29()
																if v25 then
																	return not DetectEliteHunter()
																end
																return v25
															end)
														end
													end
												end
											end

											return fn17("Hop Server Elite Hunter", fn30, false)
										end
									end

									return false
								end

								eliteStep.Target = nil
								eliteStep.Goal = nil
								eliteStep.Stage = "Waiting for Elite"
								hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

								if hopServerEliteHunter == true then
									if not elite then
										fn30 = function()
											local v24 = DetectItemPlr

											if not v24("God's Chalice") then
												if not DetectEliteHunter() then
													if fn29() then
														return HopServer(nil, function()
															local v25 = fn29()
															if v25 then
																return not DetectEliteHunter()
															end
															return v25
														end)
													end
												end
											end
										end

										return fn17("Hop Server Elite Hunter", fn30, false)
									end
								end

								return false
							end
						else
							target = DetectEliteHunter()

							if fn29() then
								v9 = fn6(target)

								if v9 then
									_zv_vm_snapshot1 = 0
									cFrame = v9.CFrame
									v10 = fn27(target)
									eliteStep.Target = target
									eliteStep.Goal = cFrame
									eliteStep.Name = v10
									StackFarm = false
									StackFarmOther = false
									v16 = CurrentQuestMatches
									name = eliteStep.Name
									v11 = v16(name)

									if not v11 then
										if n6 <= tick() then
											n6 = tick() + 2
											eliteStep.Stage = "Accepting Elite quest"

											if flag then
												changeSharedQuest = tbl2.changeSharedQuest
												v17 = game
												getService = v17.GetService
												remotes = getService(v17, "ReplicatedStorage").Remotes
												commF = remotes.CommF_
												changeSharedQuest(commF, "AbandonQuest")
												if not fn29() then
													return false
												end
											end

											changeSharedQuest2 = tbl2.changeSharedQuest
											v18 = game
											getService2 = v18.GetService
											remotes2 = getService2(v18, "ReplicatedStorage").Remotes
											commF2 = remotes2.CommF_
											changeSharedQuest2(commF2, "EliteHunter")
											if not fn29() then
												return false
											end
											v19 = CurrentQuestMatches
											name2 = eliteStep.Name
											v11 = v19(name2)
										end
									end

									v20 = DetectEliteHunter
									name3 = eliteStep.Name
									v12 = v20(name3) or target
									v13 = fn6(v12)

									if fn29() then
										if v13 then
											cFrame2 = v13.CFrame
											eliteStep.Target = v12
											eliteStep.Goal = cFrame2
											selectWeapon = Settings["Select Weapon"]

											if selectWeapon ~= "Blox Fruit" then
												cframe2 = CFrame.new
												cframe = cframe2(7, 20, 0)
											else
												cframe3 = CFrame.new
												yPosFruit = getgenv().YPosFruit
												cframe = cframe3(-7, fn8(yPosFruit, 20), 0)
											end

											name4 = eliteStep.Name
											eliteStep.Stage = "Traveling to " .. name4
											v21 = toTarget
											cFrame3 = v13.CFrame
											v21(cFrame3 * cframe)

											if fn29() then
												v22 = workspace
												findFirstChild = v22.FindFirstChild
												enemies = findFirstChild(v22, "Enemies")

												if v11 then
													if enemies then
														isDescendantOf = v12.IsDescendantOf

														if isDescendantOf(v12, enemies) then
															if fn6(v12) then
																name5 = eliteStep.Name
																eliteStep.Stage = "Defeating " .. name5
																v4 = v12
																_, v14 = fn6(v12)
																v5 = v14
																UsedualFlock()

																if fn29() then
																	if fn6(v12) then
																		sizepart(v12)
																		ClickM1(v12)
																		fn28()
																		return true
																	end

																	return false
																end

																return false
															end
														end
													end
												end

												return true
											end

											return false
										end

										return true
									end

									return true
								end

								eliteStep.Target = nil
								eliteStep.Goal = nil
								eliteStep.Stage = "Waiting for Elite"
								hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

								if hopServerEliteHunter == true then
									if not elite then
										fn30 = function()
											local v24 = DetectItemPlr

											if not v24("God's Chalice") then
												if not DetectEliteHunter() then
													if fn29() then
														return HopServer(nil, function()
															local v25 = fn29()
															if v25 then
																return not DetectEliteHunter()
															end
															return v25
														end)
													end
												end
											end
										end

										return fn17("Hop Server Elite Hunter", fn30, false)
									end
								end

								return false
							end
						end
					end
				else
					target = DetectEliteHunter(elite) or not elite

					if fn29() then
						v9 = fn6(target)

						if v9 then
							_zv_vm_snapshot1 = 0
							cFrame = v9.CFrame
							v10 = fn27(target)
							eliteStep.Target = target
							eliteStep.Goal = cFrame
							eliteStep.Name = v10
							StackFarm = false
							StackFarmOther = false
							v16 = CurrentQuestMatches
							name = eliteStep.Name
							v11 = v16(name)

							if not v11 then
								if n6 <= tick() then
									n6 = tick() + 2
									eliteStep.Stage = "Accepting Elite quest"

									if flag then
										changeSharedQuest = tbl2.changeSharedQuest
										v17 = game
										getService = v17.GetService
										remotes = getService(v17, "ReplicatedStorage").Remotes
										commF = remotes.CommF_
										changeSharedQuest(commF, "AbandonQuest")
										if not fn29() then
											return false
										end
									end

									changeSharedQuest2 = tbl2.changeSharedQuest
									v18 = game
									getService2 = v18.GetService
									remotes2 = getService2(v18, "ReplicatedStorage").Remotes
									commF2 = remotes2.CommF_
									changeSharedQuest2(commF2, "EliteHunter")
									if not fn29() then
										return false
									end
									v19 = CurrentQuestMatches
									name2 = eliteStep.Name
									v11 = v19(name2)
								end
							end

							v20 = DetectEliteHunter
							name3 = eliteStep.Name
							v12 = v20(name3) or target
							v13 = fn6(v12)

							if fn29() then
								if v13 then
									cFrame2 = v13.CFrame
									eliteStep.Target = v12
									eliteStep.Goal = cFrame2
									selectWeapon = Settings["Select Weapon"]

									if selectWeapon ~= "Blox Fruit" then
										cframe2 = CFrame.new
										cframe = cframe2(7, 20, 0)
									else
										cframe3 = CFrame.new
										yPosFruit = getgenv().YPosFruit
										cframe = cframe3(-7, fn8(yPosFruit, 20), 0)
									end

									name4 = eliteStep.Name
									eliteStep.Stage = "Traveling to " .. name4
									v21 = toTarget
									cFrame3 = v13.CFrame
									v21(cFrame3 * cframe)

									if fn29() then
										v22 = workspace
										findFirstChild = v22.FindFirstChild
										enemies = findFirstChild(v22, "Enemies")

										if v11 then
											if enemies then
												isDescendantOf = v12.IsDescendantOf

												if isDescendantOf(v12, enemies) then
													if fn6(v12) then
														name5 = eliteStep.Name
														eliteStep.Stage = "Defeating " .. name5
														v4 = v12
														_, v14 = fn6(v12)
														v5 = v14
														UsedualFlock()

														if fn29() then
															if fn6(v12) then
																sizepart(v12)
																ClickM1(v12)
																fn28()
																return true
															end

															return false
														end

														return false
													end
												end
											end
										end

										return true
									end

									return false
								end

								return true
							end

							return true
						end

						name6 = eliteStep.Name

						if name6 ~= elite then
							eliteStep.Target = nil
							eliteStep.Goal = nil
							eliteStep.Stage = "Waiting for Elite"
							hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

							if hopServerEliteHunter == true then
								if not elite then
									fn30 = function()
										local v24 = DetectItemPlr

										if not v24("God's Chalice") then
											if not DetectEliteHunter() then
												if fn29() then
													return HopServer(nil, function()
														local v25 = fn29()
														if v25 then
															return not DetectEliteHunter()
														end
														return v25
													end)
												end
											end
										end
									end

									return fn17("Hop Server Elite Hunter", fn30, false)
								end
							end

							return false
						end

						goal = eliteStep.Goal

						if goal then
							eliteStep.Stage = "Traveling to Elite spawn"
							StackFarm = false
							StackFarmOther = false
							v23 = toTarget
							goal2 = eliteStep.Goal
							cframe4 = CFrame.new
							v23(goal2 * cframe4(7, 20, 0))
							return true
						end

						eliteStep.Target = nil
						eliteStep.Goal = nil
						eliteStep.Stage = "Waiting for Elite"
						hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

						if hopServerEliteHunter == true then
							if not elite then
								fn30 = function()
									local v24 = DetectItemPlr

									if not v24("God's Chalice") then
										if not DetectEliteHunter() then
											if fn29() then
												return HopServer(nil, function()
													local v25 = fn29()
													if v25 then
														return not DetectEliteHunter()
													end
													return v25
												end)
											end
										end
									end
								end

								return fn17("Hop Server Elite Hunter", fn30, false)
							end
						end

						return false
					end
				end
			else
				target = DetectEliteHunter(elite) or not elite

				if fn29() then
					v9 = fn6(target)

					if v9 then
						_zv_vm_snapshot1 = 0
						cFrame = v9.CFrame
						v10 = fn27(target)
						eliteStep.Target = target
						eliteStep.Goal = cFrame
						eliteStep.Name = v10
						StackFarm = false
						StackFarmOther = false
						v11 = CurrentQuestMatches(eliteStep.Name)

						if not v11 then
							if n6 <= tick() then
								n6 = tick() + 2
								eliteStep.Stage = "Accepting Elite quest"

								if flag then
									tbl2.changeSharedQuest(game:GetService("ReplicatedStorage").Remotes.CommF_, "AbandonQuest")
									if not fn29() then
										return false
									end
								end

								tbl2.changeSharedQuest(game:GetService("ReplicatedStorage").Remotes.CommF_, "EliteHunter")
								if not fn29() then
									return false
								end
								v11 = CurrentQuestMatches(eliteStep.Name)
							end
						end

						v12 = DetectEliteHunter(eliteStep.Name) or target
						v13 = fn6(v12)

						if fn29() then
							if v13 then
								cFrame2 = v13.CFrame
								eliteStep.Target = v12
								eliteStep.Goal = cFrame2

								if Settings["Select Weapon"] ~= "Blox Fruit" then
									cframe = CFrame.new(7, 20, 0)
								else
									cframe = CFrame.new(-7, fn8(getgenv().YPosFruit, 20), 0)
								end

								eliteStep.Stage = "Traveling to " .. eliteStep.Name
								toTarget(v13.CFrame * cframe)

								if fn29() then
									enemies = workspace:FindFirstChild("Enemies")

									if v11 then
										if enemies then
											if v12:IsDescendantOf(enemies) then
												if fn6(v12) then
													eliteStep.Stage = "Defeating " .. eliteStep.Name
													v4 = v12
													_, v14 = fn6(v12)
													v5 = v14
													UsedualFlock()

													if fn29() then
														if fn6(v12) then
															sizepart(v12)
															ClickM1(v12)
															fn28()
															return true
														end

														return false
													end

													return false
												end
											end
										end
									end

									return true
								end

								return false
							end

							return true
						end

						return true
					end

					if eliteStep.Name ~= elite then
						eliteStep.Target = nil
						eliteStep.Goal = nil
						eliteStep.Stage = "Waiting for Elite"
						hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

						if hopServerEliteHunter == true then
							if not elite then
								fn30 = function()
									local v16 = DetectItemPlr

									if not v16("God's Chalice") then
										if not DetectEliteHunter() then
											if fn29() then
												return HopServer(nil, function()
													local v17 = fn29()
													if v17 then
														return not DetectEliteHunter()
													end
													return v17
												end)
											end
										end
									end
								end

								return fn17("Hop Server Elite Hunter", fn30, false)
							end
						end

						return false
					end

					if eliteStep.Goal then
						eliteStep.Stage = "Traveling to Elite spawn"
						StackFarm = false
						StackFarmOther = false
						toTarget(eliteStep.Goal * CFrame.new(7, 20, 0))
						return true
					end

					eliteStep.Target = nil
					eliteStep.Goal = nil
					eliteStep.Stage = "Waiting for Elite"
					hopServerEliteHunter = Settings["Hop Server Elite Hunter"]

					if hopServerEliteHunter == true then
						if not elite then
							fn30 = function()
								local v16 = DetectItemPlr

								if not v16("God's Chalice") then
									if not DetectEliteHunter() then
										if fn29() then
											return HopServer(nil, function()
												local v17 = fn29()
												if v17 then
													return not DetectEliteHunter()
												end
												return v17
											end)
										end
									end
								end
							end

							return fn17("Hop Server Elite Hunter", fn30, false)
						end
					end

					return false
				end
			end
		else
			target = DetectEliteHunter(elite) or not elite

			if fn29() then
				v9 = fn6(target)

				if v9 then
					_zv_vm_snapshot1 = 0
					cFrame = v9.CFrame
					v10 = fn27(target)
					eliteStep.Target = target
					eliteStep.Goal = cFrame
					eliteStep.Name = v10
					StackFarm = false
					StackFarmOther = false
					v11 = CurrentQuestMatches(eliteStep.Name)

					if not v11 then
						if n6 <= tick() then
							n6 = tick() + 2
							eliteStep.Stage = "Accepting Elite quest"

							if flag then
								tbl2.changeSharedQuest(game:GetService("ReplicatedStorage").Remotes.CommF_, "AbandonQuest")
								if not fn29() then
									return false
								end
							end

							tbl2.changeSharedQuest(game:GetService("ReplicatedStorage").Remotes.CommF_, "EliteHunter")
							if not fn29() then
								return false
							end
							v11 = CurrentQuestMatches(eliteStep.Name)
						end
					end

					v12 = DetectEliteHunter(eliteStep.Name) or target
					v13 = fn6(v12)

					if fn29() then
						if v13 then
							cFrame2 = v13.CFrame
							eliteStep.Target = v12
							eliteStep.Goal = cFrame2

							if Settings["Select Weapon"] ~= "Blox Fruit" then
								cframe = CFrame.new(7, 20, 0)
							else
								cframe = CFrame.new(-7, fn8(getgenv().YPosFruit, 20), 0)
							end

							eliteStep.Stage = "Traveling to " .. eliteStep.Name
							toTarget(v13.CFrame * cframe)

							if fn29() then
								enemies = workspace:FindFirstChild("Enemies")

								if v11 then
									if enemies then
										if v12:IsDescendantOf(enemies) then
											if fn6(v12) then
												eliteStep.Stage = "Defeating " .. eliteStep.Name
												v4 = v12
												_, v14 = fn6(v12)
												v5 = v14
												UsedualFlock()

												if fn29() then
													if fn6(v12) then
														sizepart(v12)
														ClickM1(v12)
														fn28()
														return true
													end

													return false
												end

												return false
											end
										end
									end
								end

								return true
							end

							return false
						end

						return true
					end

					return true
				end

				if eliteStep.Name ~= elite then
					eliteStep.Target = nil
					eliteStep.Goal = nil
					eliteStep.Stage = "Waiting for Elite"

					if Settings["Hop Server Elite Hunter"] == true then
						if not elite then
							fn30 = function()
								local v16 = DetectItemPlr

								if not v16("God's Chalice") then
									if not DetectEliteHunter() then
										if fn29() then
											return HopServer(nil, function()
												local v17 = fn29()
												if v17 then
													return not DetectEliteHunter()
												end
												return v17
											end)
										end
									end
								end
							end

							return fn17("Hop Server Elite Hunter", fn30, false)
						end
					end

					return false
				end

				if eliteStep.Goal then
					eliteStep.Stage = "Traveling to Elite spawn"
					StackFarm = false
					StackFarmOther = false
					toTarget(eliteStep.Goal * CFrame.new(7, 20, 0))
					return true
				end

				eliteStep.Target = nil
				eliteStep.Goal = nil
				eliteStep.Stage = "Waiting for Elite"

				if Settings["Hop Server Elite Hunter"] == true then
					if not elite then
						fn30 = function()
							local v16 = DetectItemPlr

							if not v16("God's Chalice") then
								if not DetectEliteHunter() then
									if fn29() then
										return HopServer(nil, function()
											local v17 = fn29()
											if v17 then
												return not DetectEliteHunter()
											end
											return v17
										end)
									end
								end
							end
						end

						return fn17("Hop Server Elite Hunter", fn30, false)
					end
				end

				return false
			end
		end

		return false
	end

	return false
end

print("[Teddy Hub] Loading 00_bootstrap.lua (6%)")
Settings = {}
local HttpService = game:GetService("HttpService")
FolderName = "Teddy Hub"
SaveFileNameGame = "-BloxFruitBNNC.json"
SaveFileName = game.Players.LocalPlayer.Name .. SaveFileNameGame
tbl2.aimLeases = {}
local _zv_vm_snapshot1_2 = _zv_vm_snapshot1_1 - n5

tbl2.automatedAimOwners = {
	["Auto Sea Event"] = true,
	["Auto Destroy IDK"] = true,
	["Auto Attack Leviathan"] = true,
	["Multi Find Leviathan"] = true,
	["Auto Quest Dojo Trainer"] = true,
	["Auto Quest Dragon Hunter"] = true,
	["Auto Crafting Volcanic Magnet"] = true,
	["Auto Find Prehistoric Island"] = true,
	["Auto Event Prehistoric Island"] = true,
	["Fully Event Prehistoric Island"] = true,
	["Auto Trial Draco"] = true,
	["Fully Trial Draco"] = true,
	["Auto Finish Train Draco Quest"] = true,
	["Farm Mastery"] = true,
	["Start Farm"] = true,
	["Auto Upgrade Race V2-V3"] = true,
	["Auto Upgrade Race V2-V3 Draco"] = true,
	["Auto Trial"] = true,
	["Kill players When complete Trial"] = true,
}

local _zv_vm_snapshot2_1 = 1002311646

tbl2.aimOwnerEnabled = function(arg)
	if tbl2.automatedAimOwners[arg] then
		return Settings[arg] == true
	end
	return Settings["Auto Aimbot"] == true
end

tbl2.aimContextAllows = function(arg, arg2)
	if arg ~= "Auto Aimbot" then
		if arg2 then
			local enabled = arg2.Enabled

			if enabled then
				local flag = enabled[arg] == true

				if not flag then
					if arg == "Farm Mastery" then
						flag = enabled["Start Farm"]

						if not flag then
							flag = enabled["Auto Crafting Volcanic Magnet"]

							if not flag then
								flag = enabled["Farm Material"]
								if not flag then
									return false
								end
							end
						end

						return flag
					end

					return false
				end

				return flag
			end
		end

		return false
	end

	return true
end

tbl2.finiteAimPoint = function(arg)
	local flag = typeof(arg) == "Vector3"

	if flag then
		flag = arg.X == arg.X

		if flag then
			flag = arg.Y == arg.Y

			if flag then
				flag = arg.Z == arg.Z

				if flag then
					flag = math.abs(arg.X) < math.huge

					if flag then
						flag = math.abs(arg.Y) < math.huge
						if flag then
							return math.abs(arg.Z) < math.huge
						end
					end
				end
			end
		end
	end

	return flag
end

tbl2.skillAimFrame = function(arg)
	if typeof(arg) ~= "CFrame" then
		return nil
	end

	if tbl2.finiteAimPoint(arg.Position) then
		local v6
		_, _, v6 = fn5()

		if v6 then
			if tbl2.finiteAimPoint(v6.Position) then
				local n7 = arg.Position - v6.Position

				if not (n7.Magnitude < 0.001) then
					local v7 = math.atan2(-n7.X, -n7.Z)
					local v8 = math.atan2(n7.Y, math.sqrt(n7.X * n7.X + n7.Z * n7.Z))
					return CFrame.new(arg.Position) * CFrame.Angles(0, v7, 0) * CFrame.Angles(v8, 0, 0)
				end

				return CFrame.new(arg.Position)
			end
		end

		return CFrame.new(arg.Position)
	end

	return nil
end

tbl2.seaBeastAimFrame = function(arg)
	local v6 = fn7(arg)

	if v6 then
		local v7 = fn5
		local v8
		_, _, v8 = fn5()
		local size = v6.Size

		if v8 then
			if tbl2.finiteAimPoint(v8.Position) then
				if tbl2.finiteAimPoint(size) then
					if not (size.Y <= 0) then
						local v9 = v6.CFrame:PointToObjectSpace(v8.Position)
						local n7 = size.Y * 0.5
						local n8 = math.min(1, n7 * 0.05)
						local n9 = math.clamp(v9.Y, -n7 + n8, n7 - n8)
						return CFrame.new(v6.CFrame:PointToWorldSpace(Vector3.new(0, n9, 0)))
					end

					return v6.CFrame
				end

				return v6.CFrame
			end

			return v6.CFrame
		end

		return v6.CFrame
	end

	return nil
end

tbl2.skillTargetFrame = function(arg, arg2, arg3, arg4)
	if tbl2.aimTargetAlive(arg) then
		if type(arg4) ~= "function" then
			if typeof(arg4) ~= "Instance" then
				if arg2 ~= "Auto Attack Leviathan" then
					if arg2 ~= "Multi Find Leviathan" then
						if arg.Name == "SeaBeast1" then
							return tbl2.seaBeastAimFrame(arg)
						end

						if arg:IsA("BasePart") then
							return arg.CFrame
						end
						local v6 = fn7(arg)

						if not v6 then
							v6 = fn6(arg)

							if not v6 then
								if arg:IsA("Model") then
									return arg:GetPivot()
								end
								return arg3
							end
						end

						return v6.CFrame
					end
				end

				local leviathanCombat = tbl2.leviathanCombat

				if leviathanCombat then
					if leviathanCombat.Target == arg then
						local v6 = tbl2.leviathanHitbox(arg, leviathanCombat.Hitbox)

						if v6 then
							local cFrame = v6.CFrame
							if cFrame then
								return cFrame
							end
						end
					end
				end

				return nil
			end

			if arg4:IsA("BasePart") then
				if arg4.Parent then
					if arg4 == arg then
						return arg4.CFrame
					end

					if arg4:IsDescendantOf(arg) then
						return arg4.CFrame
					end
				end

				return nil
			end

			return nil
		end

		return arg4()
	end

	return nil
end

tbl2.skillCastCurrent = function(arg)
	local flag = arg ~= nil

	if flag then
		flag = tbl2.activeSkillCast == arg

		if flag then
			flag = fn5() == arg.Character

			if flag then
				flag = arg.Tool.Parent == arg.Character

				if flag then
					flag = tbl2.aimOwnerEnabled(arg.Owner)

					if flag then
						flag = fn23(arg.Switches)

						if flag then
							local stopped = tbl3.Stopped
							flag = not stopped

							if not stopped then
								flag = tbl2.aimTargetAlive(arg.Target)

								if flag then
									local ready

									if arg.Owner ~= "Auto Aimbot" then
										ready = arg.Ready
										flag = not ready
										if ready then
											return (arg.Ready())
										end
									else
										flag = tbl2.playerAimTarget

										if flag then
											flag = tbl2.playerAimTarget(1000) == arg.Target

											if flag then
												ready = arg.Ready
												flag = not ready
												if ready then
													return (arg.Ready())
												end
											end
										end
									end
								end
							end
						end
					end
				end
			end
		end
	end

	return flag
end

tbl2.updateSkillAim = function(arg)
	local v6 = tbl2.skillTargetFrame(arg.Target, arg.Owner, arg.Value, arg.Source)

	if v6 then
		local v7 = tbl2.skillAimFrame(v6)

		if v7 then
			arg.Value = v7
			getgenv().AimPos = v7
			return v7
		end
	end

	return nil
end

local tbl9 = {
	["Auto Sea Event"] = true,
	["Auto Destroy IDK"] = true,
	["Auto Attack Leviathan"] = true,
	["Multi Find Leviathan"] = true,
}

tbl2.seaCastFacing = function(arg, arg2)
	if arg then
		if tbl9[arg.Owner] then
			if arg2 then
				if typeof(arg2.CFrame) ~= "CFrame" then
					return nil
				end

				if arg2.Anchored then
					return nil
				end

				if tbl2.skillCastCurrent(arg) then
					local skill = tbl2.aimLeases.Skill

					if skill then
						if skill.CastToken ~= arg then
							return nil
						end
						local v6 = tbl2.skillTargetFrame(skill.Target, skill.Owner, skill.Value, skill.Source)

						if v6 then
							if tbl2.finiteAimPoint(v6.Position) then
								local n7 = v6.Position - arg2.Position
								if not (n7.X * n7.X + n7.Z * n7.Z < 0.0001) then
									return CFrame.Angles(0, math.atan2(-n7.X, -n7.Z), 0)
								end
								return nil
							end

							return nil
						end

						return nil
					end

					return nil
				end

				return nil
			end

			return nil
		end

		return nil
	end

	return nil
end

tbl2.rebindSkillAim = function(arg)
	if arg then
		if arg.PlayerAim then
			return false
		end

		if fn5() ~= arg.Character then
			return false
		end

		if fn23(arg.Switches) then
			if tbl2.aimOwnerEnabled(arg.Owner) then
				if tbl2.aimContextAllows(arg.Owner, fn11()) then
					local now = os.clock()

					if arg.Expires < now then
						if not tbl2.skillCastCurrent(arg.CastToken) then
							return false
						end
					end

					local v6 = tbl2.skillTargetFrame(arg.Target, arg.Owner, arg.Value, arg.Source)
					local flag = v6 ~= nil
					if flag then
						return (tbl2.setAimLease("Skill", v6, arg.Target, arg.Owner, arg.Source))
					end
					return flag
				end

				return false
			end

			return false
		end

		return false
	end

	return false
end

local function aimTargetAlive(arg)
	if typeof(arg) ~= "Instance" then
		return false
	end

	if arg.Parent then
		if arg:IsDescendantOf(workspace) then
			if not arg:IsA("Model") then
				arg = arg:FindFirstAncestorOfClass("Model")
				if not arg then
					return false
				end
			end

			if arg:GetAttribute("AlreadyDestroyedClient") then
				return false
			end

			if arg:GetAttribute("Armored") then
				return false
			end
			local humanoid = arg:FindFirstChildOfClass("Humanoid")
			if humanoid then
				return humanoid.Health > 0
			end

			if arg:GetAttribute("HealthEnabled") ~= false then
				if fn7(arg) then
					return true
				end
				local health = arg:FindFirstChild("Health")

				if health then
					if health:IsA("ValueBase") then
						local num = tonumber(health.Value)
						local flag = num ~= nil

						if flag then
							flag = num == num

							if flag then
								flag = num > 0
								if flag then
									return num < math.huge
								end
							end
						end

						return flag
					end
				end

				local flag = arg:GetAttribute("AlreadyDestroyedClient") == false

				if not flag then
					flag = arg.Name:lower():find("tree", 1, true) ~= nil

					if not flag then
						_ = arg.Name:lower().find
						error("devirt: the rest of this function is encrypted with a key worked out at run time (at 145:158)")
					end
				end

				return flag
			end

			return false
		end

		return false
	end

	return false
end

tbl2.aimTargetAlive = aimTargetAlive

tbl2.clearAimLease = function(arg)
	local v6 = tbl2.aimLeases[arg]
	tbl2.aimLeases[arg] = nil
	local genv2 = getgenv()

	if arg ~= "Skill" then
		if v6 then
			if genv2.M1Position == v6.Value then
				genv2.M1Position = nil
			end
		else
			genv2.M1Position = nil
		end
	else
		genv2.AimPos = nil

		if v6 then
			if v6.PlayerAim then
				local skillAimIntent = tbl2.skillAimIntent

				if skillAimIntent then
					if skillAimIntent.PlayerAim then
						tbl2.skillAimIntent = nil
					end
				end

				local activeSkillCast = tbl2.activeSkillCast

				if activeSkillCast then
					if activeSkillCast.Owner == "Auto Aimbot" then
						tbl2.activeSkillCast = nil
					end
				end
			end
		end
	end

	if tbl2.syncAimInterception then
		tbl2.syncAimInterception("Auto Aimbot")
		return
	end
end

tbl2.validAimLease = function(arg)
	local state = 1
	local v6, v7, v8, flag, flag2, v9, flag3, v10, v11

	while true do
		if state == 1 then
			v6 = arg
			v7 = tbl2.aimLeases[v6]
			v8 = fn5()

			if v7 then
				state = 3
			else
				state = 2
			end
		elseif state == 2 then
			state = 64
		elseif state == 3 then
			if v8 == v7.Character then
				state = 4
			else
				state = 64
			end
		elseif state == 4 then
			if v7.CastToken then
				state = 5
			else
				state = 6
			end
		elseif state == 5 then
			if tbl2.skillCastCurrent(v7.CastToken) then
				state = 28
			else
				state = 6
			end
		elseif state == 6 then
			local castToken = v7.CastToken
			flag = not castToken

			if castToken then
				state = 8
			else
				state = 7
			end
		elseif state == 7 then
			flag = os.clock() <= v7.Expires
			state = 8
		elseif state == 8 then
			if flag then
				state = 9
			else
				state = 64
			end
		elseif state == 9 then
			if tbl2.aimContextAllows(v7.Owner, v7.Switches) then
				state = 10
			else
				state = 64
			end
		elseif state == 10 then
			if fn23(v7.Switches) then
				state = 11
			else
				state = 64
			end
		elseif state == 11 then
			if tbl2.aimTargetAlive(v7.Target) then
				state = 12
			else
				state = 64
			end
		elseif state == 12 then
			if v7.Owner then
				state = 13
			else
				state = 14
			end
		elseif state == 13 then
			if Settings[v7.Owner] == true then
				state = 14
			else
				state = 64
			end
		elseif state == 14 then
			flag2 = tbl2.aimOwnerEnabled(v7.Owner)

			if flag2 then
				state = 15
			else
				state = 16
			end
		elseif state == 15 then
			if v7.Tool then
				state = 17
			else
				state = 16
			end
		elseif state == 16 then
			if flag2 then
				state = 18
			else
				state = 20
			end
		elseif state == 17 then
			flag2 = v7.Tool.Parent == v8

			if flag2 then
				state = 18
			else
				state = 20
			end
		elseif state == 18 then
			if v6 ~= "M1" then
				state = 20
			else
				state = 19
			end
		elseif state == 19 then
			flag2 = v7.Tool ~= nil

			if flag2 then
				state = 21
			else
				state = 27
			end
		elseif state == 20 then
			if flag2 then
				state = 21
			else
				state = 27
			end
		elseif state == 21 then
			if v7.Owner ~= "Auto Sea Event" then
				state = 22
			else
				state = 23
			end
		elseif state == 22 then
			if v7.Owner ~= "Auto Destroy IDK" then
				state = 27
			else
				state = 23
			end
		elseif state == 23 then
			if v7.Owner ~= "Auto Sea Event" then
				state = 26
			else
				state = 24
			end
		elseif state == 24 then
			if tbl2.seaSkillTarget == v7.Target then
				state = 25
			else
				state = 64
			end
		elseif state == 25 then
			v9 = tbl2
			state = 45
		elseif state == 26 then
			flag2 = tbl2.destroyIDKTarget == v7.Target

			if flag2 then
				state = 46
			else
				state = 64
			end
		elseif state == 27 then
			if flag2 then
				state = 46
			else
				state = 64
			end
		elseif state == 28 then
			if tbl2.aimContextAllows(v7.Owner, v7.Switches) then
				state = 29
			else
				state = 64
			end
		elseif state == 29 then
			if fn23(v7.Switches) then
				state = 30
			else
				state = 64
			end
		elseif state == 30 then
			if tbl2.aimTargetAlive(v7.Target) then
				state = 31
			else
				state = 64
			end
		elseif state == 31 then
			if v7.Owner then
				state = 32
			else
				state = 33
			end
		elseif state == 32 then
			if Settings[v7.Owner] == true then
				state = 33
			else
				state = 64
			end
		elseif state == 33 then
			flag2 = tbl2.aimOwnerEnabled(v7.Owner)

			if flag2 then
				state = 34
			else
				state = 35
			end
		elseif state == 34 then
			if v7.Tool then
				state = 36
			else
				state = 35
			end
		elseif state == 35 then
			if flag2 then
				state = 37
			else
				state = 39
			end
		elseif state == 36 then
			flag2 = v7.Tool.Parent == v8

			if flag2 then
				state = 37
			else
				state = 39
			end
		elseif state == 37 then
			if v6 ~= "M1" then
				state = 39
			else
				state = 38
			end
		elseif state == 38 then
			flag2 = v7.Tool ~= nil

			if flag2 then
				state = 40
			else
				state = 49
			end
		elseif state == 39 then
			if flag2 then
				state = 40
			else
				state = 49
			end
		elseif state == 40 then
			if v7.Owner ~= "Auto Sea Event" then
				state = 41
			else
				state = 42
			end
		elseif state == 41 then
			if v7.Owner ~= "Auto Destroy IDK" then
				state = 49
			else
				state = 42
			end
		elseif state == 42 then
			if v7.Owner ~= "Auto Sea Event" then
				state = 48
			else
				state = 43
			end
		elseif state == 43 then
			if tbl2.seaSkillTarget == v7.Target then
				state = 44
			else
				state = 64
			end
		elseif state == 44 then
			v9 = tbl2
			state = 45
		elseif state == 45 then
			flag2 = v9.seaSkillSession == v7.SeaSession

			if flag2 then
				state = 46
			else
				state = 64
			end
		elseif state == 46 then
			if v7.Owner ~= "Auto Attack Leviathan" then
				state = 47
			else
				state = 51
			end
		elseif state == 47 then
			flag3 = v7.Owner == "Multi Find Leviathan"
			state = 53
		elseif state == 48 then
			flag2 = tbl2.destroyIDKTarget == v7.Target

			if flag2 then
				state = 50
			else
				state = 64
			end
		elseif state == 49 then
			if flag2 then
				state = 50
			else
				state = 64
			end
		elseif state == 50 then
			if v7.Owner ~= "Auto Attack Leviathan" then
				state = 52
			else
				state = 51
			end
		elseif state == 51 then
			if tbl2.leviathanCombat then
				state = 56
			else
				state = 64
			end
		elseif state == 52 then
			flag3 = v7.Owner == "Multi Find Leviathan"
			state = 53
		elseif state == 53 then
			if flag3 then
				state = 54
			else
				state = 55
			end
		elseif state == 54 then
			flag2 = tbl2.leviathanCombat

			if flag2 then
				state = 56
			else
				state = 55
			end
		elseif state == 55 then
			if flag2 then
				state = 57
			else
				state = 64
			end
		elseif state == 56 then
			if tbl2.leviathanCombat.Target == v7.Target then
				state = 57
			else
				state = 64
			end
		elseif state == 57 then
			if v7.PlayerAim then
				state = 58
			else
				state = 63
			end
		elseif state == 58 then
			v10 = fn6(v7.Target)
			_, _, v11 = fn5()

			if v10 ~= nil then
				state = 59
			else
				state = 64
			end
		elseif state == 59 then
			if v11 ~= nil then
				state = 60
			else
				state = 64
			end
		elseif state == 60 then
			if not ((v11.Position - v10.Position).Magnitude <= 1000) then
				state = 64
			else
				state = 61
			end
		elseif state == 61 then
			if tbl2.playerAimTarget ~= nil then
				state = 62
			else
				state = 64
			end
		elseif state == 62 then
			if tbl2.playerAimTarget(1000) ~= v7.Target then
				state = 64
			else
				state = 63
			end
		elseif state == 63 then
			return v7
		elseif state == 64 then
			tbl2.clearAimLease(v6)
			return nil
		end
	end
end

tbl2.setAimLease = function(arg, arg2, arg3, arg4, arg5)
	local state = 1
	local v6, v7, v8, owner, v9, v10, v11, str, finiteAimPoint, position, Skill, v12, v13, v14, tool, activeSkillCast, v15, skillAimIntent, v16, findFirstChild, str2, v17, legacyRemote, v18, skill, clearAimLease, skillAimIntent2, now, n7, seaSkillSession, v19, v20, findFirstChild2, str3, v21, legacyRemote2, v22, skill2, now2, n8, seaSkillSession2, genv2, str4

	while true do
		if state <= 80 then
			local v23

			if state <= 40 then
				if state == 1 then
					v6 = arg
					v7 = arg2
					v8 = arg3
					owner = arg4
					v9 = arg5
					v10 = fn11()

					if owner then
						state = 7
					else
						state = 2
					end
				elseif state == 2 then
					if v10 then
						state = 4
					else
						state = 3
					end
				elseif state == 3 then
					return false
				elseif state == 4 then
					owner = next(v10.Enabled)

					if owner then
						state = 6
					else
						state = 5
					end
				elseif state == 5 then
					return false
				elseif state == 6 then
					state = 7
				elseif state == 7 then
					if tbl2.aimOwnerEnabled(owner) then
						state = 12
					else
						state = 8
					end
				elseif state == 8 then
					v11 = tbl2.aimLeases[v6]

					if v11 then
						state = 9
					else
						state = 11
					end
				elseif state == 9 then
					if v11.Owner ~= owner then
						state = 11
					else
						state = 10
					end
				elseif state == 10 then
					tbl2.clearAimLease(v6)
					return false
				elseif state == 11 then
					return false
				elseif state == 12 then
					if tbl2.aimContextAllows(owner, v10) then
						state = 14
					else
						state = 13
					end
				elseif state == 13 then
					return false
				elseif state == 14 then
					if owner ~= "Auto Sea Event" then
						state = 17
					else
						state = 15
					end
				elseif state == 15 then
					if tbl2.seaSkillTarget ~= v8 then
						state = 16
					else
						state = 17
					end
				elseif state == 16 then
					return false
				elseif state == 17 then
					if v6 ~= "M1" then
						state = 19
					else
						state = 18
					end
				elseif state == 18 then
					str = "Vector3"
					state = 20
				elseif state == 19 then
					str = "CFrame"
					state = 20
				elseif state == 20 then
					if typeof(v7) ~= str then
						state = 160
					else
						state = 21
					end
				elseif state == 21 then
					finiteAimPoint = tbl2.finiteAimPoint

					if v6 ~= "Skill" then
						state = 24
					else
						state = 22
					end
				elseif state == 22 then
					position = v7.Position

					if position then
						state = 25
					else
						state = 23
					end
				elseif state == 23 or state == 24 then
					position = v7
					state = 25
				elseif state == 25 then
					if finiteAimPoint(position) then
						state = 27
					else
						state = 26
					end
				elseif state == 26 then
					return false
				elseif state == 27 then
					if owner ~= "Auto Aimbot" then
						state = 48
					else
						state = 28
					end
				elseif state == 28 then
					Skill = tbl2.validAimLease("Skill")

					if Skill then
						state = 29
					else
						state = 48
					end
				elseif state == 29 then
					if Skill.PlayerAim then
						state = 31
					else
						state = 30
					end
				elseif state == 30 then
					return false
				elseif state == 31 then
					v12 = fn5()

					if v12 then
						state = 32
					else
						state = 159
					end
				elseif state == 32 then
					if Settings[owner] ~= true then
						state = 159
					else
						state = 33
					end
				elseif state == 33 then
					if tbl2.aimTargetAlive(v8) then
						state = 34
					else
						state = 51
					end
				elseif state == 34 then
					v13 = fn22
					v14 = fn22()
					v23 = fn23(v14)

					if v23 then
						state = 35
					else
						state = 53
					end
				elseif state == 35 then
					tool = v12:FindFirstChildOfClass("Tool")
					activeSkillCast = tbl2.activeSkillCast

					if v6 ~= "Skill" then
						state = 40
					else
						state = 36
					end
				elseif state == 36 then
					if tbl2.skillCastCurrent(activeSkillCast) then
						state = 37
					else
						state = 41
					end
				elseif state == 37 then
					if activeSkillCast.Owner ~= owner then
						state = 61
					else
						state = 38
					end
				elseif state == 38 then
					if activeSkillCast.Target ~= v8 then
						state = 60
					else
						state = 39
					end
				elseif state == 39 then
					if activeSkillCast.Tool ~= tool then
						state = 59
					else
						state = 41
					end
				elseif state == 40 then
					if v6 ~= "Skill" then
						state = 42
					else
						state = 41
					end
				end
			elseif state == 41 then
				v15 = tbl2
				skillAimIntent = {}
				state = 64
			elseif state == 42 then
				if tool then
					state = 43
				else
					state = 65
				end
			elseif state == 43 then
				if v6 ~= "M1" then
					state = 46
				else
					state = 44
				end
			elseif state == 44 then
				if tool.ToolTip ~= "Blox Fruit" then
					state = 106
				else
					state = 45
				end
			elseif state == 45 then
				v16 = tool
				findFirstChild = tool.FindFirstChild
				state = 47
			elseif state == 46 then
				v16 = tool
				findFirstChild = tool.FindFirstChild

				if v6 ~= "M1" then
					state = 67
				else
					state = 47
				end
			elseif state == 47 then
				str2 = "LeftClickRemote"
				state = 68
			elseif state == 48 then
				v12 = fn5()

				if v12 then
					state = 49
				else
					state = 159
				end
			elseif state == 49 then
				if Settings[owner] ~= true then
					state = 159
				else
					state = 50
				end
			elseif state == 50 then
				if tbl2.aimTargetAlive(v8) then
					state = 52
				else
					state = 51
				end
			elseif state == 51 then
				return false
			elseif state == 52 then
				v13 = fn22
				v14 = fn22()
				v23 = fn23(v14)

				if v23 then
					state = 54
				else
					state = 53
				end
			elseif state == 53 then
				return false
			elseif state == 54 then
				tool = v12:FindFirstChildOfClass("Tool")
				activeSkillCast = tbl2.activeSkillCast

				if v6 ~= "Skill" then
					state = 62
				else
					state = 55
				end
			elseif state == 55 then
				if tbl2.skillCastCurrent(activeSkillCast) then
					state = 56
				else
					state = 63
				end
			elseif state == 56 then
				if activeSkillCast.Owner ~= owner then
					state = 61
				else
					state = 57
				end
			elseif state == 57 then
				if activeSkillCast.Target ~= v8 then
					state = 60
				else
					state = 58
				end
			elseif state == 58 then
				if activeSkillCast.Tool ~= tool then
					state = 59
				else
					state = 63
				end
			elseif state == 59 or state == 60 or state == 61 then
				return false
			elseif state == 62 then
				if v6 ~= "Skill" then
					state = 100
				else
					state = 63
				end
			elseif state == 63 then
				v15 = tbl2
				skillAimIntent = {}
				state = 64
			elseif state == 64 then
				skillAimIntent.Value = v7
				skillAimIntent.Target = v8
				skillAimIntent.Owner = owner
				skillAimIntent.Source = v9
				skillAimIntent.Character = v12
				skillAimIntent.Switches = v14
				skillAimIntent.Expires = os.clock() + 2
				skillAimIntent.PlayerAim = owner == "Auto Aimbot"
				v15.skillAimIntent = skillAimIntent

				if tool then
					state = 66
				else
					state = 65
				end
			elseif state == 65 then
				state = 102
			elseif state == 66 then
				v16 = tool
				findFirstChild = tool.FindFirstChild
				state = 67
			elseif state == 67 then
				str2 = "RemoteEvent"
				state = 68
			elseif state == 68 then
				v17 = findFirstChild(v16, str2, true)
				legacyRemote = v6 == "Skill"

				if legacyRemote then
					state = 71
				else
					state = 69
				end
			elseif state == 69 then
				if v17 then
					state = 70
				else
					state = 112
				end
			elseif state == 70 then
				if v17:IsA("RemoteEvent") then
					state = 78
				else
					state = 114
				end
			elseif state == 71 then
				legacyRemote = tool:FindFirstChild("LegacyRemoteEvent", true)

				if legacyRemote then
					state = 72
				else
					state = 74
				end
			elseif state == 72 then
				if legacyRemote:IsA("RemoteEvent") then
					state = 74
				else
					state = 73
				end
			elseif state == 73 then
				legacyRemote = nil

				if v17 then
					state = 76
				else
					state = 75
				end
			elseif state == 74 then
				if v17 then
					state = 76
				else
					state = 75
				end
			elseif state == 75 then
				v17 = legacyRemote

				if v17 then
					state = 78
				else
					state = 122
				end
			elseif state == 76 then
				if v17:IsA("RemoteEvent") then
					state = 78
				else
					state = 77
				end
			elseif state == 77 then
				v17 = legacyRemote

				if v17 then
					state = 78
				else
					state = 122
				end
			elseif state == 78 then
				if v6 ~= "Skill" then
					state = 86
				else
					state = 79
				end
			elseif state == 79 then
				v18 = tbl2.skillTargetFrame(v8, owner, v7, v9)

				if v18 then
					state = 81
				else
					state = 80
				end
			elseif state == 80 then
				state = 82
			end
		elseif state <= 120 then
			if state == 81 then
				v7 = tbl2.skillAimFrame(v18)

				if v7 then
					state = 85
				else
					state = 82
				end
			elseif state == 82 then
				skill = tbl2.aimLeases.Skill

				if skill then
					state = 83
				else
					state = 131
				end
			elseif state == 83 then
				if skill.Owner ~= owner then
					state = 131
				else
					state = 84
				end
			elseif state == 84 then
				clearAimLease = tbl2.clearAimLease
				state = 130
			elseif state == 85 then
				state = 86
			elseif state == 86 then
				skillAimIntent2 = {
					Value = v7,
					Target = v8,
					Character = v12,
					Tool = tool,
					Owner = owner,
					Remote = v17,
					RemoteParent = v17.Parent,
					Switches = v14,
				}

				now = os.clock()

				if v6 ~= "M1" then
					state = 88
				else
					state = 87
				end
			elseif state == 87 then
				n7 = 0.35
				state = 89
			elseif state == 88 then
				n7 = 2
				state = 89
			elseif state == 89 then
				skillAimIntent2.Expires = now + n7
				local n9 = 419
				state = 90
			elseif state == 90 then
				skillAimIntent2.PlayerAim = owner == "Auto Aimbot"

				if v13 then
					state = 92
				else
					state = 91
				end
			elseif state == 91 then
				state = 90
			elseif state == 92 then
				if owner == "Auto Sea Event" then
					state = 94
				else
					state = 93
				end
			else
				local n9

				if state == 93 then
					n9 = 0
					state = 95
				elseif state == 94 then
					seaSkillSession = tbl2.seaSkillSession
					n9 = 0

					if seaSkillSession then
						state = 96
					else
						state = 95
					end
				elseif state == 95 then
					seaSkillSession = nil
					state = 96
				elseif state == 96 then
					skillAimIntent2.SeaSession = seaSkillSession
					skillAimIntent2.Source = v9
					skillAimIntent2.LegacyRemote = legacyRemote

					if legacyRemote then
						state = 97
					else
						state = 98
					end
				elseif state == 97 then
					legacyRemote = legacyRemote.Parent
					state = 98
				elseif state == 98 then
					skillAimIntent2.LegacyParent = legacyRemote

					if v6 ~= "Skill" then
						state = 151
					else
						state = 99
					end
				elseif state == 99 then
					v19 = tbl2
					state = 147
				elseif state == 100 then
					if tool then
						state = 103
					else
						state = 101
					end
				elseif state == 101 then
					state = 102
				elseif state == 102 then
					return false
				elseif state == 103 then
					if v6 ~= "M1" then
						state = 107
					else
						state = 104
					end
				elseif state == 104 then
					if tool.ToolTip ~= "Blox Fruit" then
						state = 106
					else
						state = 105
					end
				elseif state == 105 then
					v20 = tool
					findFirstChild2 = tool.FindFirstChild
					state = 108
				elseif state == 106 then
					return false
				elseif state == 107 then
					v20 = tool
					findFirstChild2 = tool.FindFirstChild

					if v6 ~= "M1" then
						state = 109
					else
						state = 108
					end
				elseif state == 108 then
					str3 = "LeftClickRemote"
					state = 110
				elseif state == 109 then
					str3 = "RemoteEvent"
					state = 110
				elseif state == 110 then
					v21 = findFirstChild2(v20, str3, true)
					legacyRemote2 = v6 == "Skill"

					if legacyRemote2 then
						state = 115
					else
						state = 111
					end
				elseif state == 111 then
					if v21 then
						state = 113
					else
						state = 112
					end
				elseif state == 112 then
					state = 122
				elseif state == 113 then
					if v21:IsA("RemoteEvent") then
						state = 123
					else
						state = 114
					end
				elseif state == 114 then
					state = 122
				elseif state == 115 then
					legacyRemote2 = tool:FindFirstChild("LegacyRemoteEvent", true)

					if legacyRemote2 then
						state = 116
					else
						state = 118
					end
				elseif state == 116 then
					if legacyRemote2:IsA("RemoteEvent") then
						state = 118
					else
						state = 117
					end
				elseif state == 117 then
					legacyRemote2 = nil

					if v21 then
						state = 120
					else
						state = 119
					end
				elseif state == 118 then
					if v21 then
						state = 120
					else
						state = 119
					end
				elseif state == 119 then
					v21 = legacyRemote2

					if v21 then
						state = 123
					else
						state = 122
					end
				elseif state == 120 then
					if v21:IsA("RemoteEvent") then
						state = 123
					else
						state = 121
					end
				end
			end
		elseif state == 121 then
			v21 = legacyRemote2

			if v21 then
				state = 123
			else
				state = 122
			end
		elseif state == 122 then
			return false
		elseif state == 123 then
			if v6 ~= "Skill" then
				state = 133
			else
				state = 124
			end
		elseif state == 124 then
			v22 = tbl2.skillTargetFrame(v8, owner, v7, v9)

			if v22 then
				state = 126
			else
				state = 125
			end
		elseif state == 125 then
			state = 127
		elseif state == 126 then
			v7 = tbl2.skillAimFrame(v22)

			if v7 then
				state = 132
			else
				state = 127
			end
		elseif state == 127 then
			skill2 = tbl2.aimLeases.Skill

			if skill2 then
				state = 128
			else
				state = 131
			end
		elseif state == 128 then
			if skill2.Owner ~= owner then
				state = 131
			else
				state = 129
			end
		elseif state == 129 then
			clearAimLease = tbl2.clearAimLease
			state = 130
		elseif state == 130 then
			clearAimLease("Skill")
			return false
		elseif state == 131 then
			return false
		elseif state == 132 then
			state = 133
		elseif state == 133 then
			skillAimIntent2 = {
				Value = v7,
				Target = v8,
				Character = v12,
				Tool = tool,
				Owner = owner,
				Remote = v21,
				RemoteParent = v21.Parent,
				Switches = v14,
			}

			now2 = os.clock()

			if v6 ~= "M1" then
				state = 135
			else
				state = 134
			end
		elseif state == 134 then
			n8 = 0.35
			state = 136
		elseif state == 135 then
			n8 = 2
			state = 136
		elseif state == 136 then
			skillAimIntent2.Expires = now2 + n8
			local n9 = 419
			state = 137
		elseif state == 137 then
			skillAimIntent2.PlayerAim = owner == "Auto Aimbot"

			if v13 then
				state = 139
			else
				state = 138
			end
		elseif state == 138 then
			state = 137
		elseif state == 139 then
			if owner == "Auto Sea Event" then
				state = 141
			else
				state = 140
			end
		else
			local n9

			if state == 140 then
				n9 = 0
				state = 142
			elseif state == 141 then
				seaSkillSession2 = tbl2.seaSkillSession
				n9 = 0

				if seaSkillSession2 then
					state = 143
				else
					state = 142
				end
			elseif state == 142 then
				seaSkillSession2 = nil
				state = 143
			elseif state == 143 then
				skillAimIntent2.SeaSession = seaSkillSession2
				skillAimIntent2.Source = v9
				skillAimIntent2.LegacyRemote = legacyRemote2

				if legacyRemote2 then
					state = 144
				else
					state = 145
				end
			elseif state == 144 then
				legacyRemote2 = legacyRemote2.Parent
				state = 145
			elseif state == 145 then
				skillAimIntent2.LegacyParent = legacyRemote2

				if v6 ~= "Skill" then
					state = 151
				else
					state = 146
				end
			elseif state == 146 then
				v19 = tbl2
				state = 147
			elseif state == 147 then
				if v19.skillCastCurrent(activeSkillCast) then
					state = 148
				else
					state = 149
				end
			elseif state == 148 then
				if activeSkillCast then
					state = 150
				else
					state = 149
				end
			elseif state == 149 then
				activeSkillCast = nil
				state = 150
			elseif state == 150 then
				skillAimIntent2.CastToken = activeSkillCast
				state = 152
			elseif state == 151 then
				skillAimIntent2.CastToken = nil

				if v6 ~= "Skill" then
					state = 153
				else
					state = 152
				end
			elseif state == 152 then
				tbl2.skillAimIntent = skillAimIntent2
				tbl2.aimLeases[v6] = skillAimIntent2
				genv2 = getgenv()
				state = 155
			elseif state == 153 then
				tbl2.aimLeases[v6] = skillAimIntent2
				genv2 = getgenv()

				if v6 ~= "M1" then
					state = 155
				else
					state = 154
				end
			elseif state == 154 then
				str4 = "M1Position"
				state = 156
			elseif state == 155 then
				str4 = "AimPos"
				state = 156
			elseif state == 156 then
				genv2[str4] = v7

				if tbl2.syncAimInterception then
					state = 158
				else
					state = 157
				end
			elseif state == 157 then
				return true
			elseif state == 158 then
				tbl2.syncAimInterception("Auto Aimbot")
				return true
			elseif state == 159 or state == 160 then
				return false
			end
		end
	end
end

getgenv().__TeddyResolveAim = function(remote, arg)
	local v6 = tbl2.aimLeases[arg]
	local v7, flag, flag2, exitTo3, exitTo2, stopped, remote2, flag3, parent, remote3, legacyRemote, name, name2, tool, findFirstChild, name3, v8, isA, name4, parent2, parent3, updateSkillAim, v9, clearAimLease, tool2, findFirstChild2, name5, v10, isA2, flag4, value

	if arg ~= "Skill" then
		v7 = tbl2.validAimLease(arg)

		if v7 then
			if not tbl3.Stopped then
				flag = v7.Remote == remote
				local parent4, remoteParent, legacyRemote2, parent5, legacyParent

				if flag then
					flag = remote.Parent == v7.RemoteParent
					flag2 = arg == "Skill"
					exitTo3 = nil

					while flag2 do
						exitTo2 = nil

						while arg == "0" do
							stopped = tbl3.Stopped
							if stopped then
								exitTo2 = 1
								break
							end
							remote2 = v7.Remote
							flag = remote2 == remote
							if flag then
								exitTo2 = 2
								break
							end
							flag3 = arg == "Skill"
							if flag3 then
								continue
							end
							exitTo2 = 3
							break
						end

						if exitTo2 == 1 then
							exitTo3 = 1
							break
						end

						if exitTo2 == 2 then
							parent4 = remote.Parent
							remoteParent = v7.RemoteParent
							flag = parent4 == remoteParent
							flag2 = arg == "Skill"
							continue
						end

						exitTo3 = 2
						break
					end

					if exitTo3 ~= 1 then
						if exitTo3 == 2 then
							if exitTo2 == 3 then
								if arg ~= "Skill" then
									return nil
								end
								parent = remote.Parent

								if parent then
									remote3 = v7.Remote

									if remote ~= remote3 then
										legacyRemote = v7.LegacyRemote

										if remote ~= legacyRemote then
											name = remote.Name

											if name ~= "RemoteEvent" then
												name2 = remote.Name
												if name2 ~= "LegacyRemoteEvent" then
													return nil
												end
												tool = v7.Tool
												findFirstChild = tool.FindFirstChild
												name3 = remote.Name
												v8 = findFirstChild(tool, name3, true)
												if v8 ~= remote then
													return nil
												end
												isA = v8.IsA

												if isA(v8, "RemoteEvent") then
													name4 = remote.Name

													if name4 ~= "LegacyRemoteEvent" then
														parent2 = remote.Parent
														v7.Remote = remote
														v7.RemoteParent = parent2
													else
														parent3 = remote.Parent
														v7.LegacyRemote = remote
														v7.LegacyParent = parent3
													end

													updateSkillAim = tbl2.updateSkillAim
													v9 = updateSkillAim(v7)
													if v9 then
														return v9
													end
													clearAimLease = tbl2.clearAimLease
													clearAimLease(arg)
													return nil
												end
											else
												tool2 = v7.Tool
												findFirstChild2 = tool2.FindFirstChild
												name5 = remote.Name
												v10 = findFirstChild2(tool2, name5, true)
												if v10 ~= remote then
													return nil
												end
												isA2 = v10.IsA

												if isA2(v10, "RemoteEvent") then
													name4 = remote.Name

													if name4 ~= "LegacyRemoteEvent" then
														parent2 = remote.Parent
														v7.Remote = remote
														v7.RemoteParent = parent2
													else
														parent3 = remote.Parent
														v7.LegacyRemote = remote
														v7.LegacyParent = parent3
													end

													updateSkillAim = tbl2.updateSkillAim
													v9 = updateSkillAim(v7)
													if v9 then
														return v9
													end
													clearAimLease = tbl2.clearAimLease
													clearAimLease(arg)
													return nil
												end
											end

											return nil
										end

										return nil
									end

									return nil
								end

								return nil
							end

							legacyRemote2 = v7.LegacyRemote
							flag4 = legacyRemote2 == remote

							if flag4 then
								parent5 = remote.Parent
								legacyParent = v7.LegacyParent
								flag4 = parent5 == legacyParent

								if flag then
									if arg ~= "Skill" then
										value = v7.Value
										return value
									end
									updateSkillAim = tbl2.updateSkillAim
									v9 = updateSkillAim(v7)
									if v9 then
										return v9
									end
									clearAimLease = tbl2.clearAimLease
									clearAimLease(arg)
									return nil
								end

								if flag4 then
									if arg ~= "Skill" then
										value = v7.Value
										return value
									end
									updateSkillAim = tbl2.updateSkillAim
									v9 = updateSkillAim(v7)
									if v9 then
										return v9
									end
									clearAimLease = tbl2.clearAimLease
									clearAimLease(arg)
									return nil
								end

								if arg ~= "Skill" then
									return nil
								end
								parent = remote.Parent

								if parent then
									remote3 = v7.Remote

									if remote ~= remote3 then
										legacyRemote = v7.LegacyRemote

										if remote ~= legacyRemote then
											name = remote.Name

											if name ~= "RemoteEvent" then
												name2 = remote.Name
												if name2 ~= "LegacyRemoteEvent" then
													return nil
												end
												tool = v7.Tool
												findFirstChild = tool.FindFirstChild
												name3 = remote.Name
												v8 = findFirstChild(tool, name3, true)
												if v8 ~= remote then
													return nil
												end
												isA = v8.IsA

												if isA(v8, "RemoteEvent") then
													name4 = remote.Name

													if name4 ~= "LegacyRemoteEvent" then
														parent2 = remote.Parent
														v7.Remote = remote
														v7.RemoteParent = parent2
													else
														parent3 = remote.Parent
														v7.LegacyRemote = remote
														v7.LegacyParent = parent3
													end

													updateSkillAim = tbl2.updateSkillAim
													v9 = updateSkillAim(v7)
													if v9 then
														return v9
													end
													clearAimLease = tbl2.clearAimLease
													clearAimLease(arg)
													return nil
												end
											else
												tool2 = v7.Tool
												findFirstChild2 = tool2.FindFirstChild
												name5 = remote.Name
												v10 = findFirstChild2(tool2, name5, true)
												if v10 ~= remote then
													return nil
												end
												isA2 = v10.IsA

												if isA2(v10, "RemoteEvent") then
													name4 = remote.Name

													if name4 ~= "LegacyRemoteEvent" then
														parent2 = remote.Parent
														v7.Remote = remote
														v7.RemoteParent = parent2
													else
														parent3 = remote.Parent
														v7.LegacyRemote = remote
														v7.LegacyParent = parent3
													end

													updateSkillAim = tbl2.updateSkillAim
													v9 = updateSkillAim(v7)
													if v9 then
														return v9
													end
													clearAimLease = tbl2.clearAimLease
													clearAimLease(arg)
													return nil
												end
											end

											return nil
										end

										return nil
									end

									return nil
								end

								return nil
							end

							if flag then
								if arg ~= "Skill" then
									value = v7.Value
									return value
								end
								updateSkillAim = tbl2.updateSkillAim
								v9 = updateSkillAim(v7)
								if v9 then
									return v9
								end
								clearAimLease = tbl2.clearAimLease
								clearAimLease(arg)
								return nil
							end

							if flag4 then
								if arg ~= "Skill" then
									value = v7.Value
									return value
								end
								updateSkillAim = tbl2.updateSkillAim
								v9 = updateSkillAim(v7)
								if v9 then
									return v9
								end
								clearAimLease = tbl2.clearAimLease
								clearAimLease(arg)
								return nil
							end

							if arg ~= "Skill" then
								return nil
							end
							parent = remote.Parent

							if parent then
								remote3 = v7.Remote

								if remote ~= remote3 then
									legacyRemote = v7.LegacyRemote

									if remote ~= legacyRemote then
										name = remote.Name

										if name ~= "RemoteEvent" then
											name2 = remote.Name
											if name2 ~= "LegacyRemoteEvent" then
												return nil
											end
											tool = v7.Tool
											findFirstChild = tool.FindFirstChild
											name3 = remote.Name
											v8 = findFirstChild(tool, name3, true)
											if v8 ~= remote then
												return nil
											end
											isA = v8.IsA

											if isA(v8, "RemoteEvent") then
												name4 = remote.Name

												if name4 ~= "LegacyRemoteEvent" then
													parent2 = remote.Parent
													v7.Remote = remote
													v7.RemoteParent = parent2
												else
													parent3 = remote.Parent
													v7.LegacyRemote = remote
													v7.LegacyParent = parent3
												end

												updateSkillAim = tbl2.updateSkillAim
												v9 = updateSkillAim(v7)
												if v9 then
													return v9
												end
												clearAimLease = tbl2.clearAimLease
												clearAimLease(arg)
												return nil
											end
										else
											tool2 = v7.Tool
											findFirstChild2 = tool2.FindFirstChild
											name5 = remote.Name
											v10 = findFirstChild2(tool2, name5, true)
											if v10 ~= remote then
												return nil
											end
											isA2 = v10.IsA

											if isA2(v10, "RemoteEvent") then
												name4 = remote.Name

												if name4 ~= "LegacyRemoteEvent" then
													parent2 = remote.Parent
													v7.Remote = remote
													v7.RemoteParent = parent2
												else
													parent3 = remote.Parent
													v7.LegacyRemote = remote
													v7.LegacyParent = parent3
												end

												updateSkillAim = tbl2.updateSkillAim
												v9 = updateSkillAim(v7)
												if v9 then
													return v9
												end
												clearAimLease = tbl2.clearAimLease
												clearAimLease(arg)
												return nil
											end
										end

										return nil
									end

									return nil
								end

								return nil
							end

							return nil
						end

						if flag then
							if arg ~= "Skill" then
								value = v7.Value
								return value
							end
							updateSkillAim = tbl2.updateSkillAim
							v9 = updateSkillAim(v7)
							if v9 then
								return v9
							end
							clearAimLease = tbl2.clearAimLease
							clearAimLease(arg)
							return nil
						end

						if arg ~= "Skill" then
							return nil
						end
						parent = remote.Parent

						if parent then
							remote3 = v7.Remote

							if remote ~= remote3 then
								legacyRemote = v7.LegacyRemote

								if remote ~= legacyRemote then
									name = remote.Name

									if name ~= "RemoteEvent" then
										name2 = remote.Name
										if name2 ~= "LegacyRemoteEvent" then
											return nil
										end
										tool = v7.Tool
										findFirstChild = tool.FindFirstChild
										name3 = remote.Name
										v8 = findFirstChild(tool, name3, true)
										if v8 ~= remote then
											return nil
										end
										isA = v8.IsA

										if isA(v8, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									else
										tool2 = v7.Tool
										findFirstChild2 = tool2.FindFirstChild
										name5 = remote.Name
										v10 = findFirstChild2(tool2, name5, true)
										if v10 ~= remote then
											return nil
										end
										isA2 = v10.IsA

										if isA2(v10, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									end

									return nil
								end

								return nil
							end

							return nil
						end

						return nil
					end
				else
					flag3 = arg == "Skill"
					local exitTo = nil

					while true do
						if flag3 then
							if arg == "0" then
								stopped = tbl3.Stopped
								if stopped then
									exitTo = 3
									break
								end
								remote2 = v7.Remote
								flag = remote2 == remote
								if flag then
									break
								end
								flag3 = arg == "Skill"
								continue
							end

							exitTo = 2
							break
						else
							exitTo = 1
							break
						end
					end

					if exitTo == 1 then
						if arg ~= "Skill" then
							return nil
						end
						parent = remote.Parent

						if parent then
							remote3 = v7.Remote

							if remote ~= remote3 then
								legacyRemote = v7.LegacyRemote

								if remote ~= legacyRemote then
									name = remote.Name

									if name ~= "RemoteEvent" then
										name2 = remote.Name
										if name2 ~= "LegacyRemoteEvent" then
											return nil
										end
										tool = v7.Tool
										findFirstChild = tool.FindFirstChild
										name3 = remote.Name
										v8 = findFirstChild(tool, name3, true)
										if v8 ~= remote then
											return nil
										end
										isA = v8.IsA

										if isA(v8, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									else
										tool2 = v7.Tool
										findFirstChild2 = tool2.FindFirstChild
										name5 = remote.Name
										v10 = findFirstChild2(tool2, name5, true)
										if v10 ~= remote then
											return nil
										end
										isA2 = v10.IsA

										if isA2(v10, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									end

									return nil
								end

								return nil
							end

							return nil
						end

						return nil
					end

					if exitTo == 2 then
						legacyRemote2 = v7.LegacyRemote
						flag4 = legacyRemote2 == remote

						if flag4 then
							parent5 = remote.Parent
							legacyParent = v7.LegacyParent
							flag4 = parent5 == legacyParent

							if flag then
								if arg ~= "Skill" then
									value = v7.Value
									return value
								end
								updateSkillAim = tbl2.updateSkillAim
								v9 = updateSkillAim(v7)
								if v9 then
									return v9
								end
								clearAimLease = tbl2.clearAimLease
								clearAimLease(arg)
								return nil
							end

							if flag4 then
								if arg ~= "Skill" then
									value = v7.Value
									return value
								end
								updateSkillAim = tbl2.updateSkillAim
								v9 = updateSkillAim(v7)
								if v9 then
									return v9
								end
								clearAimLease = tbl2.clearAimLease
								clearAimLease(arg)
								return nil
							end

							if arg ~= "Skill" then
								return nil
							end
							parent = remote.Parent

							if parent then
								remote3 = v7.Remote

								if remote ~= remote3 then
									legacyRemote = v7.LegacyRemote

									if remote ~= legacyRemote then
										name = remote.Name

										if name ~= "RemoteEvent" then
											name2 = remote.Name
											if name2 ~= "LegacyRemoteEvent" then
												return nil
											end
											tool = v7.Tool
											findFirstChild = tool.FindFirstChild
											name3 = remote.Name
											v8 = findFirstChild(tool, name3, true)
											if v8 ~= remote then
												return nil
											end
											isA = v8.IsA

											if isA(v8, "RemoteEvent") then
												name4 = remote.Name

												if name4 ~= "LegacyRemoteEvent" then
													parent2 = remote.Parent
													v7.Remote = remote
													v7.RemoteParent = parent2
												else
													parent3 = remote.Parent
													v7.LegacyRemote = remote
													v7.LegacyParent = parent3
												end

												updateSkillAim = tbl2.updateSkillAim
												v9 = updateSkillAim(v7)
												if v9 then
													return v9
												end
												clearAimLease = tbl2.clearAimLease
												clearAimLease(arg)
												return nil
											end
										else
											tool2 = v7.Tool
											findFirstChild2 = tool2.FindFirstChild
											name5 = remote.Name
											v10 = findFirstChild2(tool2, name5, true)
											if v10 ~= remote then
												return nil
											end
											isA2 = v10.IsA

											if isA2(v10, "RemoteEvent") then
												name4 = remote.Name

												if name4 ~= "LegacyRemoteEvent" then
													parent2 = remote.Parent
													v7.Remote = remote
													v7.RemoteParent = parent2
												else
													parent3 = remote.Parent
													v7.LegacyRemote = remote
													v7.LegacyParent = parent3
												end

												updateSkillAim = tbl2.updateSkillAim
												v9 = updateSkillAim(v7)
												if v9 then
													return v9
												end
												clearAimLease = tbl2.clearAimLease
												clearAimLease(arg)
												return nil
											end
										end

										return nil
									end

									return nil
								end

								return nil
							end

							return nil
						end

						if flag then
							if arg ~= "Skill" then
								value = v7.Value
								return value
							end
							updateSkillAim = tbl2.updateSkillAim
							v9 = updateSkillAim(v7)
							if v9 then
								return v9
							end
							clearAimLease = tbl2.clearAimLease
							clearAimLease(arg)
							return nil
						end

						if flag4 then
							if arg ~= "Skill" then
								value = v7.Value
								return value
							end
							updateSkillAim = tbl2.updateSkillAim
							v9 = updateSkillAim(v7)
							if v9 then
								return v9
							end
							clearAimLease = tbl2.clearAimLease
							clearAimLease(arg)
							return nil
						end

						if arg ~= "Skill" then
							return nil
						end
						parent = remote.Parent

						if parent then
							remote3 = v7.Remote

							if remote ~= remote3 then
								legacyRemote = v7.LegacyRemote

								if remote ~= legacyRemote then
									name = remote.Name

									if name ~= "RemoteEvent" then
										name2 = remote.Name
										if name2 ~= "LegacyRemoteEvent" then
											return nil
										end
										tool = v7.Tool
										findFirstChild = tool.FindFirstChild
										name3 = remote.Name
										v8 = findFirstChild(tool, name3, true)
										if v8 ~= remote then
											return nil
										end
										isA = v8.IsA

										if isA(v8, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									else
										tool2 = v7.Tool
										findFirstChild2 = tool2.FindFirstChild
										name5 = remote.Name
										v10 = findFirstChild2(tool2, name5, true)
										if v10 ~= remote then
											return nil
										end
										isA2 = v10.IsA

										if isA2(v10, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									end

									return nil
								end

								return nil
							end

							return nil
						end

						return nil
					end

					if exitTo ~= 3 then
						parent4 = remote.Parent
						remoteParent = v7.RemoteParent
						flag = parent4 == remoteParent
						flag2 = arg == "Skill"
						exitTo3 = nil

						while flag2 do
							exitTo2 = nil

							while arg == "0" do
								stopped = tbl3.Stopped
								if stopped then
									exitTo2 = 1
									break
								end
								remote2 = v7.Remote
								flag = remote2 == remote
								if flag then
									exitTo2 = 2
									break
								end
								flag3 = arg == "Skill"
								if flag3 then
									continue
								end
								exitTo2 = 3
								break
							end

							if exitTo2 == 1 then
								exitTo3 = 1
								break
							end

							if exitTo2 == 2 then
								flag = remote.Parent == v7.RemoteParent
								flag2 = arg == "Skill"
								continue
							end

							exitTo3 = 2
							break
						end

						if exitTo3 ~= 1 then
							if exitTo3 == 2 then
								if exitTo2 == 3 then
									if arg ~= "Skill" then
										return nil
									end
									parent = remote.Parent

									if parent then
										remote3 = v7.Remote

										if remote ~= remote3 then
											legacyRemote = v7.LegacyRemote

											if remote ~= legacyRemote then
												name = remote.Name

												if name ~= "RemoteEvent" then
													name2 = remote.Name
													if name2 ~= "LegacyRemoteEvent" then
														return nil
													end
													tool = v7.Tool
													findFirstChild = tool.FindFirstChild
													name3 = remote.Name
													v8 = findFirstChild(tool, name3, true)
													if v8 ~= remote then
														return nil
													end
													isA = v8.IsA

													if isA(v8, "RemoteEvent") then
														name4 = remote.Name

														if name4 ~= "LegacyRemoteEvent" then
															parent2 = remote.Parent
															v7.Remote = remote
															v7.RemoteParent = parent2
														else
															parent3 = remote.Parent
															v7.LegacyRemote = remote
															v7.LegacyParent = parent3
														end

														updateSkillAim = tbl2.updateSkillAim
														v9 = updateSkillAim(v7)
														if v9 then
															return v9
														end
														clearAimLease = tbl2.clearAimLease
														clearAimLease(arg)
														return nil
													end
												else
													tool2 = v7.Tool
													findFirstChild2 = tool2.FindFirstChild
													name5 = remote.Name
													v10 = findFirstChild2(tool2, name5, true)
													if v10 ~= remote then
														return nil
													end
													isA2 = v10.IsA

													if isA2(v10, "RemoteEvent") then
														name4 = remote.Name

														if name4 ~= "LegacyRemoteEvent" then
															parent2 = remote.Parent
															v7.Remote = remote
															v7.RemoteParent = parent2
														else
															parent3 = remote.Parent
															v7.LegacyRemote = remote
															v7.LegacyParent = parent3
														end

														updateSkillAim = tbl2.updateSkillAim
														v9 = updateSkillAim(v7)
														if v9 then
															return v9
														end
														clearAimLease = tbl2.clearAimLease
														clearAimLease(arg)
														return nil
													end
												end

												return nil
											end

											return nil
										end

										return nil
									end

									return nil
								end

								legacyRemote2 = v7.LegacyRemote
								flag4 = legacyRemote2 == remote

								if flag4 then
									parent5 = remote.Parent
									legacyParent = v7.LegacyParent
									flag4 = parent5 == legacyParent

									if flag then
										if arg ~= "Skill" then
											value = v7.Value
											return value
										end
										updateSkillAim = tbl2.updateSkillAim
										v9 = updateSkillAim(v7)
										if v9 then
											return v9
										end
										clearAimLease = tbl2.clearAimLease
										clearAimLease(arg)
										return nil
									end

									if flag4 then
										if arg ~= "Skill" then
											value = v7.Value
											return value
										end
										updateSkillAim = tbl2.updateSkillAim
										v9 = updateSkillAim(v7)
										if v9 then
											return v9
										end
										clearAimLease = tbl2.clearAimLease
										clearAimLease(arg)
										return nil
									end

									if arg ~= "Skill" then
										return nil
									end
									parent = remote.Parent

									if parent then
										remote3 = v7.Remote

										if remote ~= remote3 then
											legacyRemote = v7.LegacyRemote

											if remote ~= legacyRemote then
												name = remote.Name

												if name ~= "RemoteEvent" then
													name2 = remote.Name
													if name2 ~= "LegacyRemoteEvent" then
														return nil
													end
													tool = v7.Tool
													findFirstChild = tool.FindFirstChild
													name3 = remote.Name
													v8 = findFirstChild(tool, name3, true)
													if v8 ~= remote then
														return nil
													end
													isA = v8.IsA

													if isA(v8, "RemoteEvent") then
														name4 = remote.Name

														if name4 ~= "LegacyRemoteEvent" then
															parent2 = remote.Parent
															v7.Remote = remote
															v7.RemoteParent = parent2
														else
															parent3 = remote.Parent
															v7.LegacyRemote = remote
															v7.LegacyParent = parent3
														end

														updateSkillAim = tbl2.updateSkillAim
														v9 = updateSkillAim(v7)
														if v9 then
															return v9
														end
														clearAimLease = tbl2.clearAimLease
														clearAimLease(arg)
														return nil
													end
												else
													tool2 = v7.Tool
													findFirstChild2 = tool2.FindFirstChild
													name5 = remote.Name
													v10 = findFirstChild2(tool2, name5, true)
													if v10 ~= remote then
														return nil
													end
													isA2 = v10.IsA

													if isA2(v10, "RemoteEvent") then
														name4 = remote.Name

														if name4 ~= "LegacyRemoteEvent" then
															parent2 = remote.Parent
															v7.Remote = remote
															v7.RemoteParent = parent2
														else
															parent3 = remote.Parent
															v7.LegacyRemote = remote
															v7.LegacyParent = parent3
														end

														updateSkillAim = tbl2.updateSkillAim
														v9 = updateSkillAim(v7)
														if v9 then
															return v9
														end
														clearAimLease = tbl2.clearAimLease
														clearAimLease(arg)
														return nil
													end
												end

												return nil
											end

											return nil
										end

										return nil
									end

									return nil
								end

								if flag then
									if arg ~= "Skill" then
										value = v7.Value
										return value
									end
									updateSkillAim = tbl2.updateSkillAim
									v9 = updateSkillAim(v7)
									if v9 then
										return v9
									end
									clearAimLease = tbl2.clearAimLease
									clearAimLease(arg)
									return nil
								end

								if flag4 then
									if arg ~= "Skill" then
										value = v7.Value
										return value
									end
									updateSkillAim = tbl2.updateSkillAim
									v9 = updateSkillAim(v7)
									if v9 then
										return v9
									end
									clearAimLease = tbl2.clearAimLease
									clearAimLease(arg)
									return nil
								end

								if arg ~= "Skill" then
									return nil
								end
								parent = remote.Parent

								if parent then
									remote3 = v7.Remote

									if remote ~= remote3 then
										legacyRemote = v7.LegacyRemote

										if remote ~= legacyRemote then
											name = remote.Name

											if name ~= "RemoteEvent" then
												name2 = remote.Name
												if name2 ~= "LegacyRemoteEvent" then
													return nil
												end
												tool = v7.Tool
												findFirstChild = tool.FindFirstChild
												name3 = remote.Name
												v8 = findFirstChild(tool, name3, true)
												if v8 ~= remote then
													return nil
												end
												isA = v8.IsA

												if isA(v8, "RemoteEvent") then
													name4 = remote.Name

													if name4 ~= "LegacyRemoteEvent" then
														parent2 = remote.Parent
														v7.Remote = remote
														v7.RemoteParent = parent2
													else
														parent3 = remote.Parent
														v7.LegacyRemote = remote
														v7.LegacyParent = parent3
													end

													updateSkillAim = tbl2.updateSkillAim
													v9 = updateSkillAim(v7)
													if v9 then
														return v9
													end
													clearAimLease = tbl2.clearAimLease
													clearAimLease(arg)
													return nil
												end
											else
												tool2 = v7.Tool
												findFirstChild2 = tool2.FindFirstChild
												name5 = remote.Name
												v10 = findFirstChild2(tool2, name5, true)
												if v10 ~= remote then
													return nil
												end
												isA2 = v10.IsA

												if isA2(v10, "RemoteEvent") then
													name4 = remote.Name

													if name4 ~= "LegacyRemoteEvent" then
														parent2 = remote.Parent
														v7.Remote = remote
														v7.RemoteParent = parent2
													else
														parent3 = remote.Parent
														v7.LegacyRemote = remote
														v7.LegacyParent = parent3
													end

													updateSkillAim = tbl2.updateSkillAim
													v9 = updateSkillAim(v7)
													if v9 then
														return v9
													end
													clearAimLease = tbl2.clearAimLease
													clearAimLease(arg)
													return nil
												end
											end

											return nil
										end

										return nil
									end

									return nil
								end

								return nil
							end

							if flag then
								if arg ~= "Skill" then
									value = v7.Value
									return value
								end
								updateSkillAim = tbl2.updateSkillAim
								v9 = updateSkillAim(v7)
								if v9 then
									return v9
								end
								clearAimLease = tbl2.clearAimLease
								clearAimLease(arg)
								return nil
							end

							if arg ~= "Skill" then
								return nil
							end
							parent = remote.Parent

							if parent then
								remote3 = v7.Remote

								if remote ~= remote3 then
									legacyRemote = v7.LegacyRemote

									if remote ~= legacyRemote then
										name = remote.Name

										if name ~= "RemoteEvent" then
											name2 = remote.Name
											if name2 ~= "LegacyRemoteEvent" then
												return nil
											end
											tool = v7.Tool
											findFirstChild = tool.FindFirstChild
											name3 = remote.Name
											v8 = findFirstChild(tool, name3, true)
											if v8 ~= remote then
												return nil
											end
											isA = v8.IsA

											if isA(v8, "RemoteEvent") then
												name4 = remote.Name

												if name4 ~= "LegacyRemoteEvent" then
													parent2 = remote.Parent
													v7.Remote = remote
													v7.RemoteParent = parent2
												else
													parent3 = remote.Parent
													v7.LegacyRemote = remote
													v7.LegacyParent = parent3
												end

												updateSkillAim = tbl2.updateSkillAim
												v9 = updateSkillAim(v7)
												if v9 then
													return v9
												end
												clearAimLease = tbl2.clearAimLease
												clearAimLease(arg)
												return nil
											end
										else
											tool2 = v7.Tool
											findFirstChild2 = tool2.FindFirstChild
											name5 = remote.Name
											v10 = findFirstChild2(tool2, name5, true)
											if v10 ~= remote then
												return nil
											end
											isA2 = v10.IsA

											if isA2(v10, "RemoteEvent") then
												name4 = remote.Name

												if name4 ~= "LegacyRemoteEvent" then
													parent2 = remote.Parent
													v7.Remote = remote
													v7.RemoteParent = parent2
												else
													parent3 = remote.Parent
													v7.LegacyRemote = remote
													v7.LegacyParent = parent3
												end

												updateSkillAim = tbl2.updateSkillAim
												v9 = updateSkillAim(v7)
												if v9 then
													return v9
												end
												clearAimLease = tbl2.clearAimLease
												clearAimLease(arg)
												return nil
											end
										end

										return nil
									end

									return nil
								end

								return nil
							end

							return nil
						end
					end
				end
			end

			return nil
		end
	else
		if v6 then
			if v6.PlayerAim then
				if tbl2.refreshPlayerSkillAim then
					tbl2.refreshPlayerSkillAim()
				end
			end
		end

		v7 = tbl2.validAimLease(arg)

		if v7 then
			if tbl3.Stopped then
				return nil
			end
			flag = v7.Remote == remote

			if flag then
				flag = remote.Parent == v7.RemoteParent
				flag2 = arg == "Skill"
				exitTo3 = nil

				while flag2 do
					exitTo2 = nil

					while arg == "0" do
						stopped = tbl3.Stopped
						if stopped then
							exitTo2 = 1
							break
						end
						remote2 = v7.Remote
						flag = remote2 == remote
						if flag then
							exitTo2 = 2
							break
						end
						flag3 = arg == "Skill"
						if flag3 then
							continue
						end
						exitTo2 = 3
						break
					end

					if exitTo2 == 1 then
						exitTo3 = 1
						break
					end

					if exitTo2 == 2 then
						flag = remote.Parent == v7.RemoteParent
						flag2 = arg == "Skill"
						continue
					end

					exitTo3 = 2
					break
				end

				if exitTo3 == 1 then
					return nil
				end

				if exitTo3 == 2 then
					if exitTo2 == 3 then
						if arg ~= "Skill" then
							return nil
						end
						parent = remote.Parent

						if parent then
							remote3 = v7.Remote

							if remote ~= remote3 then
								legacyRemote = v7.LegacyRemote

								if remote ~= legacyRemote then
									name = remote.Name

									if name ~= "RemoteEvent" then
										name2 = remote.Name
										if name2 ~= "LegacyRemoteEvent" then
											return nil
										end
										tool = v7.Tool
										findFirstChild = tool.FindFirstChild
										name3 = remote.Name
										v8 = findFirstChild(tool, name3, true)
										if v8 ~= remote then
											return nil
										end
										isA = v8.IsA

										if isA(v8, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									else
										tool2 = v7.Tool
										findFirstChild2 = tool2.FindFirstChild
										name5 = remote.Name
										v10 = findFirstChild2(tool2, name5, true)
										if v10 ~= remote then
											return nil
										end
										isA2 = v10.IsA

										if isA2(v10, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									end

									return nil
								end

								return nil
							end

							return nil
						end

						return nil
					end

					flag4 = v7.LegacyRemote == remote

					if flag4 then
						flag4 = remote.Parent == v7.LegacyParent

						if flag then
							if arg ~= "Skill" then
								value = v7.Value
								return value
							end
							updateSkillAim = tbl2.updateSkillAim
							v9 = updateSkillAim(v7)
							if v9 then
								return v9
							end
							clearAimLease = tbl2.clearAimLease
							clearAimLease(arg)
							return nil
						end

						if flag4 then
							if arg ~= "Skill" then
								value = v7.Value
								return value
							end
							updateSkillAim = tbl2.updateSkillAim
							v9 = updateSkillAim(v7)
							if v9 then
								return v9
							end
							clearAimLease = tbl2.clearAimLease
							clearAimLease(arg)
							return nil
						end

						if arg ~= "Skill" then
							return nil
						end
						parent = remote.Parent

						if parent then
							remote3 = v7.Remote

							if remote ~= remote3 then
								legacyRemote = v7.LegacyRemote

								if remote ~= legacyRemote then
									name = remote.Name

									if name ~= "RemoteEvent" then
										name2 = remote.Name
										if name2 ~= "LegacyRemoteEvent" then
											return nil
										end
										tool = v7.Tool
										findFirstChild = tool.FindFirstChild
										name3 = remote.Name
										v8 = findFirstChild(tool, name3, true)
										if v8 ~= remote then
											return nil
										end
										isA = v8.IsA

										if isA(v8, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									else
										tool2 = v7.Tool
										findFirstChild2 = tool2.FindFirstChild
										name5 = remote.Name
										v10 = findFirstChild2(tool2, name5, true)
										if v10 ~= remote then
											return nil
										end
										isA2 = v10.IsA

										if isA2(v10, "RemoteEvent") then
											name4 = remote.Name

											if name4 ~= "LegacyRemoteEvent" then
												parent2 = remote.Parent
												v7.Remote = remote
												v7.RemoteParent = parent2
											else
												parent3 = remote.Parent
												v7.LegacyRemote = remote
												v7.LegacyParent = parent3
											end

											updateSkillAim = tbl2.updateSkillAim
											v9 = updateSkillAim(v7)
											if v9 then
												return v9
											end
											clearAimLease = tbl2.clearAimLease
											clearAimLease(arg)
											return nil
										end
									end

									return nil
								end

								return nil
							end

							return nil
						end

						return nil
					end

					if flag then
						if arg ~= "Skill" then
							value = v7.Value
							return value
						end
						updateSkillAim = tbl2.updateSkillAim
						v9 = updateSkillAim(v7)
						if v9 then
							return v9
						end
						clearAimLease = tbl2.clearAimLease
						clearAimLease(arg)
						return nil
					end

					if flag4 then
						if arg ~= "Skill" then
							value = v7.Value
							return value
						end
						updateSkillAim = tbl2.updateSkillAim
						v9 = updateSkillAim(v7)
						if v9 then
							return v9
						end
						clearAimLease = tbl2.clearAimLease
						clearAimLease(arg)
						return nil
					end

					if arg ~= "Skill" then
						return nil
					end
					parent = remote.Parent

					if parent then
						remote3 = v7.Remote

						if remote ~= remote3 then
							legacyRemote = v7.LegacyRemote

							if remote ~= legacyRemote then
								name = remote.Name

								if name ~= "RemoteEvent" then
									name2 = remote.Name
									if name2 ~= "LegacyRemoteEvent" then
										return nil
									end
									tool = v7.Tool
									findFirstChild = tool.FindFirstChild
									name3 = remote.Name
									v8 = findFirstChild(tool, name3, true)
									if v8 ~= remote then
										return nil
									end
									isA = v8.IsA

									if isA(v8, "RemoteEvent") then
										name4 = remote.Name

										if name4 ~= "LegacyRemoteEvent" then
											parent2 = remote.Parent
											v7.Remote = remote
											v7.RemoteParent = parent2
										else
											parent3 = remote.Parent
											v7.LegacyRemote = remote
											v7.LegacyParent = parent3
										end

										updateSkillAim = tbl2.updateSkillAim
										v9 = updateSkillAim(v7)
										if v9 then
											return v9
										end
										clearAimLease = tbl2.clearAimLease
										clearAimLease(arg)
										return nil
									end
								else
									tool2 = v7.Tool
									findFirstChild2 = tool2.FindFirstChild
									name5 = remote.Name
									v10 = findFirstChild2(tool2, name5, true)
									if v10 ~= remote then
										return nil
									end
									isA2 = v10.IsA

									if isA2(v10, "RemoteEvent") then
										name4 = remote.Name

										if name4 ~= "LegacyRemoteEvent" then
											parent2 = remote.Parent
											v7.Remote = remote
											v7.RemoteParent = parent2
										else
											parent3 = remote.Parent
											v7.LegacyRemote = remote
											v7.LegacyParent = parent3
										end

										updateSkillAim = tbl2.updateSkillAim
										v9 = updateSkillAim(v7)
										if v9 then
											return v9
										end
										clearAimLease = tbl2.clearAimLease
										clearAimLease(arg)
										return nil
									end
								end

								return nil
							end

							return nil
						end

						return nil
					end

					return nil
				end

				if flag then
					if arg ~= "Skill" then
						value = v7.Value
						return value
					end
					updateSkillAim = tbl2.updateSkillAim
					v9 = updateSkillAim(v7)
					if v9 then
						return v9
					end
					clearAimLease = tbl2.clearAimLease
					clearAimLease(arg)
					return nil
				end

				if arg ~= "Skill" then
					return nil
				end
				parent = remote.Parent

				if parent then
					remote3 = v7.Remote

					if remote ~= remote3 then
						legacyRemote = v7.LegacyRemote

						if remote ~= legacyRemote then
							name = remote.Name

							if name ~= "RemoteEvent" then
								name2 = remote.Name
								if name2 ~= "LegacyRemoteEvent" then
									return nil
								end
								tool = v7.Tool
								findFirstChild = tool.FindFirstChild
								name3 = remote.Name
								v8 = findFirstChild(tool, name3, true)
								if v8 ~= remote then
									return nil
								end
								isA = v8.IsA

								if isA(v8, "RemoteEvent") then
									name4 = remote.Name

									if name4 ~= "LegacyRemoteEvent" then
										parent2 = remote.Parent
										v7.Remote = remote
										v7.RemoteParent = parent2
									else
										parent3 = remote.Parent
										v7.LegacyRemote = remote
										v7.LegacyParent = parent3
									end

									updateSkillAim = tbl2.updateSkillAim
									v9 = updateSkillAim(v7)
									if v9 then
										return v9
									end
									clearAimLease = tbl2.clearAimLease
									clearAimLease(arg)
									return nil
								end
							else
								tool2 = v7.Tool
								findFirstChild2 = tool2.FindFirstChild
								name5 = remote.Name
								v10 = findFirstChild2(tool2, name5, true)
								if v10 ~= remote then
									return nil
								end
								isA2 = v10.IsA

								if isA2(v10, "RemoteEvent") then
									name4 = remote.Name

									if name4 ~= "LegacyRemoteEvent" then
										parent2 = remote.Parent
										v7.Remote = remote
										v7.RemoteParent = parent2
									else
										parent3 = remote.Parent
										v7.LegacyRemote = remote
										v7.LegacyParent = parent3
									end

									updateSkillAim = tbl2.updateSkillAim
									v9 = updateSkillAim(v7)
									if v9 then
										return v9
									end
									clearAimLease = tbl2.clearAimLease
									clearAimLease(arg)
									return nil
								end
							end

							return nil
						end

						return nil
					end

					return nil
				end

				return nil
			end

			flag4 = v7.LegacyRemote == remote

			if flag4 then
				flag4 = remote.Parent == v7.LegacyParent

				if flag then
					if arg ~= "Skill" then
						value = v7.Value
						return value
					end
					updateSkillAim = tbl2.updateSkillAim
					v9 = updateSkillAim(v7)
					if v9 then
						return v9
					end
					clearAimLease = tbl2.clearAimLease
					clearAimLease(arg)
					return nil
				end

				if flag4 then
					if arg ~= "Skill" then
						value = v7.Value
						return value
					end
					updateSkillAim = tbl2.updateSkillAim
					v9 = updateSkillAim(v7)
					if v9 then
						return v9
					end
					clearAimLease = tbl2.clearAimLease
					clearAimLease(arg)
					return nil
				end

				if arg ~= "Skill" then
					return nil
				end

				if remote.Parent then
					if remote ~= v7.Remote then
						if remote ~= v7.LegacyRemote then
							if remote.Name ~= "RemoteEvent" then
								if remote.Name ~= "LegacyRemoteEvent" then
									return nil
								end
								v8 = v7.Tool:FindFirstChild(remote.Name, true)
								if v8 ~= remote then
									return nil
								end

								if v8:IsA("RemoteEvent") then
									name4 = remote.Name

									if name4 ~= "LegacyRemoteEvent" then
										parent2 = remote.Parent
										v7.Remote = remote
										v7.RemoteParent = parent2
									else
										parent3 = remote.Parent
										v7.LegacyRemote = remote
										v7.LegacyParent = parent3
									end

									updateSkillAim = tbl2.updateSkillAim
									v9 = updateSkillAim(v7)
									if v9 then
										return v9
									end
									clearAimLease = tbl2.clearAimLease
									clearAimLease(arg)
									return nil
								end
							else
								v10 = v7.Tool:FindFirstChild(remote.Name, true)
								if v10 ~= remote then
									return nil
								end

								if v10:IsA("RemoteEvent") then
									name4 = remote.Name

									if name4 ~= "LegacyRemoteEvent" then
										parent2 = remote.Parent
										v7.Remote = remote
										v7.RemoteParent = parent2
									else
										parent3 = remote.Parent
										v7.LegacyRemote = remote
										v7.LegacyParent = parent3
									end

									updateSkillAim = tbl2.updateSkillAim
									v9 = updateSkillAim(v7)
									if v9 then
										return v9
									end
									clearAimLease = tbl2.clearAimLease
									clearAimLease(arg)
									return nil
								end
							end

							return nil
						end

						return nil
					end

					return nil
				end

				return nil
			end

			if flag then
				if arg ~= "Skill" then
					return v7.Value
				end
				updateSkillAim = tbl2.updateSkillAim
				v9 = updateSkillAim(v7)
				if v9 then
					return v9
				end
				clearAimLease = tbl2.clearAimLease
				clearAimLease(arg)
				return nil
			end

			if flag4 then
				if arg ~= "Skill" then
					return v7.Value
				end
				updateSkillAim = tbl2.updateSkillAim
				v9 = updateSkillAim(v7)
				if v9 then
					return v9
				end
				clearAimLease = tbl2.clearAimLease
				clearAimLease(arg)
				return nil
			end

			if arg ~= "Skill" then
				return nil
			end

			if remote.Parent then
				if remote ~= v7.Remote then
					if remote ~= v7.LegacyRemote then
						if remote.Name ~= "RemoteEvent" then
							if remote.Name ~= "LegacyRemoteEvent" then
								return nil
							end
							v8 = v7.Tool:FindFirstChild(remote.Name, true)
							if v8 ~= remote then
								return nil
							end

							if v8:IsA("RemoteEvent") then
								if remote.Name ~= "LegacyRemoteEvent" then
									parent2 = remote.Parent
									v7.Remote = remote
									v7.RemoteParent = parent2
								else
									parent3 = remote.Parent
									v7.LegacyRemote = remote
									v7.LegacyParent = parent3
								end

								v9 = tbl2.updateSkillAim(v7)
								if v9 then
									return v9
								end
								tbl2.clearAimLease(arg)
								return nil
							end
						else
							v10 = v7.Tool:FindFirstChild(remote.Name, true)
							if v10 ~= remote then
								return nil
							end

							if v10:IsA("RemoteEvent") then
								if remote.Name ~= "LegacyRemoteEvent" then
									parent2 = remote.Parent
									v7.Remote = remote
									v7.RemoteParent = parent2
								else
									parent3 = remote.Parent
									v7.LegacyRemote = remote
									v7.LegacyParent = parent3
								end

								v9 = tbl2.updateSkillAim(v7)
								if v9 then
									return v9
								end
								tbl2.clearAimLease(arg)
								return nil
							end
						end

						return nil
					end

					return nil
				end

				return nil
			end

			return nil
		end
	end

	return nil
end

tbl2.refreshSeaSkillAim = function()
	local v6 = fn11()
	local leviathanCombat = tbl2.leviathanCombat
	local owner, v7, v8, str, autoDestroyIdk, destroyIDKTarget, v9, aimLeases, skill, owner2, clearAimLease, autoSeaEvent, seaSkillTarget, setAimLease, cFrame

	if leviathanCombat then
		owner = leviathanCombat.Owner
		local enabled, autoSeaEvent2, enabled2

		if owner then
			if v6 then
				local enabled3 = v6.Enabled
				local v10 = enabled3[owner]

				if v10 then
					if leviathanCombat then
						local leviathanHitbox = tbl2.leviathanHitbox
						local target = leviathanCombat.Target
						local hitbox = leviathanCombat.Hitbox
						v7 = leviathanHitbox(target, hitbox)

						if v7 then
							local cFrame2 = v7.CFrame
							leviathanCombat.Aim = cFrame2
							local setAimLease2 = tbl2.setAimLease
							local aim = leviathanCombat.Aim
							local target2 = leviathanCombat.Target
							return setAimLease2("Skill", aim, target2, owner)
						end
					end

					return false
				end

				v8 = fn11()

				if v8 then
					enabled = v8.Enabled
					autoSeaEvent2 = enabled["Auto Sea Event"]

					if autoSeaEvent2 then
						str = "Auto Sea Event"
					else
						enabled2 = v8.Enabled
						autoDestroyIdk = enabled2["Auto Destroy IDK"]
						str = nil

						if autoDestroyIdk then
							str = "Auto Destroy IDK"
						end
					end

					if str ~= "Auto Sea Event" then
						destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
						v9 = fn7(destroyIDKTarget)

						if not v9 then
							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end

						if not str then
							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					else
						destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
						v9 = fn7(destroyIDKTarget)

						if not v9 then
							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					end
				else
					autoSeaEvent = Settings["Auto Sea Event"]
					str = nil

					if autoSeaEvent then
						seaSkillTarget = tbl2.seaSkillTarget
						str = nil

						if seaSkillTarget then
							str = "Auto Sea Event"
							destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
							v9 = fn7(destroyIDKTarget)

							if v9 then
								setAimLease = tbl2.setAimLease
								cFrame = v9.CFrame
								return setAimLease("Skill", cFrame, destroyIDKTarget, str)
							end

							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					end

					if str ~= "Auto Sea Event" then
						destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
						v9 = fn7(destroyIDKTarget)

						if v9 then
							if str then
								setAimLease = tbl2.setAimLease
								cFrame = v9.CFrame
								return setAimLease("Skill", cFrame, destroyIDKTarget, str)
							end
						end
					else
						destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
						v9 = fn7(destroyIDKTarget)

						if v9 then
							setAimLease = tbl2.setAimLease
							cFrame = v9.CFrame
							return setAimLease("Skill", cFrame, destroyIDKTarget, str)
						end
					end

					aimLeases = tbl2.aimLeases
					skill = aimLeases.Skill

					if skill then
						owner2 = skill.Owner

						if owner2 == str then
							clearAimLease = tbl2.clearAimLease
							clearAimLease("Skill")
							return false
						end
					end

					return false
				end
			else
				v8 = fn11()

				if not v8 then
					autoSeaEvent = Settings["Auto Sea Event"]
					str = nil

					if autoSeaEvent then
						seaSkillTarget = tbl2.seaSkillTarget
						str = nil

						if seaSkillTarget then
							str = "Auto Sea Event"
							destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
							v9 = fn7(destroyIDKTarget)

							if v9 then
								setAimLease = tbl2.setAimLease
								cFrame = v9.CFrame
								return setAimLease("Skill", cFrame, destroyIDKTarget, str)
							end

							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					end

					if str ~= "Auto Sea Event" then
						destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
						v9 = fn7(destroyIDKTarget)

						if v9 then
							if str then
								setAimLease = tbl2.setAimLease
								cFrame = v9.CFrame
								return setAimLease("Skill", cFrame, destroyIDKTarget, str)
							end
						end
					else
						destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
						v9 = fn7(destroyIDKTarget)

						if v9 then
							setAimLease = tbl2.setAimLease
							cFrame = v9.CFrame
							return setAimLease("Skill", cFrame, destroyIDKTarget, str)
						end
					end

					aimLeases = tbl2.aimLeases
					skill = aimLeases.Skill

					if skill then
						owner2 = skill.Owner

						if owner2 == str then
							clearAimLease = tbl2.clearAimLease
							clearAimLease("Skill")
							return false
						end
					end

					return false
				end

				enabled = v8.Enabled
				autoSeaEvent2 = enabled["Auto Sea Event"]

				if autoSeaEvent2 then
					str = "Auto Sea Event"
				else
					enabled2 = v8.Enabled
					autoDestroyIdk = enabled2["Auto Destroy IDK"]
					str = nil

					if autoDestroyIdk then
						str = "Auto Destroy IDK"
					end
				end

				if str ~= "Auto Sea Event" then
					destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
					v9 = fn7(destroyIDKTarget)

					if not v9 then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end

					if not str then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				else
					destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
					v9 = fn7(destroyIDKTarget)

					if not v9 then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				end
			end
		else
			owner = "Auto Attack Leviathan"

			if v6 then
				if v6.Enabled[owner] then
					if leviathanCombat then
						v7 = tbl2.leviathanHitbox(leviathanCombat.Target, leviathanCombat.Hitbox)
						if v7 then
							leviathanCombat.Aim = v7.CFrame
							return tbl2.setAimLease("Skill", leviathanCombat.Aim, leviathanCombat.Target, owner)
						end
					end

					return false
				end

				v8 = fn11()

				if not v8 then
					autoSeaEvent = Settings["Auto Sea Event"]
					str = nil

					if autoSeaEvent then
						seaSkillTarget = tbl2.seaSkillTarget
						str = nil

						if seaSkillTarget then
							str = "Auto Sea Event"
							destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
							v9 = fn7(destroyIDKTarget)

							if v9 then
								setAimLease = tbl2.setAimLease
								cFrame = v9.CFrame
								return setAimLease("Skill", cFrame, destroyIDKTarget, str)
							end

							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					end

					if str ~= "Auto Sea Event" then
						destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
						v9 = fn7(destroyIDKTarget)

						if v9 then
							if str then
								setAimLease = tbl2.setAimLease
								cFrame = v9.CFrame
								return setAimLease("Skill", cFrame, destroyIDKTarget, str)
							end
						end
					else
						destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
						v9 = fn7(destroyIDKTarget)

						if v9 then
							setAimLease = tbl2.setAimLease
							cFrame = v9.CFrame
							return setAimLease("Skill", cFrame, destroyIDKTarget, str)
						end
					end

					aimLeases = tbl2.aimLeases
					skill = aimLeases.Skill

					if skill then
						owner2 = skill.Owner

						if owner2 == str then
							clearAimLease = tbl2.clearAimLease
							clearAimLease("Skill")
							return false
						end
					end

					return false
				end

				enabled = v8.Enabled
				autoSeaEvent2 = enabled["Auto Sea Event"]

				if autoSeaEvent2 then
					str = "Auto Sea Event"
				else
					enabled2 = v8.Enabled
					autoDestroyIdk = enabled2["Auto Destroy IDK"]
					str = nil

					if autoDestroyIdk then
						str = "Auto Destroy IDK"
					end
				end

				if str ~= "Auto Sea Event" then
					destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
					v9 = fn7(destroyIDKTarget)

					if not v9 then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end

					if not str then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				else
					destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
					v9 = fn7(destroyIDKTarget)

					if not v9 then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				end
			else
				v8 = fn11()

				if v8 then
					enabled = v8.Enabled
					autoSeaEvent2 = enabled["Auto Sea Event"]

					if autoSeaEvent2 then
						str = "Auto Sea Event"
					else
						enabled2 = v8.Enabled
						autoDestroyIdk = enabled2["Auto Destroy IDK"]
						str = nil

						if autoDestroyIdk then
							str = "Auto Destroy IDK"
						end
					end

					if str ~= "Auto Sea Event" then
						destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
						v9 = fn7(destroyIDKTarget)

						if not v9 then
							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end

						if not str then
							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					else
						destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
						v9 = fn7(destroyIDKTarget)

						if not v9 then
							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					end
				else
					autoSeaEvent = Settings["Auto Sea Event"]
					str = nil

					if autoSeaEvent then
						seaSkillTarget = tbl2.seaSkillTarget
						str = nil

						if seaSkillTarget then
							str = "Auto Sea Event"
							destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
							v9 = fn7(destroyIDKTarget)

							if v9 then
								setAimLease = tbl2.setAimLease
								cFrame = v9.CFrame
								return setAimLease("Skill", cFrame, destroyIDKTarget, str)
							end

							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					end

					if str ~= "Auto Sea Event" then
						destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
						v9 = fn7(destroyIDKTarget)

						if not v9 then
							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end

						if not str then
							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					else
						destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
						v9 = fn7(destroyIDKTarget)

						if not v9 then
							aimLeases = tbl2.aimLeases
							skill = aimLeases.Skill

							if skill then
								owner2 = skill.Owner

								if owner2 == str then
									clearAimLease = tbl2.clearAimLease
									clearAimLease("Skill")
									return false
								end
							end

							return false
						end
					end
				end
			end
		end
	else
		owner = "Auto Attack Leviathan"

		if v6 then
			if v6.Enabled[owner] then
				if leviathanCombat then
					v7 = tbl2.leviathanHitbox(leviathanCombat.Target, leviathanCombat.Hitbox)
					if v7 then
						leviathanCombat.Aim = v7.CFrame
						return tbl2.setAimLease("Skill", leviathanCombat.Aim, leviathanCombat.Target, owner)
					end
				end

				return false
			end

			v8 = fn11()

			if not v8 then
				autoSeaEvent = Settings["Auto Sea Event"]
				str = nil

				if autoSeaEvent then
					seaSkillTarget = tbl2.seaSkillTarget
					str = nil

					if seaSkillTarget then
						str = "Auto Sea Event"
						destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
						v9 = fn7(destroyIDKTarget)

						if v9 then
							setAimLease = tbl2.setAimLease
							cFrame = v9.CFrame
							return setAimLease("Skill", cFrame, destroyIDKTarget, str)
						end

						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				end

				if str ~= "Auto Sea Event" then
					destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
					v9 = fn7(destroyIDKTarget)

					if v9 then
						if str then
							setAimLease = tbl2.setAimLease
							cFrame = v9.CFrame
							return setAimLease("Skill", cFrame, destroyIDKTarget, str)
						end
					end
				else
					destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
					v9 = fn7(destroyIDKTarget)

					if v9 then
						setAimLease = tbl2.setAimLease
						cFrame = v9.CFrame
						return setAimLease("Skill", cFrame, destroyIDKTarget, str)
					end
				end

				aimLeases = tbl2.aimLeases
				skill = aimLeases.Skill

				if skill then
					owner2 = skill.Owner

					if owner2 == str then
						clearAimLease = tbl2.clearAimLease
						clearAimLease("Skill")
						return false
					end
				end

				return false
			end

			if v8.Enabled["Auto Sea Event"] then
				str = "Auto Sea Event"
			else
				autoDestroyIdk = v8.Enabled["Auto Destroy IDK"]
				str = nil

				if autoDestroyIdk then
					str = "Auto Destroy IDK"
				end
			end

			if str ~= "Auto Sea Event" then
				destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
				v9 = fn7(destroyIDKTarget)

				if not v9 then
					aimLeases = tbl2.aimLeases
					skill = aimLeases.Skill

					if skill then
						owner2 = skill.Owner

						if owner2 == str then
							clearAimLease = tbl2.clearAimLease
							clearAimLease("Skill")
							return false
						end
					end

					return false
				end

				if not str then
					aimLeases = tbl2.aimLeases
					skill = aimLeases.Skill

					if skill then
						owner2 = skill.Owner

						if owner2 == str then
							clearAimLease = tbl2.clearAimLease
							clearAimLease("Skill")
							return false
						end
					end

					return false
				end
			else
				destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
				v9 = fn7(destroyIDKTarget)

				if not v9 then
					aimLeases = tbl2.aimLeases
					skill = aimLeases.Skill

					if skill then
						owner2 = skill.Owner

						if owner2 == str then
							clearAimLease = tbl2.clearAimLease
							clearAimLease("Skill")
							return false
						end
					end

					return false
				end
			end
		else
			v8 = fn11()

			if v8 then
				if v8.Enabled["Auto Sea Event"] then
					str = "Auto Sea Event"
				else
					autoDestroyIdk = v8.Enabled["Auto Destroy IDK"]
					str = nil

					if autoDestroyIdk then
						str = "Auto Destroy IDK"
					end
				end

				if str ~= "Auto Sea Event" then
					destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
					v9 = fn7(destroyIDKTarget)

					if not v9 then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end

					if not str then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				else
					destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
					v9 = fn7(destroyIDKTarget)

					if not v9 then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				end
			else
				autoSeaEvent = Settings["Auto Sea Event"]
				str = nil

				if autoSeaEvent then
					seaSkillTarget = tbl2.seaSkillTarget
					str = nil

					if seaSkillTarget then
						str = "Auto Sea Event"
						destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
						v9 = fn7(destroyIDKTarget)
						if v9 then
							return tbl2.setAimLease("Skill", v9.CFrame, destroyIDKTarget, str)
						end
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				end

				if str ~= "Auto Sea Event" then
					destroyIDKTarget = str == "Auto Destroy IDK" and tbl2.destroyIDKTarget
					v9 = fn7(destroyIDKTarget)

					if not v9 then
						aimLeases = tbl2.aimLeases
						skill = aimLeases.Skill

						if skill then
							owner2 = skill.Owner

							if owner2 == str then
								clearAimLease = tbl2.clearAimLease
								clearAimLease("Skill")
								return false
							end
						end

						return false
					end

					if not str then
						skill = tbl2.aimLeases.Skill

						if skill then
							if skill.Owner == str then
								tbl2.clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				else
					destroyIDKTarget = tbl2.seaSkillTarget or str == "Auto Destroy IDK"
					v9 = fn7(destroyIDKTarget)

					if not v9 then
						skill = tbl2.aimLeases.Skill

						if skill then
							if skill.Owner == str then
								tbl2.clearAimLease("Skill")
								return false
							end
						end

						return false
					end
				end
			end
		end
	end

	return tbl2.setAimLease("Skill", v9.CFrame, destroyIDKTarget, str)
end

local genv2 = getgenv()
local genv3 = getgenv()
genv2.AimPos = nil
genv3.M1Position = nil

if tbl2.aimCleanupConnection then
	tbl2.aimCleanupConnection:Disconnect()
end

local n7 = 0

tbl2.aimCleanupConnection = game:GetService("RunService").Heartbeat:Connect(function(deltaTime)
	n7 += deltaTime

	if not (n7 < 0.1) then
		n7 = 0

		if Settings then
			if Settings["Auto Aimbot"] == true then
				if tbl2.refreshPlayerSkillAim then
					pcall(tbl2.refreshPlayerSkillAim)
				end
			end
		end

		local Skill = tbl2.validAimLease("Skill")

		if Skill then
			if not tbl2.updateSkillAim(Skill) then
				tbl2.clearAimLease("Skill")
			end
		end

		tbl2.validAimLease("M1")
		return
	end
end)

SaveSettings = function(arg, arg2, arg3)
	local v6, v7, v8, refreshWorkerLifecycle, refreshWorkerLifecycle2, validAimLease, validAimLease2

	if arg3 ~= nil then
		Settings[arg] = Settings[arg] or {}
		Settings[arg][arg2] = arg3

		if arg3 ~= nil then
			v6 = isfolder
			v7 = FolderName
		else
			fn26(arg, arg2)
			local syncAimInterception = tbl2.syncAimInterception

			if syncAimInterception then
				if arg ~= "Auto Aimbot" then
					if arg ~= "Auto Aimbot Gun" then
						if arg2 ~= false then
							v8 = tbl2
							refreshWorkerLifecycle = v8.refreshWorkerLifecycle

							if refreshWorkerLifecycle then
								refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
								refreshWorkerLifecycle2(arg, arg2)
							end

							v6 = isfolder
							v7 = FolderName
						else
							validAimLease = tbl2.validAimLease
							validAimLease("Skill")
							validAimLease2 = tbl2.validAimLease
							validAimLease2("M1")
							v8 = tbl2
							refreshWorkerLifecycle = v8.refreshWorkerLifecycle

							if refreshWorkerLifecycle then
								refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
								refreshWorkerLifecycle2(arg, arg2)
							end

							v6 = isfolder
							v7 = FolderName
						end
					else
						local syncAimInterception2 = tbl2.syncAimInterception
						syncAimInterception2(arg)

						if arg2 ~= false then
							v8 = tbl2
							refreshWorkerLifecycle = v8.refreshWorkerLifecycle

							if refreshWorkerLifecycle then
								refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
								refreshWorkerLifecycle2(arg, arg2)
							end

							v6 = isfolder
							v7 = FolderName
						else
							validAimLease = tbl2.validAimLease
							validAimLease("Skill")
							validAimLease2 = tbl2.validAimLease
							validAimLease2("M1")
							v8 = tbl2
							refreshWorkerLifecycle = v8.refreshWorkerLifecycle

							if refreshWorkerLifecycle then
								refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
								refreshWorkerLifecycle2(arg, arg2)
							end

							v6 = isfolder
							v7 = FolderName
						end
					end
				else
					local syncAimInterception2 = tbl2.syncAimInterception
					syncAimInterception2(arg)

					if arg2 == false then
						local validAimLease3 = tbl2.validAimLease
						validAimLease3("Skill")
						local validAimLease4 = tbl2.validAimLease
						validAimLease4("M1")
					end

					v8 = tbl2
					refreshWorkerLifecycle = v8.refreshWorkerLifecycle

					if refreshWorkerLifecycle then
						refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
						refreshWorkerLifecycle2(arg, arg2)
					end

					v6 = isfolder
					v7 = FolderName
				end
			elseif arg2 ~= false then
				v8 = tbl2
				refreshWorkerLifecycle = v8.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
				end

				v6 = isfolder
				v7 = FolderName
			else
				validAimLease = tbl2.validAimLease
				validAimLease("Skill")
				validAimLease2 = tbl2.validAimLease
				validAimLease2("M1")
				v8 = tbl2
				refreshWorkerLifecycle = v8.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
				end

				v6 = isfolder
				v7 = FolderName
			end
		end
	elseif arg ~= nil then
		Settings[arg] = arg2

		if arg3 ~= nil then
			v6 = isfolder
			v7 = FolderName
		else
			fn26(arg, arg2)

			if tbl2.syncAimInterception then
				if arg ~= "Auto Aimbot" then
					if arg ~= "Auto Aimbot Gun" then
						if arg2 ~= false then
							v8 = tbl2
							refreshWorkerLifecycle = v8.refreshWorkerLifecycle

							if refreshWorkerLifecycle then
								refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
								refreshWorkerLifecycle2(arg, arg2)
							end

							v6 = isfolder
							v7 = FolderName
						else
							validAimLease = tbl2.validAimLease
							validAimLease("Skill")
							validAimLease2 = tbl2.validAimLease
							validAimLease2("M1")
							v8 = tbl2
							refreshWorkerLifecycle = v8.refreshWorkerLifecycle

							if refreshWorkerLifecycle then
								refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
								refreshWorkerLifecycle2(arg, arg2)
							end

							v6 = isfolder
							v7 = FolderName
						end
					else
						tbl2.syncAimInterception(arg)

						if arg2 ~= false then
							v8 = tbl2
							refreshWorkerLifecycle = v8.refreshWorkerLifecycle

							if refreshWorkerLifecycle then
								refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
								refreshWorkerLifecycle2(arg, arg2)
							end

							v6 = isfolder
							v7 = FolderName
						else
							validAimLease = tbl2.validAimLease
							validAimLease("Skill")
							validAimLease2 = tbl2.validAimLease
							validAimLease2("M1")
							v8 = tbl2
							refreshWorkerLifecycle = v8.refreshWorkerLifecycle

							if refreshWorkerLifecycle then
								refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
								refreshWorkerLifecycle2(arg, arg2)
							end

							v6 = isfolder
							v7 = FolderName
						end
					end
				else
					tbl2.syncAimInterception(arg)

					if arg2 == false then
						tbl2.validAimLease("Skill")
						tbl2.validAimLease("M1")
					end

					v8 = tbl2
					refreshWorkerLifecycle = v8.refreshWorkerLifecycle

					if refreshWorkerLifecycle then
						refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
						refreshWorkerLifecycle2(arg, arg2)
					end

					v6 = isfolder
					v7 = FolderName
				end
			elseif arg2 ~= false then
				v8 = tbl2
				refreshWorkerLifecycle = v8.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
				end

				v6 = isfolder
				v7 = FolderName
			else
				validAimLease = tbl2.validAimLease
				validAimLease("Skill")
				validAimLease2 = tbl2.validAimLease
				validAimLease2("M1")
				v8 = tbl2
				refreshWorkerLifecycle = v8.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
				end

				v6 = isfolder
				v7 = FolderName
			end
		end
	elseif arg3 ~= nil then
		v6 = isfolder
		v7 = FolderName
	else
		fn26(arg, arg2)

		if tbl2.syncAimInterception then
			if arg ~= "Auto Aimbot" then
				if arg ~= "Auto Aimbot Gun" then
					if arg2 ~= false then
						v8 = tbl2
						refreshWorkerLifecycle = v8.refreshWorkerLifecycle

						if refreshWorkerLifecycle then
							refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
							refreshWorkerLifecycle2(arg, arg2)
						end

						v6 = isfolder
						v7 = FolderName
					else
						validAimLease = tbl2.validAimLease
						validAimLease("Skill")
						validAimLease2 = tbl2.validAimLease
						validAimLease2("M1")
						v8 = tbl2
						refreshWorkerLifecycle = v8.refreshWorkerLifecycle

						if refreshWorkerLifecycle then
							refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
							refreshWorkerLifecycle2(arg, arg2)
						end

						v6 = isfolder
						v7 = FolderName
					end
				else
					tbl2.syncAimInterception(arg)

					if arg2 ~= false then
						v8 = tbl2
						refreshWorkerLifecycle = v8.refreshWorkerLifecycle

						if refreshWorkerLifecycle then
							refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
							refreshWorkerLifecycle2(arg, arg2)
						end

						v6 = isfolder
						v7 = FolderName
					else
						tbl2.validAimLease("Skill")
						tbl2.validAimLease("M1")
						v8 = tbl2
						refreshWorkerLifecycle = v8.refreshWorkerLifecycle

						if refreshWorkerLifecycle then
							refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
							refreshWorkerLifecycle2(arg, arg2)
						end

						v6 = isfolder
						v7 = FolderName
					end
				end
			else
				tbl2.syncAimInterception(arg)

				if arg2 == false then
					tbl2.validAimLease("Skill")
					tbl2.validAimLease("M1")
				end

				v8 = tbl2
				refreshWorkerLifecycle = v8.refreshWorkerLifecycle

				if refreshWorkerLifecycle then
					refreshWorkerLifecycle2 = tbl2.refreshWorkerLifecycle
					refreshWorkerLifecycle2(arg, arg2)
				end

				v6 = isfolder
				v7 = FolderName
			end
		elseif arg2 ~= false then
			if tbl2.refreshWorkerLifecycle then
				tbl2.refreshWorkerLifecycle(arg, arg2)
			end

			v6 = isfolder
			v7 = FolderName
		else
			tbl2.validAimLease("Skill")
			tbl2.validAimLease("M1")

			if tbl2.refreshWorkerLifecycle then
				tbl2.refreshWorkerLifecycle(arg, arg2)
			end

			v6 = isfolder
			v7 = FolderName
		end
	end

	if not v6(v7) then
		makefolder(FolderName)
	end

	local v9 = writefile
	local str = FolderName .. "/" .. SaveFileName
	local v10 = HttpService
	v9(str, HttpService.JSONEncode(v10, Settings))
end

if getgenv().Config then
	local n8 = _zv_vm_snapshot2_1 // _zv_vm_snapshot1_2
	Settings = getgenv().Config
	SaveSettings()
	_zv_vm_snapshot1_2 = 1633547207
	_zv_vm_snapshot2_1 = n8 + 1002311646
end

ReadSetting = function()
	local function fn29()
		if not isfolder(FolderName) then
			makefolder(FolderName)
		end

		local str = FolderName .. "/" .. SaveFileName
		local ok, result = pcall(readfile, str)

		if ok then
			local v6 = HttpService
			local v7 = HttpService.JSONDecode(v6, result)
			if type(v7) ~= "table" then
				error("Invalid settings", 0)
				return v7
			end
			return v7
		end

		local ok2, result2 = pcall(readfile, "Banana Cat Hub/" .. SaveFileName)

		if not ok2 then
			error(result, 0)
		end

		local v6 = HttpService
		local v7 = HttpService.JSONDecode(v6, result2)

		if type(v7) ~= "table" then
			error("Invalid legacy settings", 0)
		end

		writefile(str, result2)
		return v7
	end

	local v6, v7 = tbl2.protectedCall(fn29)
	if v6 then
		return v7
	end
	SaveSettings()
	local v8, v9 = tbl2.protectedCall(fn29)
	if v8 then
		return v9
	end
	error("[Teddy Hub] Failed to read settings after saving defaults: " .. tostring(v9), 0)
	return v9
end

Settings = ReadSetting()

if Settings["Walk On Water"] == nil then
	if Settings["Walk On Water "] ~= nil then
		Settings["Walk On Water"] = Settings["Walk On Water "] == true
		Settings["Walk On Water "] = nil
		SaveSettings("Walk On Water", Settings["Walk On Water"])
	end
end

local v6 = Settings
getgenv().Settings = v6

PrepareMultiSelectList = function(arg, arg2, arg3)
	local tbl10 = {}

	for k in tbl2.iteratePairs(arg) do
		local v7

		if arg2 then
			v7 = arg2[k]
			if v7 ~= nil then
				tbl10[k] = v7
				continue
			end
			local exitTo2 = nil

			while true do
				if arg3 then
					tbl10[k] = true
					error("devirt: loop not recognized")

					if t48_27_1[1] then
						k = t48_27_1[2]
						local exitTo = nil

						while true do
							local v8 = arg2[k]

							if v8 ~= nil then
								tbl10[k] = v8
								error("devirt: loop not recognized")
								if t51_32_1[1] then
									k = t51_32_1[2]
									continue
								end
								break
							else
								exitTo = 1
								break
							end
						end

						if exitTo == 1 then
							continue
						end
						break
					end

					break
				else
					exitTo2 = 1
					break
				end
			end

			if exitTo2 ~= 1 then
				break
			end
		else
			v7 = arg2
			if v7 ~= nil then
				tbl10[k] = v7
				continue
			end
			local exitTo4 = nil

			while true do
				if arg3 then
					tbl10[k] = true
					error("devirt: loop not recognized")

					if t48_69_1[1] then
						k = t48_69_1[2]
						local exitTo3 = nil

						while true do
							local v8 = arg2

							if v8 ~= nil then
								tbl10[k] = v8
								error("devirt: loop not recognized")
								if t51_75_1[1] then
									k = t51_75_1[2]
									continue
								end
								break
							else
								exitTo3 = 1
								break
							end
						end

						if exitTo3 == 1 then
							continue
						end
						break
					end

					break
				else
					exitTo4 = 1
					break
				end
			end

			if exitTo4 ~= 1 then
				break
			end
		end

		tbl10[k] = false
	end

	return tbl10
end

local function fn29(arg, arg2)
	if type(Settings[arg]) ~= "table" then
		Settings[arg] = {}
	end

	local v7 = tbl2

	for _, v8 in v7.iterateArray(arg2) do
		if Settings[arg][v8] ~= nil then
			continue
		end
		Settings[arg][v8] = true
		error("devirt: loop not recognized (at 145:85)")
	end
end

EnsureAllTrueDefaults = fn29

repeat
	wait()
until game:FindFirstChild("CoreGui")

repeat
	wait()
until not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen")

while true do
	wait()
	if not game:IsLoaded() then
		continue
	end

	if game.Players.LocalPlayer:FindFirstChild("DataLoaded") then
		break
	end
end

local flag = false

tbl2.virtualKeyboardBlocked = function()
	return flag
end

local function fn30(arg, arg2, arg3, arg4)
	local function fn31()
		local function fn32()
			local VirtualInputManager = game:GetService("VirtualInputManager")
			local v7 = VirtualInputManager
			VirtualInputManager.SendKeyEvent(v7, arg, arg2, false, arg3 or game)
		end

		return 233113454, pcall(fn32)
	end

	local v7, v8, v9 = fn31(69200310)
	if v8 then
		return true
	end
	local str = tostring(v9):lower()

	if str:find("lacking capability", 1, true) then
		if str:find("robloxscript", 1, true) then
			tbl2.restoreThreadCapabilities()
			local v10 = bit32.bxor(v7, 167440088)
			local v11, v12
			v11, v12, v9 = fn31(v10)
			local str2, v13

			if bit32.bxor(v11, 131419542) ~= 148326623 then
				if not v12 then
					str2 = tostring(v9):lower()

					if str2:find("lacking capability", 1, true) then
						if str2:find("robloxscript", 1, true) then
							if not flag then
								flag = true

								if not arg4 then
									v13 = warn
									if v11 == 330567405 then
										return true
									end
									v13("[Teddy Hub] Virtual keyboard input is unavailable on this client. Use the required keys manually.")
									return false
								end
							end

							return false
						end
					end

					error(v9, 0)
					return
				end

				return true
			else
				bit32.bxor(v11, 235974983)
				if v12 then
					return true
				end
				str2 = tostring(v9):lower()

				if str2:find("lacking capability", 1, true) then
					if str2:find("robloxscript", 1, true) then
						if not flag then
							flag = true

							if not arg4 then
								v13 = warn
								if v11 == 330567405 then
									return true
								end
								v13("[Teddy Hub] Virtual keyboard input is unavailable on this client. Use the required keys manually.")
								return false
							end
						end

						return false
					end
				end
			end
		end
	end

	error(v9, 0)
end

tbl2.withVirtualKey = function(arg, arg2, arg3, arg4)
	if flag then
		return false
	end

	if fn30(true, arg, arg3, arg4) then
		local ok, result

		if arg2 then
			local ok2, result2 = pcall(arg2)
			ok, result = pcall(fn30, false, arg, arg3, arg4)

			if ok2 then
				if ok then
					return result
				end
			else
				error(result2, 0)
				if ok then
					return result
				end
			end
		else
			ok, result = pcall(fn30, false, arg, arg3, arg4)
			if ok then
				return result
			end
		end

		error(result, 0)
		return result
	end

	return false
end

tbl2.requestCharacterJump = function()
	local v7
	v7, v7 = fn5()

	if v7 then
		if fn12() then
			v7.Jump = true
			return
		end
	end
end

FireButton = function(selectedObject)
	if tbl2.virtualKeyboardBlocked() then
		return
	end
	local GuiService = game:GetService("GuiService")
	local selectedObject2 = GuiService.SelectedObject
	local selectable = selectedObject.Selectable
	selectedObject.Selectable = true
	GuiService.SelectedObject = selectedObject

	if tbl2.withVirtualKey("Return", nil, selectedObject) then
		selectedObject.Activated:Connect(fn21(function()
			game:GetService("GuiService").SelectedObject = nil
		end))

		return
	end

	GuiService.SelectedObject = selectedObject2
	selectedObject.Selectable = selectable
end

repeat
	wait()
until game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main")

local mainMinimal = game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") or game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main")

repeat
	wait()
until mainMinimal:FindFirstChild("ChooseTeam")

while true do
	task.wait()

	tbl2.protectedCall(function()
		if Settings["Select Team"] ~= "Pirate" then
			FireButton(game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"].ChooseTeam.Container.Marines.Frame.TextButton)
			wait(1)
			return
		end

		FireButton(game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"].ChooseTeam.Container.Pirates.Frame.TextButton)
		wait(1)
	end)

	if game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") then
		if game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"]:FindFirstChild("ChooseTeam") then
			if not game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"]:WaitForChild("ChooseTeam").Visible then
				break
			end
		end
	end

	if game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("Main") then
		if game:GetService("Players").LocalPlayer.PlayerGui.Main:FindFirstChild("ChooseTeam") then
			if not game:GetService("Players").LocalPlayer.PlayerGui.Main:WaitForChild("ChooseTeam").Visible then
				break
			end
		end
	end
end

game:GetService("GuiService").SelectedObject = nil

while true do
	wait()
	if not game:IsLoaded() then
		continue
	end

	if game.Players.LocalPlayer then
		break
	end
end

repeat
	wait()
until game:FindFirstChild("CoreGui")

getgenv().ExploitReq = fn()

if getgenv().LoadScript then
	return print("Double UI")
end

local genv4 = getgenv()
local n8 = n5 + _zv_vm_snapshot2_1
local n9 = n8 % 4294967296 - n8 % 4294967296 % 1
local checkPlaceId

if game.PlaceId ~= 100117331123089 then
	checkPlaceId = 7449423635
else
	checkPlaceId = 100117331123089
end

genv4.CheckPlaceId = checkPlaceId
local genv5 = getgenv()
local checkPlaceId2

if game.PlaceId ~= 4442272183 then
	checkPlaceId2 = 79091703265657
else
	checkPlaceId2 = 4442272183
end

genv5.CheckPlaceId2 = checkPlaceId2
local genv6 = getgenv()
local checkPlaceId3

if game.PlaceId ~= 2753915549 then
	checkPlaceId3 = 85211729168715
else
	checkPlaceId3 = 2753915549
end

genv6.CheckPlaceId3 = checkPlaceId3
getgenv().LoadScript = true
tbl2.localPlayer = nil
local localPlayer = game.Players.LocalPlayer
local _zv_vm_snapshot1_3 = _zv_vm_snapshot1_2 // n9
tbl2.localPlayer = localPlayer
local getupvalue = debug.getupvalue
getgenv().getupvalue = getupvalue
local getupvalues = debug.getupvalues
getgenv().getupvalues = getupvalues
wOrigin = game.workspace._WorldOrigin
CommF = game.ReplicatedStorage.Remotes.CommF_
vu = game:GetService("VirtualUser")

game:GetService("Players").LocalPlayer.Idled:connect(function()
	local v7 = vu
	local v8 = v7
	v7.Button2Down(v8, Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
	wait(1)
	local v9 = vu
	local v10 = v9
	v9.Button2Up(v10, Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

local function fn31(arg)
	if type(arg) ~= "string" then
		return nil, "UI source is empty"
	end

	if #arg ~= 0 then
		local str = arg

		local function fn32(arg2, arg3, arg4, arg5)
			local v7 = str
			local v8 = str.find(v7, arg2, 1, true)

			if v8 then
				local v9 = str
				local v10 = str.find(v9, arg4, v8 + #arg2, true)

				if v10 then
					local v11 = str
					local v12 = str.sub(v11, 1, v8 - 1)
					local v13 = str
					str = v12 .. arg5 .. str.sub(v13, v10)
					return 385548642, true
				end
			end

			return bit32.bxor(arg3, 86040039), false, "[Teddy Hub] UI layout patch marker missing: " .. arg2
		end

		local v7, v8, v9 = fn32("PageButton.MouseButton1Click:Connect(function()", 333175941, "for i,v in next, ControlList:GetChildren() do", [[PageButton.MouseButton1Click:Connect(function()
            selectPage(PageContainer)
			]])

		if v8 then
			local v10, v11, v12 = fn32("for _, page in ipairs(MainPage:GetChildren()) do", bit32.bxor(v7, 86040039), "if query ~= \"\" and firstPage", "")

			if v11 then
				str = str:gsub("UIPage:JumpTo%(firstPage%)", "selectPage(firstPage)")

				local v13, v14, v15 = fn32("UIPage.TweenTime = cache.UIColor[\"Tween Animation 1 Speed\"]", bit32.bxor(v10, 86040039), "UIListLayout:GetPropertyChangedSignal(\"AbsoluteContentSize\")", [[UIPage.TweenTime = cache.UIColor["Tween Animation 1 Speed"]
    UIPage.ScrollWheelInputEnabled = false
    UIPage.TouchInputEnabled = false
    UIPage.GamepadInputEnabled = false

    local function selectPage(page)
        if not page or page.Parent ~= MainPage then return end
        if UIPage.CurrentPage ~= page then UIPage:JumpTo(page) end
    end

    local function keepPageAligned()
        local revision = 0
        local function verify()
            revision += 1
            local request = revision
            task.delay(UIPage.TweenTime, function()
                if revision ~= request or not MainPage.Parent or UIPage.Parent ~= MainPage then return end
                local page = UIPage.CurrentPage
                if not page or not page.Visible or page.Parent ~= MainPage then return end
                if (page.AbsolutePosition - MainPage.AbsolutePosition).Magnitude < 1 then return end
                local animated = UIPage.Animated
                UIPage.Animated = false
                for _, other in ipairs(MainPage:GetChildren()) do
                    if other:IsA("GuiObject") and other ~= page then
                        other.Visible = true
                        UIPage:JumpTo(other)
                        break
                    end
                end
                UIPage:JumpTo(page)
                UIPage.Animated = animated
            end)
        end
        UIPage.Stopped:Connect(verify)
        UIPage:GetPropertyChangedSignal("CurrentPage"):Connect(verify)
        MainPage:GetPropertyChangedSignal("AbsoluteSize"):Connect(verify)
        MainPage:GetPropertyChangedSignal("AbsolutePosition"):Connect(verify)
        local respawn = game:GetService("Players").LocalPlayer.CharacterAdded:Connect(verify)
        MainPage.Destroying:Once(function() respawn:Disconnect() end)
        verify()
    end
    keepPageAligned()

    ]])

				if bit32.bxor(v13, 204101749) ~= 449927447 then
					bit32.bxor(v13, 2623286769)
					if v14 then
						return str, nil
					end
				elseif v14 then
					return str, nil
				end

				return nil, v15
			end

			return nil, v12
		end

		return nil, v9
	end

	return nil, "UI source is empty"
end

local function fn32()
	local n10 = 227781030

	_ = function()
		local v7 = game
		local httpGet = v7.HttpGet
		local v8 = table.pack(httpGet(v7, "https://pastefy.app/xeldeexf/raw"))
		if n10 ~= 74083697 then
			n10 = bit32.bxor(n10, 248187805)
			return table.unpack(v8, 1, v8.n)
		end
		return table.unpack(v8, 1, v8.n)
	end

	error("devirt: symbolic next pc/mode: (r2 Add 1) / 36 (at 36:32)")
end

local ok, uiLibrary = pcall(function()
	local v7 = fn32()
	local v8, v9 = fn31(v7)
	local chunk = nil
	local v10 = nil

	if v8 then
		chunk, v10 = loadstring(v8)

		if not chunk then
			local v11 = warn
			local v12 = tostring
			v9 = v9 or v10
			v11("[Teddy Hub] UI patch skipped, loading upstream UI: " .. v12(v9))
			chunk, v10 = loadstring(v7)
		end
	elseif not chunk then
		warn("[Teddy Hub] UI patch skipped, loading upstream UI: " .. tostring(v9 or v10))
		chunk, v10 = loadstring(v7)
	end

	assert(chunk, v10)
	return chunk()
end)

if not ok then
	error("[Teddy Hub] Failed to load UI: " .. tostring(uiLibrary), 0)
end

if type(uiLibrary) ~= "table" or type(uiLibrary.CreateMain) ~= "function" or type(uiLibrary.CreateNoti) ~= "function" or type(uiLibrary.ToggleUI) ~= "function" or type(uiLibrary.Options) ~= "table" then
	error("[Teddy Hub] Remote UI returned an incompatible library", 0)
end

tbl2.uiLibrary = uiLibrary
Main = tbl2.uiLibrary.CreateMain({ Title = "Teddy Hub", Desc = ": Blox Fruits" })
local TweenService = game:GetService("TweenService")
local tbl10 = {}
tbl10["Logo Image"] = tbl2.uiLibrary.LogoImage
tbl10["Title Text Color"] = Color3.new(0.66666668653488159, 0.3333333432674408, 1)
tbl10["GUI Text Color"] = Color3.new(0.92156863212585449, 0.92156863212585449, 0.90196079015731812)
tbl10["Text Color"] = Color3.new(0.92156863212585449, 0.92156863212585449, 0.90196079015731812)
tbl10["Background 3 Color"] = Color3.new(0.18823529779911041, 0.18823529779911041, 0.21960784494876862)
tbl10["Search Icon Color"] = Color3.new(0.94117647409439087, 0.94117647409439087, 0.90196079015731812)
tbl10["Search Icon Highlight Color"] = Color3.new(1, 0.80784314870834351, 0.10588235408067703)
tbl10["Tween Animation 1 Speed"] = 0.25

local function fn33(arg)
	local tbl11 = {}
	local v7 = math.round(arg.R * 255)
	local v8 = math.round(arg.G * 255)
	local round = math.round
	local b = arg.B
	tbl11[1] = v7
	tbl11[2] = v8

	do
		local values = table.pack(round(b * 255))
		table.move(values, 1, values.n, 3, tbl11)
	end

	return tbl11
end

local notiContainer = nil

local function fn34()
	if notiContainer then
		if notiContainer.Parent then
			if notiContainer.Parent.Parent then
				return notiContainer
			end
		end
	end

	local playerGui = tbl2.localPlayer:WaitForChild("PlayerGui")
	local teddyHubBananaNotifications = playerGui:FindFirstChild("TeddyHubBananaNotifications")

	if teddyHubBananaNotifications then
		if teddyHubBananaNotifications:IsA("ScreenGui") then
			notiContainer = teddyHubBananaNotifications:FindFirstChild("NotiContainer")

			if notiContainer then
				if notiContainer:IsA("Frame") then
					return notiContainer
				end
			end
		end
	end

	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "TeddyHubBananaNotifications"
	screenGui.IgnoreGuiInset = true
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.DisplayOrder = 2147483647
	notiContainer = Instance.new("Frame")
	notiContainer.Name = "NotiContainer"
	notiContainer.AnchorPoint = Vector2.new(1, 1)
	notiContainer.Position = UDim2.new(1, -5, 1, -5)
	notiContainer.Size = UDim2.new(1, -10, 1, -10)
	notiContainer.BackgroundTransparency = 1
	notiContainer.Parent = screenGui
	Instance.new("UISizeConstraint", notiContainer).MaxSize = Vector2.new(350, 100000)
	local uiListLayout = Instance.new("UIListLayout", notiContainer)
	uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
	uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	uiListLayout.Padding = UDim.new(0, 5)
	screenGui.Parent = playerGui
	return notiContainer
end

local function createNoti(arg)
	arg = arg or {}
	local str = tostring(arg.Title or arg.Name or "")
	local description = arg.Description or arg.Desc or arg.Content or arg.Text or ""
	local duration = arg.Duration or arg.Timeshow or arg.ShowTime or arg.Delay or arg.Time or 10
	local frame = Instance.new("Frame")
	local frame2 = Instance.new("Frame")
	local uiCorner = Instance.new("UICorner")
	local frame3 = Instance.new("Frame")
	local imageLabel = Instance.new("ImageLabel")
	local uiCorner2 = Instance.new("UICorner")
	local textLabel = Instance.new("TextLabel")
	local frame4 = Instance.new("Frame")
	local imageLabel2 = Instance.new("ImageLabel")
	local textButton = Instance.new("TextButton")
	local textLabel2 = Instance.new("TextLabel")
	frame.Name = "NotiFrame"
	local v7 = fn34
	frame.Parent = fn34()
	frame.BackgroundColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
	frame.BackgroundTransparency = 1
	frame.ClipsDescendants = true
	frame.Position = UDim2.new(0, 0, 0, 0)
	frame.Size = UDim2.new(1, 0, 0, 0)
	frame.AutomaticSize = Enum.AutomaticSize.Y
	frame.ZIndex = 999999
	frame2.Name = "Noticontainer"
	frame2.Parent = frame
	frame2.Position = UDim2.new(1, 0, 0, 0)
	frame2.Size = UDim2.new(1, 0, 1, 6)
	frame2.AutomaticSize = Enum.AutomaticSize.Y
	frame2.BackgroundColor3 = tbl10["Background 3 Color"]
	frame2.ZIndex = 999999
	uiCorner.CornerRadius = UDim.new(0, 4)
	uiCorner.Parent = frame2
	local uiStroke = Instance.new("UIStroke", frame2)
	uiStroke.Thickness = 1
	uiStroke.Color = Color3.new(0.35294118523597717, 0.35294118523597717, 0.27450981736183167)
	frame3.Name = "Topnoti"
	frame3.Parent = frame2
	frame3.BackgroundColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
	frame3.BackgroundTransparency = 1
	frame3.Position = UDim2.new(0, 0, 0, 5)
	frame3.Size = UDim2.new(1, 0, 0, 25)
	imageLabel.Name = "Ruafimg"
	imageLabel.Parent = frame3
	imageLabel.BackgroundColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
	imageLabel.BackgroundTransparency = 1
	imageLabel.Position = UDim2.new(0, 5, 0, 0)
	imageLabel.Size = UDim2.new(0, 25, 0, 25)
	imageLabel.Image = tbl10["Logo Image"]
	uiCorner2.CornerRadius = UDim.new(1, 0)
	uiCorner2.Name = "RuafimgCorner"
	uiCorner2.Parent = imageLabel
	local v8 = tostring
	local v9 = fn33
	local v10 = v8(fn33(tbl10["Title Text Color"])[1])
	local str2 = tostring(fn33(tbl10["Title Text Color"])[2])
	local v11 = tostring
	local titleTextColor = tbl10["Title Text Color"]
	local str3 = "<font color=\"rgb(" .. (v10 .. "," .. str2 .. "," .. v11(fn33(titleTextColor)[3])) .. ")\">Teddy Hub</font>"
	local str4

	if str ~= "" and str ~= "Teddy Hub" then
		str4 = " " .. str
	else
		str4 = ""
	end

	textLabel.Text = str3 .. str4
	textLabel.Name = "TextLabelNoti"
	textLabel.Parent = frame3
	textLabel.BackgroundColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
	textLabel.BackgroundTransparency = 1
	textLabel.Position = UDim2.new(0, 35, 0, 0)
	textLabel.Size = UDim2.new(1, -35, 1, 0)
	textLabel.Font = Enum.Font.GothamBold
	textLabel.TextSize = 14
	textLabel.TextWrapped = true
	textLabel.TextXAlignment = Enum.TextXAlignment.Left
	textLabel.RichText = true
	textLabel.TextColor3 = tbl10["GUI Text Color"]
	frame4.Name = "CloseContainer"
	frame4.Parent = frame3
	frame4.AnchorPoint = Vector2.new(1, 0.5)
	frame4.BackgroundColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
	frame4.BackgroundTransparency = 1
	frame4.Position = UDim2.new(1, -4, 0.5, 0)
	frame4.Size = UDim2.new(0, 22, 0, 22)
	imageLabel2.Name = "CloseImage"
	imageLabel2.Parent = frame4
	imageLabel2.BackgroundColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
	imageLabel2.BackgroundTransparency = 1
	imageLabel2.Size = UDim2.new(1, 0, 1, 0)
	imageLabel2.Image = "rbxassetid://3926305904"
	imageLabel2.ImageRectOffset = Vector2.new(284, 4)
	imageLabel2.ImageRectSize = Vector2.new(24, 24)
	imageLabel2.ImageColor3 = tbl10["Search Icon Color"]
	textButton.Parent = frame4
	textButton.BackgroundColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
	textButton.BackgroundTransparency = 1
	textButton.Size = UDim2.new(1, 0, 1, 0)
	textButton.Font = Enum.Font.SourceSans
	textButton.Text = ""
	textButton.TextColor3 = Color3.new(0, 0, 0)
	textButton.TextSize = 14
	textLabel2.Name = "TextColor"
	textLabel2.Parent = frame2
	textLabel2.BackgroundColor3 = Color3.new(0.90196079015731812, 0.90196079015731812, 0.90196079015731812)
	textLabel2.BackgroundTransparency = 1
	textLabel2.Position = UDim2.new(0, 10, 0, 35)
	textLabel2.Size = UDim2.new(1, -15, 0, 0)
	textLabel2.Font = Enum.Font.GothamBold
	textLabel2.Text = description
	textLabel2.TextSize = 14
	textLabel2.TextXAlignment = Enum.TextXAlignment.Left
	textLabel2.RichText = true
	textLabel2.TextColor3 = tbl10["Text Color"]
	textLabel2.AutomaticSize = Enum.AutomaticSize.Y
	textLabel2.TextWrapped = true
	local flag2 = false

	local function fn35()
		if flag2 then
			return
		end

		if frame.Parent then
			flag2 = true
			local v12 = TweenService
			TweenService.Create(v12, frame2, TweenInfo.new(tbl10["Tween Animation 1 Speed"]), { Position = UDim2.new(1, 0, 0, 0) }):Play()
			local wait_ = task.wait
			wait_(0.25)
			local v13 = frame
			frame.Destroy(v13)
			return
		end
	end

	local v12 = TweenService
	local create = TweenService.Create
	create(v12, frame2, TweenInfo.new(tbl10["Tween Animation 1 Speed"]), { Position = UDim2.new(0, 0, 0, 0) }):Play()
	local mouseEnter = textButton.MouseEnter
	local v13 = mouseEnter
	local connect = mouseEnter.Connect

	local function fn36()
		local v14 = TweenService
		TweenService.Create(v14, imageLabel2, TweenInfo.new(tbl10["Tween Animation 1 Speed"]), { ImageColor3 = tbl10["Search Icon Highlight Color"] }):Play()
	end

	connect(v13, fn36)
	local mouseLeave = textButton.MouseLeave
	local v14 = mouseLeave
	local connect2 = mouseLeave.Connect

	local function fn37()
		local v15 = TweenService
		local v16 = TweenService.Create(v15, imageLabel2, TweenInfo.new(tbl10["Tween Animation 1 Speed"]), { ImageColor3 = tbl10["Search Icon Color"] })
		v16:Play()
	end

	connect2(v14, fn37)
	textButton.Activated:Connect(fn35)
	task.delay(duration, fn35)
end

tbl2.uiLibrary = table.clone(tbl2.uiLibrary)
tbl2.uiLibrary.CreateNoti = createNoti
print("[Teddy Hub] Loading 01_shop.lua (12%)")

Main.CreatePage({ Page_Name = "Info", Page_Title = "Info" }).CreateSection("Info").CreateButton({ Title = "Copy Discord | Teddy Hub" }, function()
	local set = setclipboard
	local uiLibrary2, createNoti2

	if set then
		if set then
			set("https://discord.gg/Nnmzr26KhY")
			uiLibrary2 = tbl2.uiLibrary
			createNoti2 = uiLibrary2.CreateNoti
			createNoti2({ Title = "Teddy Hub", Desc = "Discord link copied successfully!", ShowTime = 5 })
			return
		end
	else
		set = toclipboard

		if set then
			if set then
				set("https://discord.gg/Nnmzr26KhY")
				uiLibrary2 = tbl2.uiLibrary
				createNoti2 = uiLibrary2.CreateNoti
				createNoti2({ Title = "Teddy Hub", Desc = "Discord link copied successfully!", ShowTime = 5 })
				return
			end
		else
			set = Clipboard

			if set then
				set = Clipboard.set

				if set then
					set("https://discord.gg/Nnmzr26KhY")
					tbl2.uiLibrary.CreateNoti({ Title = "Teddy Hub", Desc = "Discord link copied successfully!", ShowTime = 5 })
					return
				end
			elseif set then
				set("https://discord.gg/Nnmzr26KhY")
				tbl2.uiLibrary.CreateNoti({ Title = "Teddy Hub", Desc = "Discord link copied successfully!", ShowTime = 5 })
				return
			end
		end
	end
end)

PageShop = Main.CreatePage({ Page_Name = "Shop", Page_Title = "Shop" })
local options = tbl2.uiLibrary.Options
getgenv().Options = options
SectionShopMisc = PageShop.CreateSection("Misc Shop")
local n10 = 357794963

local function fn35(arg, arg2, arg3)
	if bit32.bxor(n10, 345661145) ~= 188217395 then
		if not arg then
			if arg3 then
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg2, true)
				return
			end
		end
	else
		n10 = bit32.bxor(n10, 2882545675)

		if not arg then
			if arg3 then
				game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg2, true)
				return
			end
		end
	end

	game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg, arg2, arg3)
end

n10 = 58737820
Remote = fn35
getgenv().tablefruitausea3 = {}
whitelistedfruit = {}
TableDevilFruit = {}

tbl2.readFruitCatalog = function()
	local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("Remotes")

	if remotes then
		local commF = remotes:FindFirstChild("CommF_")

		if commF then
			if commF:IsA("RemoteFunction") then
				local ok2, result = pcall(function()
					return commF:InvokeServer("GetFruits", false)
				end)

				if ok2 then
					if type(result) ~= "table" then
						return nil
					end
					return result
				end

				return nil
			end
		end
	end

	return nil
end

tbl2.loadBaseFruitCatalog = function()
	local v7 = tbl2.readFruitCatalog()

	if v7 then
		local fruitCatalogByName = {}
		local tablefruitausea3 = getgenv().tablefruitausea3

		for _, v8 in pairs(v7) do
			if type(v8) == "table" then
				if type(v8.Name) == "string" then
					if v8.Name ~= "" then
						if type(v8.Price) == "number" then
							local name = v8.Name
							fruitCatalogByName[name] = v8
							TableDevilFruit[name] = false

							if v8.Price >= 1000000 then
								local str = string.split(name, "-")[1] .. " Fruit"

								if not table.find(whitelistedfruit, str) then
									table.insert(whitelistedfruit, str)
								end

								tablefruitausea3[name] = v8.Price
							end
						end
					end
				end
			end
		end

		if next(fruitCatalogByName) ~= nil then
			tablefruitausea3["Dragon (East)-Dragon (East)"] = 15000000
			tablefruitausea3["Dragon (West)-Dragon (West)"] = 15000000
			tbl2.fruitCatalogByName = fruitCatalogByName
			return true
		end

		return false
	end

	return false
end

local tablefruitausea3 = getgenv().tablefruitausea3
local n11 = n9 + 3037611593
local n12 = n11 % 4294967296 - n11 % 4294967296 % 1
tablefruitausea3["Dragon (East)-Dragon (East)"] = 15000000
getgenv().tablefruitausea3["Dragon (West)-Dragon (West)"] = 15000000
tbl2.loadBaseFruitCatalog()
ItemId = require(game.ReplicatedStorage.Economy.ItemId)

CheckFruitReal = function(arg)
	local fruitCatalogByName = tbl2.fruitCatalogByName
	if fruitCatalogByName then
		return fruitCatalogByName[arg]
	end
	return fruitCatalogByName
end

SkinFruit = {}

local function fn36()
	local modules = game:GetService("ReplicatedStorage"):FindFirstChild("Modules")

	if modules then
		local skinUtil = modules:FindFirstChild("SkinUtil")

		if skinUtil then
			local fruitSkins = skinUtil:FindFirstChild("FruitSkins")

			if fruitSkins then
				local ok2, result = pcall(require, fruitSkins)

				if ok2 then
					if type(result) ~= "table" then
						return
					end

					if type(result.Grouped) ~= "table" then
						return
					end

					for _, v7 in tbl2.iteratePairs(result.Grouped) do
						if type(v7) == "table" then
							for _, v8 in tbl2.iteratePairs(v7) do
								if type(v8) == "table" then
									if type(v8.StorageName) == "string" then
										if v8.StorageName ~= "" then
											local str = v8.StorageName .. " Fruit"
											local storageName

											if type(v7.StorageName) ~= "string" then
												storageName = v8.StorageName
											else
												storageName = v7.StorageName
											end

											if type(v8.Item) == "string" then
												local ok3, result2 = pcall(CheckFruitReal, v8.Item)

												if ok3 then
													if type(result2) == "table" then
														if type(result2.Price) == "number" then
															getgenv().tablefruitausea3[storageName] = result2.Price
														end
													end
												end
											end

											if not table.find(whitelistedfruit, str) then
												table.insert(whitelistedfruit, str)
											end

											SkinFruit[str] = true
										end
									end
								end
							end
						end
					end

					return
				end

				return
			end
		end
	end
end

local v7 = spawn
local v8 = fn21(fn36)
v7(v8)
local tbl11 = {}
local ectoplasm = {}
ectoplasm[getgenv().CheckPlaceId2] = "TravelDressrosa"
tbl11.Ectoplasm = ectoplasm
local tbl12 = {}
tbl12[getgenv().CheckPlaceId2] = "TravelDressrosa"
tbl11["Magma Ore"] = tbl12
local leather = {}
leather[getgenv().CheckPlaceId] = "TravelZou"
tbl11.Leather = leather
local tbl13 = {}
tbl13[getgenv().CheckPlaceId] = "TravelZou"
tbl11["Scrap Metal"] = tbl13
local tbl14 = {}
tbl14[getgenv().CheckPlaceId3] = "TravelMain"
tbl11["Angel Wings"] = tbl14
local tbl15 = {}
tbl15[getgenv().CheckPlaceId] = "TravelZou"
tbl11["Fish Tail"] = tbl15
local tbl16 = {}
tbl16[getgenv().CheckPlaceId2] = "TravelDressrosa"
tbl11["Radioactive Material"] = tbl16
local tbl17 = {}
tbl17[getgenv().CheckPlaceId2] = "TravelDressrosa"
tbl11["Vampire Fang"] = tbl17
local tbl18 = {}
tbl18[getgenv().CheckPlaceId2] = "TravelDressrosa"
tbl11["Mystic Droplet"] = tbl18
local tbl19 = {}
tbl19[getgenv().CheckPlaceId] = "TravelZou"
tbl11["Mini Tusk"] = tbl19
local gunpowder = {}
gunpowder[getgenv().CheckPlaceId] = "TravelZou"
tbl11.Gunpowder = gunpowder
local tbl20 = {}
tbl20[getgenv().CheckPlaceId] = "TravelZou"
tbl11["Demonic Wisp"] = tbl20
local tbl21 = {}
tbl21[getgenv().CheckPlaceId] = "TravelZou"
tbl11["Dragon Scale"] = tbl21
local tbl22 = {}
tbl22[getgenv().CheckPlaceId] = "TravelZou"
tbl11["Conjured Cocoa"] = tbl22
local bones = {}
bones[getgenv().CheckPlaceId] = "TravelZou"
tbl11.Bones = bones
NameWorldMaterials = tbl11
local _zv_vm_snapshot2_2 = 2728779841 // n12

NameMaterials = {
	Ectoplasm = { "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer", "Cursed Captain" },
	["Magma Ore"] = { "Lava Pirate", "Magma Ninja" },
	Leather = { "Jungle Pirate", "Musketeer Pirate" },
	["Scrap Metal"] = { "Jungle Pirate" },
	["Angel Wings"] = { "God's Guard", "Shanda", "Royal Squad", "Royal Soldier" },
	["Fish Tail"] = { "Fishman Raider", "Fishman Captain" },
	["Radioactive Material"] = { "Factory Staff" },
	["Vampire Fang"] = { "Vampire" },
	["Mystic Droplet"] = { "Sea Soldier", "Water Fighter" },
	["Mini Tusk"] = { "Mythological Pirate" },
	Gunpowder = { "Pistol Billionaire" },
	["Demonic Wisp"] = { "Demonic Soul" },
	["Dragon Scale"] = { "Dragon Crew Archer", "Dragon Crew Warrior" },
	["Conjured Cocoa"] = { "Cocoa Warrior", "Chocolate Bar Battler" },
	Bones = { "Reborn Skeleton", "Demonic Soul", "Living Zombie", "Posessed Mummy" },
}

TableMaterials = {}

for k in tbl2.nextEntry, NameMaterials, nil do
	table.insert(TableMaterials, k)
end

SectionShopMisc.CreateButton({ Title = "Redeem Code" }, function()
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("SUB2GAMERROBOT_EXP1")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("StrawHatMaine")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("Sub2OfficialNoobie")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("THEGREATACE")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("SUB2NOOBMASTER123")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("Sub2Daigrock")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("Axiore")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("TantaiGaming")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("Bluxxy")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("STRAWHATMAINE")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("3BVISITS")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("UPD16")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("Sub2Fer999")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("Enyu_is_Pro")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("JCWK")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("StarcodeHEO")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("MagicBUS")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("KittGaming")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("Sub2CaptainMaui")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("CODESLIDE")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("NOOB2ADMIN")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("NOEXPLOIT")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("FIGHT4FRUIT")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("EARN_FRUITS")
	game:GetService("ReplicatedStorage").Remotes.Redeem:InvokeServer("EXP_5B")
end)

SectionShopMisc.CreateButton({ Title = "Teleport Old World" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "TravelMain" }))
end)

SectionShopMisc.CreateButton({ Title = "Teleport New World" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "TravelDressrosa" }))
end)

SectionShopMisc.CreateButton({ Title = "Teleport Thid Sea" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "TravelZou" }))
end)

SectionShopMisc.CreateButton({ Title = "Buy Dual Flintlock" }, function()
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
end)

SectionShopMisc.CreateButton({ Title = "Reroll Race" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
end)

SectionShopMisc.CreateButton({ Title = "Reset Stats" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "1")
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
end)

SectionShopMisc.CreateButton({ Title = "Buy Race Cyborg" }, function()
	game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Buy")
end)

SectionShopMisc.CreateButton({ Title = "Buy Race Ghoul" }, function()
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Ectoplasm", "BuyCheck", 4)
	game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("Ectoplasm", "Change", 4)
end)

SectionShopFighting = PageShop.CreateSection("Fighting Shop")
notsave = {}
getgenv().notsave = notsave

local tbl23 = {
	BuyBlackLeg = "Dark Step Teacher",
	BuySuperhuman = "Martial Arts Master",
	BuySharkmanKarate = "Sharkman Teacher",
	DragonClaw = "Sabi",
	BuyDragonTalon = "Uzoth",
	BuyElectro = "Mad Scientist",
	BuyFishmanKarate = "Water Kung-fu Teacher",
	BuyDeathStep = "Phoeyu, the Reformed",
	BuyGodhuman = "Ancient Monk",
	BuyElectricClaw = "Previous Hero",
	BuySanguineArt = "Shafi",
}

local v9 = require
local _zv_vm_snapshot1_4 = 0 + _zv_vm_snapshot2_2
NPCManager = v9(game:GetService("ReplicatedStorage").NPCManager)

DetectNpc = function(arg)
	local character = tbl2.localPlayer.Character
	local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

	if humanoidRootPart then
		local _zv_vm_snapshot1 = 2601124045

		if type(arg) == "string" then
			local v10 = nil
			local v11 = nil
			local n13 = _zv_vm_snapshot1 + 1956281089
			local n14 = n13 % 4294967296 - n13 % 4294967296 % 1

			local function fn37(arg2, arg3)
				if typeof(arg3) == "Instance" then
					if not arg3.Parent then
						return
					end

					if not arg3:IsA("Model") then
						return
					end
					local humanoidRootPart2 = arg3:FindFirstChild("HumanoidRootPart")
					if not humanoidRootPart2 then
						return
					end

					if not humanoidRootPart2:IsA("BasePart") then
						return
					end

					if arg3:GetAttribute("NPCLoaded") == false then
						return
					end

					if arg3:GetAttribute("NPCReady") == false then
						return
					end

					if n14 + 92278842 ~= 143678589 then
						n14 = bit32.bxor(n14, 4245637469)
					end

					local position = humanoidRootPart2.Position
					local v12 = humanoidRootPart

					if n14 + 132035431 ~= 168077933 then
						local magnitude = (position - v12.Position).Magnitude

						if v11 then
							if not (magnitude < v11) then
								return
							end
							v10 = arg3
							v11 = magnitude
							return
						end

						v10 = arg3
						v11 = magnitude
						return
					end
				end
			end

			local v12 = pairs
			local tbl24 = {}
			local npCs = workspace:FindFirstChild("NPCs")
			local ReplicatedStorage = game:GetService("ReplicatedStorage")
			local findFirstChild = ReplicatedStorage.FindFirstChild
			n14 = bit32.bxor(n14, 213137293)
			tbl24[1] = npCs

			do
				local values = table.pack(findFirstChild(ReplicatedStorage, "NPCs"))
				table.move(values, 1, values.n, 2, tbl24)
			end

			for _, v13 in v12(tbl24) do
				for _, child in ipairs(v13:GetChildren()) do
					if child.Name == arg then
						fn37(184173873, child)
					end
				end
			end

			if type(NPCManager) == "table" then
				if type(NPCManager.getNPCsByName) == "function" then
					local ok2, result = pcall(NPCManager.getNPCsByName, arg)

					if ok2 then
						if type(result) == "table" then
							for _, v13 in pairs(result) do
								if typeof(v13) ~= "Instance" then
									if type(v13) == "table" then
										local modelState = v13._modelState

										if type(modelState) == "table" then
											fn37(184173873, modelState._instance)
										end
									end
								else
									fn37(184173873, v13)
								end
							end
						end
					end
				end
			end

			return v10, v11
		end
	end

	return nil
end

local function fn37(arg, arg2, arg3)
	local flag2 = false
	local createToggle = SectionShopFighting.CreateToggle
	local tbl24 = { Title = arg, Desc = nil, Default = false }

	local function fn38(arg4)
		notsave[arg2] = arg4 == true
		fn26(arg2, notsave[arg2])

		if notsave[arg2] then
			local v10 = spawn

			local v11 = table.pack(fn24(arg2, function()
				while notsave[arg2] do
					if task.wait(0.1) then
						if fn12() then
							local v11, v12 = tbl2.protectedCall(function()
								local v11 = fn5()
								if not v11 then
									return
								end

								local function fn39()
									local v12 = notsave[arg2]
									return 20216596, v12 == true and fn12() and fn5() == v11
								end

								local v12 = DetectNpc
								local v13 = tbl23[arg3]
								local v14 = v12(v13)

								if v14 then
									local humanoidRootPart = v14:FindFirstChild("HumanoidRootPart")
									local v15, v16 = fn39(258684897)

									if v16 then
										if humanoidRootPart then
											if tbl2.localPlayer:DistanceFromCharacter(humanoidRootPart.Position) < 8 then
												if arg3 ~= "DragonClaw" then
													if flag2 then
														Remote(arg3)
													else
														game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg3)
														bit32.bxor(v15, 2049993462)
													end
												else
													game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "1")
													local v17
													_, v17 = fn39(258684897)
													if not v17 then
														return
													end
													game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
												end
											end

											local v17
											_, v17 = fn39(258684897)

											if v17 then
												if humanoidRootPart.Parent then
													getgenv().BackupTween(humanoidRootPart.CFrame * CFrame.new(0, 4, 4))
													return
												end
												return
											end

											return
										end

										return
									end
								else
									local v15
									_, v15 = fn39(258684897)
									if v15 then
										return
									end
								end
							end)

							if not v11 then
								warn("[Fighting Shop] " .. tostring(v12))
							end

							continue
						end

						break
					end

					break
				end
			end, true))

			v10(table.unpack(v11, 1, v11.n))
			return
		end
	end

	createToggle(tbl24, fn38)
	return 185209885
end

local n13 = _zv_vm_snapshot1_4 - 4181848577
local blackLeg = fn37("Black Leg", "Black Leg", "BuyBlackLeg", false, n13 % 4294967296 - n13 % 4294967296 % 1)
local fishmanKarate = fn37("Fishman Karate", "Fishman Karate", "BuyFishmanKarate", false, _zv_vm_snapshot2_2 + 113118719)
local v10 = bit32.bxor(blackLeg, 229906970)
local Electro = fn37("Electro", "Electro", "BuyElectro", false, v10)
local v11 = bit32.bxor(fishmanKarate, 229906970)
local dragonBreath = fn37("Dragon Breath", "DragonClaw", "DragonClaw", false, v11)
local v12 = bit32.bxor(Electro, 229906970)
fn37("SuperHuman", "SuperHuman", "BuySuperhuman", true, v12)
local v13 = bit32.bxor(dragonBreath, 229906970)
fn37("Death Step", "Death Step", "BuyDeathStep", true, v13)
fn37("Sharkman Karate", "Sharkman Karate", "BuySharkmanKarate", true, 113118727)
bit32.bor(_zv_vm_snapshot2_2, blackLeg)
error("devirt: wide buffer access after in-place decryption (at 36:9253)")
