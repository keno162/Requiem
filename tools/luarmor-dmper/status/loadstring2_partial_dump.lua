-- Luarmor Deobfuscator | modified by @pokoy_v_teple (Discord) | MIT
-- STATUS: PARTIAL DIAGNOSTIC DUMP. The payload is NOT recovered; this is not a runnable script.
-- It shows the current output of the dumper on one protected sample: 36 functions lifted,
-- 13 error("devirt: ...") markers where lifting stops, and one unresolved external helper
-- call (math_floor_precision). The dumper still needs work. See ../STATUS.md.

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime1(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime2(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime3(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime4(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime5(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime6(...)
	error("Luraph runtime function, not devirtualized")
end

-- Luraph runtime function (from the VM object, not part of the script: not lifted).
-- LPH_ENCFUNC decrypts a function this way: (key, encrypted buffer, ...) -> function.
local function luraph_runtime7(...)
	error("Luraph runtime function, not devirtualized")
end

local tbl
tbl = {}
local v
v = nil
local v2 = nil
local v3 = nil
local v4 = nil
local v5 = nil
local v6 = nil
local v7 = nil
local v8 = nil
local v9 = nil
local v10 = nil
local v11
v11 = nil
local v12 = nil
local fn
fn = nil
local fn2
fn2 = nil
local fn3
fn3 = v11
local v13
v13 = task
local cancel
cancel = v13.cancel
local spawn
spawn = v13.spawn
local defer
defer = v13.defer
local delay
delay = v13.delay
local wait
wait = v13.wait
local v14, v15, v16, v17, fn4, n, fn5, v18, info, traceback
local n2, fn6, fn7, tbl2, fn8, fn9, fn10, fn11, new, new2
local new3

do
	local v19 = Instance
	v14 = Vector3
	local v20 = Vector2
	v15 = CFrame
	v16 = Random
	v17 = loadstring
	local tbl3 = { 150, 59, 252, 143, 171, 100, 100, 96, 106, 184, 143, 204 }
	local n3 = 12
	local tbl4 = { 235, 142, 148, 158, 98, 30, 167, 107, 228, 175, 109, 125 }
	local n4 = 12
	local n5 = 12366
	local tbl5 = {}
	local n6 = 0

	fn4 = function(arg, arg2)
		n6 += 1
		tbl5[n6] = arg % 256
	end

	n = 493506708
	local v21 = n

	fn5 = function(arg, arg2)
		bit32.bxor(v21, 277806623)
		local tbl6 = { nil, nil, 1, 0, arg2 + 0 }

		while true do
			local v22 = tbl6[3]
			local v23 = tbl6[5]
			local n7 = tbl6[4] + v22
			local flag = v22 <= 0
			local flag2 = not flag
			local flag3 = n7 >= v23
			local flag4 = n7 <= v23

			if flag then
				if flag2 then
					flag3 = flag3 or flag4
				else
					flag4 = flag2
					flag3 = flag3 or flag4
				end
			else
				flag3 = flag

				if flag2 then
					flag3 = flag3 or flag4
				else
					flag3 = flag3 or flag2
				end
			end

			tbl6[4] = n7

			if flag3 then
				local n8 = arg % 256
				arg = (arg - n8) / 256
				n6 += 1
				tbl5[n6] = n8
				continue
			end

			break
		end
	end

	local function fn12(arg)
		local n7 = 136026902
		local v22 = arg
		local v23 = tbl5
		local v24 = n6
		local tbl6 = {}
		local tbl7 = { nil, 255, 1, nil, -1 }

		while true do
			local v25 = tbl7[3]
			local v26 = tbl7[2]
			local n8 = tbl7[5] + v25
			local flag = v25 <= 0
			local flag2 = not flag
			local flag3 = n8 >= v26
			local flag4 = n8 <= v26

			if flag then
				if flag2 then
					flag3 = flag3 or flag4
				else
					flag4 = flag2
					flag3 = flag3 or flag4
				end
			else
				flag3 = flag

				if flag2 then
					flag3 = flag3 or flag4
				else
					flag3 = flag3 or flag2
				end
			end

			tbl7[5] = n8
			if flag3 then
				tbl6[n8] = n8
				continue
			end
			break
		end

		local v25 = tbl7[1]

		if v22 + 128932841 == 389369620 then
			local n8 = 0
			local tbl8 = { 1, v25, 255, nil, -1 }

			while true do
				local v26 = tbl8[1]
				local v27 = tbl8[3]
				local n9 = tbl8[5] + v26
				local flag = v26 <= 0
				local flag2 = not flag
				local flag3 = n9 >= v27
				local flag4 = n9 <= v27

				if flag then
					if flag2 then
						flag3 = flag3 or flag4
					else
						flag4 = flag2
						flag3 = flag3 or flag4
					end
				else
					flag3 = flag

					if flag2 then
						flag3 = flag3 or flag4
					else
						flag3 = flag3 or flag2
					end
				end

				tbl8[5] = n9

				if flag3 then
					local v28 = n9
					local v29 = bit32.band(v28, 255)
					n8 = bit32.band(n8 + tbl6[v29] + v23[v28 % v24 + 1], 255)
					local v30 = tbl6[v29]
					tbl6[v29] = tbl6[n8]
					tbl6[n8] = v30
					continue
				end

				break
			end

			local tbl9 = {}
			local tbl10 = { tbl8[2], nil --[[ constant not decoded ]] + 0, nil, 0, 1 }
			local n9 = 0
			local n10 = 0

			while true do
				local v26 = tbl10[5]
				local v27 = tbl10[2]
				local n11 = tbl10[4] + v26
				local flag = v26 <= 0
				local flag2 = not flag
				local flag3 = n11 >= v27
				local flag4 = n11 <= v27

				if flag then
					if flag2 then
						flag3 = flag3 or flag4
					else
						flag4 = flag2
						flag3 = flag3 or flag4
					end
				else
					flag3 = flag

					if flag2 then
						flag3 = flag3 or flag4
					else
						flag3 = flag3 or flag2
					end
				end

				tbl10[4] = n11

				if flag3 then
					n9 = bit32.band(n9 + 1, 255)
					n10 = bit32.band(n10 + tbl6[n9], 255)
					local v28 = tbl6[n9]
					tbl6[n9] = tbl6[n10]
					tbl6[n10] = v28
					tbl9[n11] = tbl6[bit32.band(tbl6[n9] + tbl6[n10], 255)]
					continue
				end

				break
			end

			local v26 = tbl10[1]
			n6 += 1
			tbl5[n6] = 30
			local v27 = tbl5
			local v28 = n6
			local tbl11 = {}
			local tbl12 = { v26, -1, 255, nil, 1 }

			while true do
				local v29 = tbl12[5]
				local v30 = tbl12[3]
				local n11 = tbl12[2] + v29
				local flag = v29 <= 0
				local flag2 = not flag
				local flag3 = n11 >= v30
				local flag4 = n11 <= v30

				if flag then
					if flag2 then
						flag3 = flag3 or flag4
					else
						flag4 = flag2
						flag3 = flag3 or flag4
					end
				else
					flag3 = flag

					if flag2 then
						flag3 = flag3 or flag4
					else
						flag3 = flag3 or flag2
					end
				end

				tbl12[2] = n11
				if flag3 then
					tbl11[n11] = n11
					continue
				end
				break
			end

			local n11 = 0
			local tbl13 = { 255, nil, 1, -1, tbl12[1] }

			while true do
				local v29 = tbl13[3]
				local v30 = tbl13[1]
				local n12 = tbl13[4] + v29
				local flag = v29 <= 0
				local flag2 = not flag
				local flag3 = n12 >= v30
				local flag4 = n12 <= v30

				if flag then
					if flag2 then
						flag3 = flag3 or flag4
					else
						flag4 = flag2
						flag3 = flag3 or flag4
					end
				else
					flag3 = flag

					if flag2 then
						flag3 = flag3 or flag4
					else
						flag3 = flag3 or flag2
					end
				end

				tbl13[4] = n12

				if flag3 then
					local v31 = n12
					local v32 = bit32.band(v31, 255)
					n11 = bit32.band(n11 + tbl11[v32] + v27[v31 % v28 + 1], 255)
					local v33 = tbl11[v32]
					tbl11[v32] = tbl11[n11]
					tbl11[n11] = v33
					continue
				end

				break
			end

			local tbl14 = {}
			local tbl15 = { nil, nil --[[ constant not decoded ]] + 0, tbl13[5], 0, 1 }
			local n12 = 0
			local n13 = 0

			while true do
				local v29 = tbl15[5]
				local v30 = tbl15[2]
				local n14 = tbl15[4] + v29
				local flag = v29 <= 0
				local flag2 = not flag
				local flag3 = n14 >= v30
				local flag4 = n14 <= v30

				if flag then
					if flag2 then
						flag3 = flag3 or flag4
					else
						flag4 = flag2
						flag3 = flag3 or flag4
					end
				else
					flag3 = flag

					if flag2 then
						flag3 = flag3 or flag4
					else
						flag3 = flag3 or flag2
					end
				end

				tbl15[4] = n14

				if flag3 then
					n12 = bit32.band(n12 + 1, 255)
					n13 = bit32.band(n13 + tbl11[n12], 255)
					local v31 = tbl11[n12]
					tbl11[n12] = tbl11[n13]
					tbl11[n13] = v31
					tbl14[n14] = tbl11[bit32.band(tbl11[n12] + tbl11[n13], 255)]
					continue
				end

				break
			end

			tbl5[n6] = 0
			error("devirt: symbolic value store into proto array (at 248:1648)")
		end

		n6 = 0
		n3 = 0

		if nil <= 4045807978 then
			bit32.band(nil, ">f")
			error("devirt: index nil @0,97746 - 0,97750 (at 248:1447)")
		end

		return (44)(nil)
	end

	local function fn13()
		local v22, v23 = fn12(2807610400 + nil --[[ constant not decoded ]])
		error("devirt: needs a constant that is not decoded yet (at 248:150)")
	end

	v18 = assert(debug, "The debug library is required on Luau platforms. Please open a support ticket.")
	info = v18.info
	traceback = v18.traceback
	v21 = bit32.bxor(v21, 382004723)
	n2 = 105687433

	fn6 = function()
		local function fn14(arg, arg2, arg3, arg4, arg5, arg6)
			local state = 1
			local v22, n7, tbl6, tbl7, n8, flag, flag2, flag3, flag4, v23, n9, n10, n11, v24, tbl8, n12, flag5, flag6, flag7, flag8

			while true do
				if state == 1 then
					local n13 = 2529446245
					v22 = arg
					local v25 = arg5
					local v26 = arg6
					n7 = nil --[[ constant not decoded ]]
					tbl6 = { nil, 0, 1, nil, 4 }
					tbl7 = { arg2, arg3, arg4, v25 }
					state = 2
				elseif state == 2 then
					local v25 = tbl6[3]
					local v26 = tbl6[5]
					n8 = tbl6[2] + v25
					flag = v25 <= 0
					flag2 = not flag
					flag3 = n8 >= v26
					flag4 = n8 <= v26

					if flag then
						state = 4
					else
						state = 3
					end
				elseif state == 3 then
					flag3 = flag

					if flag2 then
						state = 6
					else
						state = 5
					end
				elseif state == 4 then
					if flag2 then
						state = 6
					else
						state = 5
					end
				elseif state == 5 then
					flag4 = flag2

					if flag3 then
						state = 8
					else
						state = 7
					end
				elseif state == 6 then
					if flag3 then
						state = 8
					else
						state = 7
					end
				elseif state == 7 then
					flag3 = flag4
					state = 8
				elseif state == 8 then
					tbl6[2] = n8

					if flag3 then
						state = 11
					else
						state = 9
					end
				elseif state == 9 then
					v23 = v22[7]
					n9 = buffer.len(v23) - 31 - 18
					n10 = 31
					n11 = n10 + 288164013 % n9
					state = 10
				elseif state == 10 then
					local n13 = n10 + (n11 + bit32.band(n7, 255) + 1) % n9
					local v25 = buffer.readi32(v23, n11)
					local v26 = buffer.readi8(v23, n13)
					local v27 = bit32.band(bit32.bxor(bit32.bxor(n7, v25) + bit32.lshift(bit32.band(v26, 255), 3) + nil --[[ constant not decoded ]], n11), nil --[[ constant not decoded ]])
					local writeu16 = buffer.writeu16
					local v28 = v26
					local v29 = bit32.bor(bit32.band(bit32.bxor(bit32.bxor(v25, v26), v27), nil --[[ constant not decoded ]]), nil --[[ constant not decoded ]])
					writeu16(v23, n11, v29)
					local writeu162 = buffer.writeu16
					local v30 = bit32.rshift(v27, 8)
					local v31 = bit32.bor(bit32.band(bit32.bxor(bit32.bxor(v28, v30), n11), nil --[[ constant not decoded ]]), nil --[[ constant not decoded ]])
					writeu162(v23, n13, v31)
					n7 = v27
					n11 = n10 + (n11 + bit32.band(v27, 63) + 1) % n9
					state = 10
				elseif state == 11 then
					v24 = tbl7[n8]
					tbl8 = { nil, 1, #v24 + 0, 0, tbl6 }
					state = 12
				elseif state == 12 then
					local v25 = tbl8[2]
					local v26 = tbl8[3]
					n12 = tbl8[4] + v25
					flag5 = v25 <= 0
					flag6 = not flag5
					flag7 = n12 >= v26
					flag8 = n12 <= v26

					if flag5 then
						state = 14
					else
						state = 13
					end
				elseif state == 13 then
					flag7 = flag5

					if flag6 then
						state = 16
					else
						state = 15
					end
				elseif state == 14 then
					if flag6 then
						state = 16
					else
						state = 15
					end
				elseif state == 15 then
					flag8 = flag6

					if flag7 then
						state = 18
					else
						state = 17
					end
				elseif state == 16 then
					if flag7 then
						state = 18
					else
						state = 17
					end
				elseif state == 17 then
					flag7 = flag8
					state = 18
				elseif state == 18 then
					tbl8[4] = n12

					if flag7 then
						state = 20
					else
						state = 19
					end
				elseif state == 19 then
					tbl6 = tbl8[5]
					state = 2
				elseif state == 20 then
					local v25
					v25 = n12
					local v26
					v26 = bit32.lshift(bit32.band(n7, v25), 1)
					local v27
					v27 = bit32.band(v26, v25)
					local n13

					do
						local v28 = table.pack(bit32.band(v26, 4294967295))
						local v29 = table.pack(bit32.band(v27, 4294967295))
						local v30 = table.pack(bit32.band(v28[1], 65535))
						local v31 = table.pack(bit32.rshift(v28[1], 16))
						local v32 = table.pack(bit32.band(v29[1], 65535))
						local v33 = table.pack(bit32.band(bit32.band(v30[1] * v32[1] + bit32.lshift(bit32.band(v30[1] * bit32.rshift(v29[1], 16) + v31[1] * v32[1], 65535), 16), 4294967295), 4294967295))
						local v34 = table.pack(bit32.band(v33[1], 65535))
						local v35 = bit32.band(37659 * v34[1] + bit32.lshift(bit32.band(37659 * bit32.rshift(v33[1], 16) + 375 * v34[1], 65535), 16), 4294967295)
						local v36 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v37 = table.pack(bit32.band(n7, 4294967295))
						local v38 = table.pack(bit32.band(v36[1], 65535))
						local v39 = table.pack(bit32.rshift(v36[1], 16))
						local v40 = table.pack(bit32.band(v37[1], 65535))
						n13 = v25 + v26 + (v35 + bit32.band(v38[1] * v40[1] + bit32.lshift(bit32.band(v38[1] * bit32.rshift(v37[1], 16) + v39[1] * v40[1], 65535), 16), 4294967295))
					end

					local n14, n15

					do
						local v28 = bit32.band(n7, v26)
						local v29 = bit32.bnot(v25)
						local v30 = bit32.band(v28, v29)
						local v31 = table.pack(bit32.band(v26, 4294967295))
						local v32 = table.pack(bit32.band(v30, 4294967295))
						local v33 = table.pack(bit32.band(v31[1], 65535))
						local v34 = table.pack(bit32.rshift(v31[1], 16))
						local v35 = table.pack(bit32.band(v32[1], 65535))
						local v36 = table.pack(bit32.band(bit32.band(v33[1] * v35[1] + bit32.lshift(bit32.band(v33[1] * bit32.rshift(v32[1], 16) + v34[1] * v35[1], 65535), 16), 4294967295), 4294967295))
						local v37 = table.pack(bit32.band(v36[1], 65535))
						n14 = nil --[[ constant not decoded ]] + bit32.band(37659 * v37[1] + bit32.lshift(bit32.band(37659 * bit32.rshift(v36[1], 16) + 375 * v37[1], 65535), 16), 4294967295)
						local v38 = bit32.bnot(n7)
						local v39 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v40 = table.pack(bit32.band(v38, 4294967295))
						local v41 = table.pack(bit32.band(v39[1], 65535))
						local v42 = table.pack(bit32.rshift(v39[1], 16))
						local v43 = table.pack(bit32.band(v40[1], 65535))
						local v44 = bit32.band(v41[1] * v43[1] + bit32.lshift(bit32.band(v41[1] * bit32.rshift(v40[1], 16) + v42[1] * v43[1], 65535), 16), 4294967295)
						local v45 = table.pack(bit32.band(bit32.band(n7, v29), 4294967295))
						local v46 = table.pack(bit32.band(v45[1], 65535))
						local v47 = bit32.band(2 * v46[1] + bit32.lshift(bit32.band(2 * bit32.rshift(v45[1], 16) + 0 * v46[1], 65535), 16), 4294967295)
						local v48 = bit32.band(v26, n7)
						local v49 = bit32.bor(v27, v48)
						local v50 = table.pack(bit32.band(v26, 4294967295))
						local v51 = table.pack(bit32.band(v49, 4294967295))
						local v52 = table.pack(bit32.band(v50[1], 65535))
						local v53 = table.pack(bit32.rshift(v50[1], 16))
						local v54 = table.pack(bit32.band(v51[1], 65535))
						local v55 = bit32.band(v52[1] * v54[1] + bit32.lshift(bit32.band(v52[1] * bit32.rshift(v51[1], 16) + v53[1] * v54[1], 65535), 16), 4294967295)
						local v56 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v57 = table.pack(bit32.band(v55, 4294967295))
						local v58 = table.pack(bit32.band(v56[1], 65535))
						local v59 = table.pack(bit32.rshift(v56[1], 16))
						local v60 = table.pack(bit32.band(v57[1], 65535))
						n15 = n13 + (n14 + (v44 + (v47 + bit32.band(v58[1] * v60[1] + bit32.lshift(bit32.band(v58[1] * bit32.rshift(v57[1], 16) + v59[1] * v60[1], 65535), 16), 4294967295))))
					end

					local v28
					v28 = bit32.band(bit32.bxor(n15, 185944102), nil --[[ constant not decoded ]])
					local v29

					do
						local v30 = table.pack(bit32.band(bit32.bor(n15, 185944102), 4294967295))
						local v31 = table.pack(bit32.band(v30[1], 65535))
						local v32 = bit32.band(46949 * v31[1] + bit32.lshift(bit32.band(46949 * bit32.rshift(v30[1], 16) + 13950 * v31[1], 65535), 16), 4294967295)
						local v33 = bit32.bor(185944102, n15)
						local v34 = table.pack(bit32.band(bit32.bnot(v33), 4294967295))
						local v35 = table.pack(bit32.band(v34[1], 65535))
						local n16 = v28 + nil --[[ constant not decoded ]] + nil --[[ constant not decoded ]] - (v28 + 914274149 + (v32 + bit32.band(46949 * v35[1] + bit32.lshift(bit32.band(46949 * bit32.rshift(v34[1], 16) + 13950 * v35[1], 65535), 16), 4294967295)))
						local v36 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v37 = table.pack(bit32.band(n16, 4294967295))
						local v38 = table.pack(bit32.band(v36[1], 65535))
						local v39 = table.pack(bit32.rshift(v36[1], 16))
						local v40 = table.pack(bit32.band(v37[1], 65535))
						v29 = bit32.band(v38[1] * v40[1] + bit32.lshift(bit32.band(v38[1] * bit32.rshift(v37[1], 16) + v39[1] * v40[1], 65535), 16), 4294967295)
					end

					local v30, n16

					do
						local v31 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v32 = table.pack(bit32.band(n15, 4294967295))
						local v33 = table.pack(bit32.band(v31[1], 65535))
						local v34 = table.pack(bit32.rshift(v31[1], 16))
						local v35 = table.pack(bit32.band(v32[1], 65535))
						local v36 = bit32.band(v33[1] * v35[1] + bit32.lshift(bit32.band(v33[1] * bit32.rshift(v32[1], 16) + v34[1] * v35[1], 65535), 16), 4294967295)
						local v37 = table.pack(bit32.band(n15, 4294967295))
						local v38 = table.pack(bit32.band(v37[1], 65535))
						local v39 = table.pack(bit32.band(bit32.band(v38[1] * 18470 + bit32.lshift(bit32.band(v38[1] * 2837 + bit32.rshift(v37[1], 16) * 18470, 65535), 16), 4294967295), 4294967295))
						local v40 = table.pack(bit32.band(v39[1], 65535))
						local n17 = v36 + bit32.band(27525 * v40[1] + bit32.lshift(bit32.band(27525 * bit32.rshift(v39[1], 16) + 43726 * v40[1], 65535), 16), 4294967295)
						v30 = bit32.bxor(185944102, n15)
						local v41 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v42 = table.pack(bit32.band(v30, 4294967295))
						local v43 = table.pack(bit32.band(v41[1], 65535))
						local v44 = table.pack(bit32.rshift(v41[1], 16))
						local v45 = table.pack(bit32.band(v42[1], 65535))
						local v46 = bit32.band(v43[1] * v45[1] + bit32.lshift(bit32.band(v43[1] * bit32.rshift(v42[1], 16) + v44[1] * v45[1], 65535), 16), 4294967295)
						local v47 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v48 = table.pack(bit32.band(v46, 4294967295))
						local v49 = table.pack(bit32.band(v47[1], 65535))
						local v50 = table.pack(bit32.rshift(v47[1], 16))
						local v51 = table.pack(bit32.band(v48[1], 65535))
						n16 = nil --[[ constant not decoded ]] + (n17 + (718171013 + (bit32.band(v49[1] * v51[1] + bit32.lshift(bit32.band(v49[1] * bit32.rshift(v48[1], 16) + v50[1] * v51[1], 65535), 16), 4294967295) + nil --[[ constant not decoded ]])))
					end

					local v31, n17

					do
						local n18 = nil --[[ constant not decoded ]] + v28
						local v32 = table.pack(bit32.band(n15, 4294967295))
						local v33 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v34 = table.pack(bit32.band(v32[1], 65535))
						local v35 = table.pack(bit32.rshift(v32[1], 16))
						local v36 = table.pack(bit32.band(v33[1], 65535))
						local v37 = table.pack(bit32.band(bit32.band(v34[1] * v36[1] + bit32.lshift(bit32.band(v34[1] * bit32.rshift(v33[1], 16) + v35[1] * v36[1], 65535), 16), 4294967295), 4294967295))
						local v38 = table.pack(bit32.band(v37[1], 65535))
						local v39 = bit32.band(27525 * v38[1] + bit32.lshift(bit32.band(27525 * bit32.rshift(v37[1], 16) + 43726 * v38[1], 65535), 16), 4294967295)
						local v40 = table.pack(bit32.band(v30, 4294967295))
						local v41 = table.pack(bit32.band(v40[1], 65535))
						local v42 = bit32.band(18470 * v41[1] + bit32.lshift(bit32.band(18470 * bit32.rshift(v40[1], 16) + 2837 * v41[1], 65535), 16), 4294967295)
						v31 = v29
						local v43 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v44 = table.pack(bit32.band(v42, 4294967295))
						local v45 = table.pack(bit32.band(v43[1], 65535))
						local v46 = table.pack(bit32.rshift(v43[1], 16))
						local v47 = table.pack(bit32.band(v44[1], 65535))
						n17 = n18 + (v39 + (nil --[[ constant not decoded ]] + bit32.band(v45[1] * v47[1] + bit32.lshift(bit32.band(v45[1] * bit32.rshift(v44[1], 16) + v46[1] * v47[1], 65535), 16), 4294967295)))
					end

					local n18

					do
						local v32 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v33 = table.pack(bit32.band(v30, 4294967295))
						local v34 = table.pack(bit32.band(v32[1], 65535))
						local v35 = table.pack(bit32.rshift(v32[1], 16))
						local v36 = table.pack(bit32.band(v33[1], 65535))
						local v37 = bit32.band(v34[1] * v36[1] + bit32.lshift(bit32.band(v34[1] * bit32.rshift(v33[1], 16) + v35[1] * v36[1], 65535), 16), 4294967295)
						local v38 = bit32.bnot(n15)
						local v39 = bit32.band(185944102, v38)
						local v40 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v41 = table.pack(bit32.band(v39, 4294967295))
						local v42 = table.pack(bit32.band(v40[1], 65535))
						local v43 = table.pack(bit32.rshift(v40[1], 16))
						local v44 = table.pack(bit32.band(v41[1], 65535))
						local v45 = bit32.band(v42[1] * v44[1] + bit32.lshift(bit32.band(v42[1] * bit32.rshift(v41[1], 16) + v43[1] * v44[1], 65535), 16), 4294967295)
						local v46 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v47 = table.pack(bit32.band(v45, 4294967295))
						local v48 = table.pack(bit32.band(v46[1], 65535))
						local v49 = table.pack(bit32.rshift(v46[1], 16))
						local v50 = table.pack(bit32.band(v47[1], 65535))
						local n19 = v37 + bit32.band(v48[1] * v50[1] + bit32.lshift(bit32.band(v48[1] * bit32.rshift(v47[1], 16) + v49[1] * v50[1], 65535), 16), 4294967295)
						local v51 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v52 = table.pack(bit32.band(v39, 4294967295))
						local v53 = table.pack(bit32.band(v51[1], 65535))
						local v54 = table.pack(bit32.rshift(v51[1], 16))
						local v55 = table.pack(bit32.band(v52[1], 65535))
						local v56 = bit32.band(v53[1] * v55[1] + bit32.lshift(bit32.band(v53[1] * bit32.rshift(v52[1], 16) + v54[1] * v55[1], 65535), 16), 4294967295)
						local v57 = table.pack(bit32.band(v39, 4294967295))
						local v58 = table.pack(bit32.band(v57[1], 65535))
						local v59 = bit32.band(18470 * v58[1] + bit32.lshift(bit32.band(18470 * bit32.rshift(v57[1], 16) + 2837 * v58[1], 65535), 16), 4294967295)
						local v60 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v61 = table.pack(bit32.band(v59, 4294967295))
						local v62 = table.pack(bit32.band(v60[1], 65535))
						local v63 = table.pack(bit32.rshift(v60[1], 16))
						local v64 = table.pack(bit32.band(v61[1], 65535))
						n18 = v31 + (n16 + (n17 + (n19 + (v56 + (nil --[[ constant not decoded ]] + bit32.band(v62[1] * v64[1] + bit32.lshift(bit32.band(v62[1] * bit32.rshift(v61[1], 16) + v63[1] * v64[1], 65535), 16), 4294967295))))))
					end

					v24[v25] = bit32.bxor(v24[v25], n18)
					local n19
					n19 = n7 + nil --[[ constant not decoded ]]
					local v32

					do
						local v33 = table.pack(bit32.band(v25, 4294967295))
						local v34 = table.pack(bit32.band(v33[1], 65535))
						v32 = bit32.band(v34[1] * 33481 + bit32.lshift(bit32.band(v34[1] * 1699 + bit32.rshift(v33[1], 16) * 33481, 65535), 16), 4294967295)
					end

					local v33, n20

					do
						local v34 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v35 = table.pack(bit32.band(v32, 4294967295))
						local v36 = table.pack(bit32.band(v34[1], 65535))
						local v37 = table.pack(bit32.rshift(v34[1], 16))
						local v38 = table.pack(bit32.band(v35[1], 65535))
						local v39 = bit32.band(v36[1] * v38[1] + bit32.lshift(bit32.band(v36[1] * bit32.rshift(v35[1], 16) + v37[1] * v38[1], 65535), 16), 4294967295)
						v33 = bit32.band(n18, 185944102)
						local v40 = table.pack(bit32.band(v32, 4294967295))
						local v41 = table.pack(bit32.band(v33, 4294967295))
						local v42 = table.pack(bit32.band(v40[1], 65535))
						local v43 = table.pack(bit32.rshift(v40[1], 16))
						local v44 = table.pack(bit32.band(v41[1], 65535))
						local v45 = bit32.band(v42[1] * v44[1] + bit32.lshift(bit32.band(v42[1] * bit32.rshift(v41[1], 16) + v43[1] * v44[1], 65535), 16), 4294967295)
						local v46 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v47 = table.pack(bit32.band(v45, 4294967295))
						local v48 = table.pack(bit32.band(v46[1], 65535))
						local v49 = table.pack(bit32.rshift(v46[1], 16))
						local v50 = table.pack(bit32.band(v47[1], 65535))
						local n21 = nil --[[ constant not decoded ]] + (v39 + bit32.band(v48[1] * v50[1] + bit32.lshift(bit32.band(v48[1] * bit32.rshift(v47[1], 16) + v49[1] * v50[1], 65535), 16), 4294967295))
						local v51 = table.pack(bit32.band(n19, 4294967295))
						local v52 = table.pack(bit32.band(v51[1], 65535))
						local v53 = bit32.band(65535 * v52[1] + bit32.lshift(bit32.band(65535 * bit32.rshift(v51[1], 16) + 65535 * v52[1], 65535), 16), 4294967295)
						local v54 = bit32.bor(n19, 185944102)
						local v55 = bit32.band(n18, v54)
						local v56 = table.pack(bit32.band(v32, 4294967295))
						local v57 = table.pack(bit32.band(v55, 4294967295))
						local v58 = table.pack(bit32.band(v56[1], 65535))
						local v59 = table.pack(bit32.rshift(v56[1], 16))
						local v60 = table.pack(bit32.band(v57[1], 65535))
						local v61 = bit32.band(v58[1] * v60[1] + bit32.lshift(bit32.band(v58[1] * bit32.rshift(v57[1], 16) + v59[1] * v60[1], 65535), 16), 4294967295)
						local v62 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v63 = table.pack(bit32.band(v61, 4294967295))
						local v64 = table.pack(bit32.band(v62[1], 65535))
						local v65 = table.pack(bit32.rshift(v62[1], 16))
						local v66 = table.pack(bit32.band(v63[1], 65535))
						n20 = n21 + (nil --[[ constant not decoded ]] + (v53 + bit32.band(v64[1] * v66[1] + bit32.lshift(bit32.band(v64[1] * bit32.rshift(v63[1], 16) + v65[1] * v66[1], 65535), 16), 4294967295)))
					end

					local n21

					do
						local v34 = bit32.bor(v32, 185944102)
						local v35 = bit32.bnot(v34)
						local v36 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v37 = table.pack(bit32.band(v35, 4294967295))
						local v38 = table.pack(bit32.band(v36[1], 65535))
						local v39 = table.pack(bit32.rshift(v36[1], 16))
						local v40 = table.pack(bit32.band(v37[1], 65535))
						local v41 = bit32.band(v38[1] * v40[1] + bit32.lshift(bit32.band(v38[1] * bit32.rshift(v37[1], 16) + v39[1] * v40[1], 65535), 16), 4294967295)
						local v42 = bit32.band(n18, n19)
						local v43 = bit32.bxor(n18, v42)
						local v44 = table.pack(bit32.band(v32, 4294967295))
						local v45 = table.pack(bit32.band(v43, 4294967295))
						local v46 = table.pack(bit32.band(v44[1], 65535))
						local v47 = table.pack(bit32.rshift(v44[1], 16))
						local v48 = table.pack(bit32.band(v45[1], 65535))
						local v49 = bit32.band(v46[1] * v48[1] + bit32.lshift(bit32.band(v46[1] * bit32.rshift(v45[1], 16) + v47[1] * v48[1], 65535), 16), 4294967295)
						local v50 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v51 = table.pack(bit32.band(v49, 4294967295))
						local v52 = table.pack(bit32.band(v50[1], 65535))
						local v53 = table.pack(bit32.rshift(v50[1], 16))
						local v54 = table.pack(bit32.band(v51[1], 65535))
						n21 = v33 + (v41 + bit32.band(v52[1] * v54[1] + bit32.lshift(bit32.band(v52[1] * bit32.rshift(v51[1], 16) + v53[1] * v54[1], 65535), 16), 4294967295))
					end

					local n22, n23

					do
						local v34 = bit32.bxor(v32, 185944102)
						local v35 = bit32.bnot(v34)
						local v36 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v37 = table.pack(bit32.band(v35, 4294967295))
						local v38 = table.pack(bit32.band(v36[1], 65535))
						local v39 = table.pack(bit32.rshift(v36[1], 16))
						local v40 = table.pack(bit32.band(v37[1], 65535))
						local v41 = bit32.band(v38[1] * v40[1] + bit32.lshift(bit32.band(v38[1] * bit32.rshift(v37[1], 16) + v39[1] * v40[1], 65535), 16), 4294967295)
						local v42 = bit32.band(n19, 185944102)
						local v43 = table.pack(bit32.band(bit32.band(v34, v42), 4294967295))
						local v44 = table.pack(bit32.band(v43[1], 65535))
						n22 = v41 + bit32.band(2 * v44[1] + bit32.lshift(bit32.band(2 * bit32.rshift(v43[1], 16) + 0 * v44[1], 65535), 16), 4294967295)
						local v45 = bit32.bnot(n18)
						local v46 = bit32.bor(v42, v45)
						local v47 = table.pack(bit32.band(v32, 4294967295))
						local v48 = table.pack(bit32.band(v46, 4294967295))
						local v49 = table.pack(bit32.band(v47[1], 65535))
						local v50 = table.pack(bit32.rshift(v47[1], 16))
						local v51 = table.pack(bit32.band(v48[1], 65535))
						local v52 = bit32.band(v49[1] * v51[1] + bit32.lshift(bit32.band(v49[1] * bit32.rshift(v48[1], 16) + v50[1] * v51[1], 65535), 16), 4294967295)
						local v53 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v54 = table.pack(bit32.band(v52, 4294967295))
						local v55 = table.pack(bit32.band(v53[1], 65535))
						local v56 = table.pack(bit32.rshift(v53[1], 16))
						local v57 = table.pack(bit32.band(v54[1], 65535))
						local v58 = bit32.band(v55[1] * v57[1] + bit32.lshift(bit32.band(v55[1] * bit32.rshift(v54[1], 16) + v56[1] * v57[1], 65535), 16), 4294967295)
						local v59 = bit32.bor(n19, v32)
						local v60 = n21
						local v61 = bit32.bxor(n19, 185944102)
						local v62 = table.pack(bit32.band(bit32.bor(v59, v61), 4294967295))
						local v63 = table.pack(bit32.band(v62[1], 65535))
						n23 = n20 + (v60 + (n22 + (v58 + bit32.band(2 * v63[1] + bit32.lshift(bit32.band(2 * bit32.rshift(v62[1], 16) + 0 * v63[1], 65535), 16), 4294967295))))
					end

					local v34
					local v35 = bit32.band(n23, nil --[[ constant not decoded ]])
					v34 = bit32.bnot(v35)
					local v36

					do
						local v37 = table.pack(bit32.band(v34, 4294967295))
						local v38 = table.pack(bit32.band(v37[1], 65535))
						local n24 = 659276419 + bit32.band(65535 * v38[1] + bit32.lshift(bit32.band(65535 * bit32.rshift(v37[1], 16) + 65535 * v38[1], 65535), 16), 4294967295)
						local v39 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v40 = table.pack(bit32.band(n23, 4294967295))
						local v41 = table.pack(bit32.band(v39[1], 65535))
						local v42 = table.pack(bit32.rshift(v39[1], 16))
						local v43 = table.pack(bit32.band(v40[1], 65535))
						local v44 = bit32.band(v41[1] * v43[1] + bit32.lshift(bit32.band(v41[1] * bit32.rshift(v40[1], 16) + v42[1] * v43[1], 65535), 16), 4294967295)
						local v45 = bit32.bnot(n23)
						local v46 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v47 = table.pack(bit32.band(v45, 4294967295))
						local v48 = table.pack(bit32.band(v46[1], 65535))
						local v49 = table.pack(bit32.rshift(v46[1], 16))
						local v50 = table.pack(bit32.band(v47[1], 65535))
						local n25 = n24 + (v44 + bit32.band(v48[1] * v50[1] + bit32.lshift(bit32.band(v48[1] * bit32.rshift(v47[1], 16) + v49[1] * v50[1], 65535), 16), 4294967295))
						local v51 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v52 = table.pack(bit32.band(v34, 4294967295))
						local v53 = table.pack(bit32.band(v51[1], 65535))
						local v54 = table.pack(bit32.rshift(v51[1], 16))
						local v55 = table.pack(bit32.band(v52[1], 65535))
						local n26 = nil --[[ constant not decoded ]] + bit32.band(v53[1] * v55[1] + bit32.lshift(bit32.band(v53[1] * bit32.rshift(v52[1], 16) + v54[1] * v55[1], 65535), 16), 4294967295)
						local v56 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v57 = table.pack(bit32.band(n23, 4294967295))
						local v58 = table.pack(bit32.band(v56[1], 65535))
						local v59 = table.pack(bit32.rshift(v56[1], 16))
						local v60 = table.pack(bit32.band(v57[1], 65535))
						local v61 = bit32.band(v58[1] * v60[1] + bit32.lshift(bit32.band(v58[1] * bit32.rshift(v57[1], 16) + v59[1] * v60[1], 65535), 16), 4294967295)
						local v62 = bit32.bor(nil --[[ constant not decoded ]], v45)
						local v63 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v64 = table.pack(bit32.band(v62, 4294967295))
						local v65 = table.pack(bit32.band(v63[1], 65535))
						local v66 = table.pack(bit32.rshift(v63[1], 16))
						local v67 = table.pack(bit32.band(v64[1], 65535))
						local n27 = n25 - (n26 + (v61 + bit32.band(v65[1] * v67[1] + bit32.lshift(bit32.band(v65[1] * bit32.rshift(v64[1], 16) + v66[1] * v67[1], 65535), 16), 4294967295)))
						local v68 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v69 = table.pack(bit32.band(n27, 4294967295))
						local v70 = table.pack(bit32.band(v68[1], 65535))
						local v71 = table.pack(bit32.rshift(v68[1], 16))
						local v72 = table.pack(bit32.band(v69[1], 65535))
						v36 = bit32.band(v70[1] * v72[1] + bit32.lshift(bit32.band(v70[1] * bit32.rshift(v69[1], 16) + v71[1] * v72[1], 65535), 16), 4294967295)
					end

					local n24

					do
						local v37 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v38 = table.pack(bit32.band(v34, 4294967295))
						local v39 = table.pack(bit32.band(v37[1], 65535))
						local v40 = table.pack(bit32.rshift(v37[1], 16))
						local v41 = table.pack(bit32.band(v38[1], 65535))
						local v42 = bit32.band(v39[1] * v41[1] + bit32.lshift(bit32.band(v39[1] * bit32.rshift(v38[1], 16) + v40[1] * v41[1], 65535), 16), 4294967295)
						local v43 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v44 = table.pack(bit32.band(v42, 4294967295))
						local v45 = table.pack(bit32.band(v43[1], 65535))
						local v46 = table.pack(bit32.rshift(v43[1], 16))
						local v47 = table.pack(bit32.band(v44[1], 65535))
						n24 = 4294967295 + bit32.band(v45[1] * v47[1] + bit32.lshift(bit32.band(v45[1] * bit32.rshift(v44[1], 16) + v46[1] * v47[1], 65535), 16), 4294967295)
					end

					local v37

					do
						local v38 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v39 = table.pack(bit32.band(v34, 4294967295))
						local v40 = table.pack(bit32.band(v38[1], 65535))
						local v41 = table.pack(bit32.rshift(v38[1], 16))
						local v42 = table.pack(bit32.band(v39[1], 65535))
						v37 = bit32.band(v40[1] * v42[1] + bit32.lshift(bit32.band(v40[1] * bit32.rshift(v39[1], 16) + v41[1] * v42[1], 65535), 16), 4294967295)
					end

					do
						local v38 = bit32.bxor(n23, nil --[[ constant not decoded ]])
						local v39 = bit32.bor(nil --[[ constant not decoded ]], v38)
						local v40 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v41 = table.pack(bit32.band(v39, 4294967295))
						local v42 = table.pack(bit32.band(v40[1], 65535))
						local v43 = table.pack(bit32.rshift(v40[1], 16))
						local v44 = table.pack(bit32.band(v41[1], 65535))
						local v45 = bit32.band(v42[1] * v44[1] + bit32.lshift(bit32.band(v42[1] * bit32.rshift(v41[1], 16) + v43[1] * v44[1], 65535), 16), 4294967295)
						local v46 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v47 = table.pack(bit32.band(v45, 4294967295))
						local v48 = table.pack(bit32.band(v46[1], 65535))
						local v49 = table.pack(bit32.rshift(v46[1], 16))
						local v50 = table.pack(bit32.band(v47[1], 65535))
						local v51 = bit32.band(v48[1] * v50[1] + bit32.lshift(bit32.band(v48[1] * bit32.rshift(v47[1], 16) + v49[1] * v50[1], 65535), 16), 4294967295)
						local v52 = table.pack(bit32.band(nil --[[ constant not decoded ]], 4294967295))
						local v53 = table.pack(bit32.band(v39, 4294967295))
						local v54 = table.pack(bit32.band(v52[1], 65535))
						local v55 = table.pack(bit32.rshift(v52[1], 16))
						local v56 = table.pack(bit32.band(v53[1], 65535))
						n7 = v36 + (n24 + (v37 + (v51 + bit32.band(v54[1] * v56[1] + bit32.lshift(bit32.band(v54[1] * bit32.rshift(v53[1], 16) + v55[1] * v56[1], 65535), 16), 4294967295))))
					end

					state = 12
				end
			end
		end

		fn14({}, {}, {}, {}, {}, 155280118)
		local n7 = 971271
		local n8 = 450842998 + n7

		while true do
			n8 += n7
		end
	end

	fn7 = function()
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	tbl2 = { [false] = true, [true] = false }
	local tbl6 = {}
	local n7 = 415360691

	fn8 = function(arg, arg2)
		if not nil then
			if nil then
				if nil then
					return false
				end

				if nil then
					return true
				end
				return false
			end
		end

		tbl6[arg] = true
		local v22 = tbl6[arg2]
		tbl6[arg] = nil
		return v22
	end

	n7 = bit32.bxor(n7, 446319421)

	fn9 = function(arg, arg2)
		if not nil then
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		local kind = type(arg2)
		fn8("table", kind)

		if not nil then
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		local v22 = getmetatable(arg2)
		fn8(nil, v22)

		if not nil then
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		pcall(setmetatable, arg2, nil)
	end

	fn10 = function(arg, arg2)
		local byte = string.byte
		bit32.bxor(arg, 16554716)
		local n8

		if nil then
			n8 = 2166136261
			bit32.bxor(arg, 2954712151)
		else
			n8 = 2166136261
		end

		local v22 = table.pack(byte(arg2, 1, -1))
		local v23 = table.pack(table.unpack(v22, 1, v22.n))
		local tbl7 = { select("#", table.unpack(v22, 1, v22.n)) + 0, nil, 0, 1, nil }
		local v24 = v23

		while true do
			local v25 = tbl7[4]
			local v26 = tbl7[1]
			local n9 = tbl7[3] + v25
			local flag = v25 <= 0
			local flag2 = not flag
			local flag3 = n9 >= v26
			local flag4 = n9 <= v26

			if flag then
				if flag2 then
					flag3 = flag3 or flag4
				else
					flag4 = flag2
					flag3 = flag3 or flag4
				end
			else
				flag3 = flag

				if flag2 then
					flag3 = flag3 or flag4
				else
					flag3 = flag3 or flag2
				end
			end

			tbl7[3] = n9

			if flag3 then
				local v27 = bit32.bxor(n8, v24[n9])

				if nil then
					n8 = v27 * 16777619 % 4294967296
				else
					local n10 = v27 % 65536
					n8 = (((v27 - n10) / 65536 * 403 + n10 * 256) * 65536 + n10 * 403) % 4294967296
				end

				continue
			end

			break
		end

		return (bit32.bxor(n8, 1385047103))
	end

	fn11 = function(arg, arg2, arg3)
		local v22 = (function(iterator, state, control)
			local yield = coroutine.yield

			local step = coroutine.wrap(function()
				yield()

				for key, value in iterator, state, control do
					yield(true, key, value)
				end
			end)

			step()
			return step
		end)(arg, nil, nil)

		local v23 = table.pack(v22())

		if v23[1] then
			local v24 = v23[2]

			while true do
				arg2[fn10(bit32.bxor(arg3, 493966476), v24)] = nil
				local v25 = table.pack(v22())

				if v25[1] then
					v24 = v25[2]
				else
					break
				end
			end
		end

		local v24 = (function(iterator, state, control)
			local yield = coroutine.yield

			local step = coroutine.wrap(function()
				yield()

				for key, value in iterator, state, control do
					yield(true, key, value)
				end
			end)

			step()
			return step
		end)(arg2, nil, nil)

		local v25 = table.pack(v24())

		if v25[1] then
			repeat
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				local v26 = table.pack(v24())
			until not v26[1]
		end
	end

	new = v19.new
	new2 = v14.new
	new3 = v20.new
end

local color
color = Color3.new
local rect
rect = Rect.new
local udim2
udim2 = UDim2.new
local udim
udim = UDim.new
local new4
new4 = Path2DControlPoint.new
local fn12

fn12 = function()
end

fn12(getmetatable, "getmetatable")
fn12(setmetatable, "setmetatable")
fn12(tonumber, "tonumber")
fn12(tostring, "tostring")
fn12(rawset, "rawset")
fn12(rawget, "rawget")
fn12(select, "select")
fn12(xpcall, "xpcall")
fn12(assert, "assert")
fn12(error, "error")
fn12(pcall, "pcall")
fn12(type, "type")
fn12(next, "next")
fn12(getfenv, "getfenv")
fn12(setfenv, "setfenv")
fn12(typeof, "typeof")
fn12(string.gmatch, "gmatch")
fn12(string.format, "format")
fn12(string.match, "match")
fn12(string.find, "find")
fn12(string.char, "char")
fn12(string.byte, "byte")
fn12(string.gsub, "gsub")
fn12(string.sub, "sub")
fn12(string.rep, "rep")
fn12(string.unpack, "unpack")
fn12(string.pack, "pack")
fn12(table.concat, "concat")
fn12(table.insert, "insert")
fn12(table.pack, "pack")
fn12(table.clear, "clear")
fn12(table.create, "create")
fn12(table.move, "move")
fn12(bit32.bor, "bor")
fn12(bit32.bnot, "bnot")
fn12(bit32.bxor, "bxor")
fn12(bit32.band, "band")
fn12(bit32.lshift, "lshift")
fn12(bit32.rshift, "rshift")
fn12(bit32.rrotate, "rrotate")
fn12(bit32.lrotate, "lrotate")
fn12(bit32.countlz, "countlz")
fn12(bit32.countrz, "countrz")
fn12(buffer.len, "len")
fn12(buffer.fill, "fill")
fn12(buffer.copy, "copy")
fn12(buffer.create, "create")
fn12(buffer.tostring, "tostring")
fn12(buffer.fromstring, "fromstring")
fn12(buffer.readstring, "readstring")
fn12(buffer.writestring, "writestring")
fn12(buffer.readi8, "readi8")
fn12(buffer.readu8, "readu8")
fn12(buffer.readi16, "readi16")
fn12(buffer.readu16, "readu16")
fn12(buffer.readi32, "readi32")
fn12(buffer.readu32, "readu32")
fn12(buffer.readf32, "readf32")
fn12(buffer.readf64, "readf64")
fn12(buffer.writei8, "writei8")
fn12(buffer.writeu8, "writeu8")
fn12(buffer.writei16, "writei16")
fn12(buffer.writeu16, "writeu16")
fn12(buffer.writei32, "writei32")
fn12(buffer.writeu32, "writeu32")
fn12(buffer.writef32, "writef32")
fn12(buffer.writef64, "writef64")
fn12(buffer.readbits, "readbits")
fn12(buffer.writebits, "writebits")
fn12(coroutine.isyieldable, "isyieldable")
fn12(coroutine.running, "running")
fn12(coroutine.create, "create")
fn12(coroutine.status, "status")
fn12(coroutine.yield, "yield")
fn12(coroutine.close, "close")
fn12(coroutine.resume, "resume")
fn12(coroutine.wrap, "wrap")
fn12(cancel, "cancel")
fn12(spawn, "spawn")
local v19, n3, v20

do
	local n4 = 17369281
	fn12(defer, "defer")
	fn12(delay, "delay")
	fn12(wait, "wait")
	fn12(unpack, "unpack")
	fn12(info, "info")
	fn12(traceback, "traceback")
	fn12(v17)
	local v21 = pcall
	local v22 = xpcall
	local n5 = 24087126
	local n6 = 157312546
	new3(0.30100075156597539, 0.67309605858303057, 0.64715378940412061)
	new("Folder")
	local ScreenGui = new("ScreenGui")
	local Frame = new("Frame")
	local Path2D = new("Path2D")
	local str = "Parent"
	local n7 = 740451638
	Frame[str] = ScreenGui
	Path2D.Parent = Frame
	vector.create(0.078302780591681498, 0.49838316606074673, 0.13112040211471565)

	local function fn13()
		assert(0.22083833466986524)
		getfenv(0)
		select("#", 0.076709591354445772, 0.82787876066209631, 0.32052071523715309)
		tonumber(0.0022284616908079258)
		tostring(0.11323975898207717)
		rawequal(scratch, scratch)
		local tbl3 = {}
		next(tbl3)
		pairs(tbl3)(tbl3)
		ipairs(tbl3)(tbl3, 1)
		rawlen(tbl3)
		rawget(tbl3, 0.98282588175797914)
		rawset(tbl3, 0.7584908869910022, 0.17878780786972215)
		getmetatable(tbl3)
		setmetatable(tbl3, tbl3)
		setmetatable(tbl3, nil)
		info(18543, "slnaf")
		bit32.bor(140, 121)
		bit32.bxor(46, 248)
		bit32.band(33, 195)
		bit32.bnot(223)
		bit32.lshift(135, 26)
		bit32.rshift(238, 26)
		bit32.lrotate(61, 30)
		bit32.rrotate(109, 16)
		bit32.countlz(216)
		bit32.countrz(196)
		local v23 = buffer.create(64)
		buffer.len(v23)
		buffer.fromstring("")
		buffer.tostring(v23)
		buffer.readi8(v23, 12)
		buffer.readu8(v23, 25)
		buffer.readi16(v23, 9)
		buffer.readu16(v23, 13)
		buffer.readi32(v23, 31)
		buffer.readu32(v23, 0)
		buffer.readf32(v23, 18)
		buffer.readf64(v23, 31)
		buffer.writei8(v23, 2, -49)
		buffer.writeu8(v23, 16, 177)
		buffer.writei16(v23, 31, -4801)
		buffer.writeu16(v23, 28, 12939)
		buffer.writei32(v23, 21, -1272500205)
		buffer.writeu32(v23, 5, 2017222407)
		buffer.writef32(v23, 5, 33225)
		buffer.writef64(v23, 18, 54410)
		buffer.readstring(v23, 2, 11)
		buffer.writestring(v23, 27, "Luraph", 3)
		buffer.readbits(v23, 254, 28)
		buffer.writebits(v23, 65, 24, 1317523876)
		buffer.copy(v23, 32, v23, 0, 16)
		buffer.fill(v23, 12, 69, 23)
		local v24 = v16.new()
		v24:NextInteger(55, 792)
		v24:NextNumber(33, 929)
		v24:NextUnitVector()
		v24:NextNumber()
		v24:Shuffle({})
		v24:Clone()
		local n8 = Vector3.new(0.36719403, 0.71233344, 0.41355002) + Vector3.new(0.6202707, 0.28285235, 0.879309)
		local vector_ = Vector3.new(0.36719403, 0.71233344, 0.41355002)
		local vector_2 = Vector3.new(0.6202707, 0.28285235, 0.879309)
		local vector_3 = Vector3.new(1, 0, 0)
		local vector_4 = Vector3.new(0, 1, 0)
		local v25 = v15.new()
		local v26 = v15.new(vector_)
		v15.Angles(0.6411389234107685, 0.2602967428034787, 0.74403004639316217)
		local xyz = Enum.RotationOrder.XYZ
		v15.new(vector_, n8)
		v15.new(vector_.X, vector_.Y, vector_.Z)
		v15.new(vector_.X, vector_.Y, vector_.Z, 0, 0, 0, 1)
		v15.new(vector_.X, vector_.Y, vector_.Z, 1, 0, 0, 0, 1, 0, 0, 0, 1)
		v15.lookAt(vector_, n8, vector_4)
		v15.lookAlong(vector_, vector_2, vector_4)
		v15.fromEulerAnglesXYZ(0.6411389234107685, 0.2602967428034787, 0.74403004639316217)
		v15.fromEulerAnglesYXZ(0.6411389234107685, 0.2602967428034787, 0.74403004639316217)
		v15.fromOrientation(0.6411389234107685, 0.2602967428034787, 0.74403004639316217)
		v15.fromAxisAngle(vector_2.Unit, 0.6411389234107685)
		v15.fromRotationBetweenVectors(vector_3, vector_4)
		v15.fromMatrix(vector_, vector_3, vector_4, Vector3.new(0, 0, 1))
		v15.fromEulerAngles(0.6411389234107685, 0.2602967428034787, 0.74403004639316217, xyz)
		v25:Inverse()
		v25:Orthonormalize()
		v25:Lerp(v26, 0.95157948810803272)
		v25:ToWorldSpace(v26)
		v25:ToObjectSpace(v26)
		v25:ToEulerAnglesXYZ()
		v25:ToEulerAnglesYXZ()
		v25:PointToWorldSpace(vector_)
		v25:PointToObjectSpace(vector_)
		v25:VectorToWorldSpace(vector_2)
		v25:VectorToObjectSpace(vector_2)
		v25:ToEulerAngles(xyz)
		v25:GetComponents()
		v25:ToOrientation()
		v25:ToAxisAngle()
		v25:FuzzyEq(v26)
		v25:AngleBetween(v26)
		local vector_5 = Vector3.new(0.6213556, 0.26049548, 0.90454704)
		local vector_6 = Vector3.new(0.501712, 0.553637, 0.05860211)
		v14.FromAxis(Enum.Axis.X)
		v14.FromNormalId(Enum.NormalId.Top)
		vector_5:Abs()
		vector_5:Ceil()
		vector_5:Floor()
		vector_5:Sign()
		vector_5:Dot(vector_6)
		vector_5:Cross(vector_6)
		vector_5:Angle(vector_6)
		vector_5:FuzzyEq(vector_6)
		vector_5:Lerp(vector_6, 0.205846842127695)
		vector_5:Max(vector_6)
		vector_5:Min(vector_6)
		local vector2 = Vector2.new(0.19525048136711121, 0.91863435506820679)
		vector2:Abs()
		vector2:Ceil()
		vector2:Floor()
		vector2:Sign()
		vector2:Dot(Vector2.new(0.82352602481842041, 0.63566547632217407))
		vector2:Cross(Vector2.new(0.82352602481842041, 0.63566547632217407))
		vector2:Angle(Vector2.new(0.82352602481842041, 0.63566547632217407))
		vector2:FuzzyEq(Vector2.new(0.82352602481842041, 0.63566547632217407))
		vector2:Lerp(Vector2.new(0.82352602481842041, 0.63566547632217407), 0.081230018077494859)
		vector2:Max(Vector2.new(0.82352602481842041, 0.63566547632217407))
		vector2:Min(Vector2.new(0.82352602481842041, 0.63566547632217407))
		local v27 = udim(-0.72692950704677961, 82)
		local v28 = udim(-0.91127018286614159, -12)
		udim2(-0.31816502685964099, -27, -0.011443544019971386, -1):Lerp(udim2(0.76982869902178352, -36, 0.36746326908073979, -98), 0.30247026303013302)
		local x = Enum.Axis.X
		local enumType = x.EnumType
		enumType:GetEnumItems()
		enumType:FromName(x.Name)
		enumType:FromValue(x.Value)
		local v29 = udim2(0.24574608137811901, 24, 0.021244153323552006, 11)
		local v30 = udim2(0.1066334512672079, 16, 0.09637266077224102, 11)
		local v31 = udim2(0.7806374104763234, 164, 0.64214357151046308, 143)
		local v32 = new4(v29, v30, v30)
		new4(v29:Lerp(v31, 0.66326206551563416))
		local tbl4 = {}
		local v33 = new4(v31)
		tbl4[1] = v32
		tbl4[2] = v33
		local v34 = utf8.char(57, 370, 719637)
		utf8.codepoint(v34, 1, #v34)
		utf8.len(v34)
		utf8.offset(v34, 2)
		utf8.offset(v34, -2)
		local v35, v36, v37 = utf8.codes(v34)
		v35(v36, v37)
		v35(v36, utf8.offset(v34, 1))
		local v38 = utf8.char(109, 871)
		utf8.nfcnormalize(v38)
		utf8.nfdnormalize(v34)
		utf8.graphemes(v38, 1, #v38)()
		n5 = (490269 * n5 + 23926609) % 268435456
		n6 = (1 * n6 + 107618238) % 268435456
	end

	local v23 = coroutine.wrap(fn13)
	local tbl3 = {}
	local n8 = 0

	local function fn14()
		local v24 = nil
		n8 += 1
		n5 = (13325 * n5 + 197142169) % 268435456
		n6 = (1 * n6 + 109084548) % 268435456
	end

	setmetatable(tbl3, { __index = fn14, __newindex = fn14 })
	local ok, result = pcall(fn14)
	local v24 = tbl2[not ok]
	v19 = bit32.bxor(295279341, n4)

	if v24 then
		local v25 = bit32.bxor(n4, 295404218)
		fn4(56, v25)
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	if tbl2[not result] then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	else
		fn4(117, n7 - 462412475)
	end

	n3 = n4 // 53
	local v25 = luraph_runtime1((table.pack(n5, n6)))
	local flag = false
	local v26 = luraph_runtime2((table.pack(flag, n6, n5)))
	local v27 = luraph_runtime3((table.pack(v21, v26)))

	local function fn15()
		n5 = (187237 * n5 + 63586283) % 268435456
		n6 = (1 * n6 + 13975850) % 268435456
	end

	local v28 = luraph_runtime4((table.pack(n6, n5)))

	local function fn16()
		n6 = n6 - n6 % 2 + 1
		n5 = (522025 * n5 + 169733689) % 268435456
		n5 = (946261 * n5 + 175645317) % 268435456
	end

	local n9 = 0

	fn = function()
		n9 += 1
		n6 = (1 * n6 + 30691784) % 268435456
		n5 = (243255 * n5 + 232159719) % 268435456
		fn()
	end

	fn2 = function(arg)
		if arg ~= 19998 then
			if arg ~= 19997 then
				if arg == 16256 then
					fn13(arg)
				end
			else
				fn13(arg)
			end

			fn2(arg + 1)

			if arg == 19997 then
				if not v22(v25, v28) then
					n6 = n6 - n6 % 2 + 1
					n5 = (259909 * n5 + 123934925) % 268435456
					n5 = (278141 * n5 + 112631265) % 268435456
					return
				end

				fn15()

				if not v21(v25) then
					n6 = n6 - n6 % 2 + 1
					n5 = (119789 * n5 + 110162231) % 268435456
					n5 = (135709 * n5 + 55908823) % 268435456
					return
				end

				if v22(fn16, fn) then
					n6 = n6 - n6 % 2 + 1
					n5 = (118271 * n5 + 60374501) % 268435456
					n5 = (116359 * n5 + 147512889) % 268435456
					return
				end

				v27()

				if flag then
					n6 = n6 - n6 % 2 + 1
					n5 = (544057 * n5 + 32559453) % 268435456
					n5 = (745397 * n5 + 172520565) % 268435456
					return
				end

				n5 = (733773 * n5 + 90600503) % 268435456
				n6 = (1 * n6 + 54931804) % 268435456
			end

			n6 = (1 * n6 + 247604938) % 268435456
			n5 = (859569 * n5 + 263898151) % 268435456
			return
		end

		v25()
		n5 = (763245 * n5 + 159280447) % 268435456
		n6 = (1 * n6 + 35182524) % 268435456
	end

	coroutine.resume(coroutine.create(fn2), 1)
	ScreenGui:Destroy()
	fn5(n5, 4)
	fn5(n6, 4)
	v20 = n2
	local n10 = 1725698241
	local n11 = 948986818

	local v29 = coroutine.wrap(function()
		coroutine.yield(n10)
		coroutine.yield(n11)
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end)

	if fn8(v29(), n10) then
		local v30 = bit32.bxor(v19, 137303)
		fn4(121, v30)
		n2 = v20
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	if fn8(v29(), n11) then
		fn4(67, n3 + 277711441)
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
		n7 = bit32.bxor(n7, 4294967295) + 1480903277
	end
end

do
	local thread = coroutine.create(wait)
	coroutine.resume(thread, 0)
	local v21 = coroutine.status(thread)
	fn8("suspended", v21)

	if not nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	pcall(coroutine.close, thread)
end

do
	local v21 = nil
	local flag = false

	spawn(function()
		v21 = coroutine.running()
		wait(0)
		flag = true
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end)

	if flag then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	else
	end

	local flag2 = not pcall(coroutine.close, v21)
end

if not nil then
	fn5(122777852, 4)
	n2 = 177091294
	fn6()
end

do
	local close = coroutine.close

	local v21 = spawn(function()
		coroutine.yield()
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end)

	close(v21)
end

do
	local close = coroutine.close
	local v21 = defer(fn7)
	close(v21)
end

do
	local close = coroutine.close
	local v21 = delay(40, fn7)
	close(v21)
end

local fn13

fn13 = function()
end

fn13(getfenv, -28620)
fn13(setfenv, -32457)
fn13(getmetatable)
fn13(setmetatable)
fn13(tonumber)
fn13(tostring)
fn13(rawset)
fn13(rawget)
fn13(assert)
fn13(type)
fn13(next)
fn13(typeof)
local v21
v21 = bit32.bxor(v19, n3)
fn13(string.gmatch)
fn13(string.format)
fn13(string.match)
fn13(string.find)
fn13(string.byte)
fn13(string.gsub)
fn13(string.sub)
fn13(string.rep)
fn13(string.char, nil)
fn13(string.unpack)
fn13(string.pack)
fn13(table.concat)
fn13(table.insert)
fn13(table.clear)
fn13(table.create, nil)
fn13(table.move)
fn13(bit32.bor, nil)
fn13(bit32.bxor, nil)
fn13(bit32.band, nil)
fn13(bit32.bnot)
fn13(bit32.lshift)
fn13(bit32.rshift)
fn13(bit32.rrotate)
fn13(bit32.lrotate)
fn13(bit32.countlz)
fn13(bit32.countrz)
fn13(buffer.len)
fn13(buffer.fill)
fn13(buffer.copy)
fn13(buffer.create, nil)
fn13(buffer.tostring)
fn13(buffer.fromstring)
fn13(buffer.readstring)
fn13(buffer.writestring)
fn13(buffer.readi8)
fn13(buffer.readu8)
fn13(buffer.readi16)
fn13(buffer.readu16)
fn13(buffer.readi32)
local v22, n4, n5, tbl3, tbl4, n6

do
	local n7 = n3 // 2
	fn13(buffer.readu32)
	fn13(buffer.readf32)
	fn13(buffer.readf64)
	fn13(buffer.writei8)
	fn13(buffer.writeu8)
	fn13(buffer.writei16)
	fn13(buffer.writeu16)
	fn13(buffer.writei32)
	fn13(buffer.writeu32)
	fn13(buffer.writef32)
	fn13(buffer.writef64)
	fn13(buffer.readbits)
	local v23 = n7
	fn13(buffer.writebits)
	fn13(coroutine.create)
	fn13(coroutine.status)
	fn13(coroutine.close)
	fn13(coroutine.resume)
	fn13(coroutine.wrap)
	fn13(cancel)
	fn13(spawn)
	fn13(defer)
	fn13(delay)
	fn13(wait, {})
	fn13(unpack)
	fn13(info)
	fn13(v17)
	v22 = bit32.bxor(v21, 135167020)
	fn12(new, "new")
	fn13(new, nil)
	fn12(new2, "new")
	fn12(new3, "new")
	fn12(color, "new")
	fn12(rect, "new")
	local fromAxis = v14.FromAxis
	fn12(fromAxis, "FromAxis")
	fn13(fromAxis, nil)
	local v24 = fromAxis(Enum.Axis.X)
	local v25 = v14.FromNormalId(Enum.NormalId.Front)
	local v26 = type
	local v27 = bit32.bxor(n7, v23)
	local v28 = v26(v24)
	local kind = type(v25)
	fn4(v28 == "vector" and 99 or 21, v27 - 4016928133)
	local n8 = kind == "vector" and 24 or 72
	local v29 = bit32.bxor(v22, 134833233)
	fn4(n8, v29)
	local z = v25.Z
	fn5(v24.X * 3251723484, 4)
	fn5(z * -1 * 1449838103, 4)

	if fn8("vector", v28) then
		fn4(97, v23 + 277875302)
		n2 = v20
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	if fn8("vector", kind) then
		local v30 = bit32.bxor(v27, 278039163)
		fn4(52, v30)
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local n9 = v24.X == 1 and 183 or 186
	local v30 = bit32.bxor(v22, 134833233)
	fn4(n9, v30)
	fn4(v24.Y == 0 and 51 or 117, v23 - 4017091994)
	n4 = v23 * 15661
	n5 = v24.Z == 0 and 72 or 8
	fn4(n5, v27 + 278039163)
	local n10 = v25.X == 0 and 26 or 72
	local v31 = bit32.bxor(v22, 134833233)
	fn4(n10, v31)
	fn4(v25.Y == 0 and 181 or 38, n4 - 2288187958)
	fn4(v25.Z == -1 and 177 or 203, v27 - 4016928133)
	fn12(udim2, "new")
	fn12(udim, "new")
	fn11(utf8, { [3136292561] = 1101038139, [3500646678] = 636889656, [1342077730] = 45512148 }, 451740304)
	tbl3 = { utf8.nfcnormalize("퇮궾퀒쿹ḩ쫰옠"):byte(1, -1) }
	tbl4 = { utf8.nfdnormalize("홸썥붱샞슑펲쏖Ĩ"):byte(1, -1) }
	n6 = v27 + 28879845
end

local v23, v24, v25, v26, v27, v28, v29, v30, v31, v32
local v33, v34, v35, v36, v37, v38

do
	local v39 = tbl4[50]
	bit32.bxor(9115, v39)
	local v40 = bit32.bxor(v22, 134833233)
	fn4(v39, v40)
	v23 = tbl4[42]
	bit32.bxor(9148, v23)
	fn4(v23, n4 + 2006779338)
	v24 = tbl4[55]
	bit32.bxor(5018, v24)
	fn4(v24, n6 - 4045807978)
	v25 = tbl4[48]
	bit32.bxor(4883, v25)
	local v41 = bit32.bxor(v22, 134833233)
	fn4(v25, v41)
	v26 = tbl4[45]
	bit32.bxor(4904, v26)
	fn4(v26, n4 - 2288187958)
	v27 = tbl4[24]
	bit32.bxor(4903, v27)
	local v42 = bit32.bxor(n6, 287973790)
	fn4(v27, v42)
	v28 = tbl4[23]
	bit32.bxor(4874, v28)
	local v43 = bit32.bxor(v22, 134833233)
	fn4(v28, v43)
	v29 = tbl4[44]
	bit32.bxor(10555, v29)
	fn4(v29, n4 - 2288187958)
	v30 = tbl4[11]
	bit32.bxor(10239, v30)
	fn4(v30, n6 + 249159318)
	v31 = tbl4[57]
	bit32.bxor(10209, v31)
	local v44 = bit32.bxor(v22, 134833233)
	fn4(v31, v44)
	v32 = tbl3[16]
	bit32.bxor(10163, v32)
	local v45 = bit32.bxor(n4, 2288455370)
	fn4(v32, v45)
	v33 = tbl3[6]
	bit32.bxor(10187, v33)
	fn4(v33, n6 - 4045807978)
	local v46 = tbl4[15]
	bit32.bxor(6587, v46)
	local v47 = bit32.bxor(v22, 134833233)
	fn4(v46, v47)
	v34 = bit32.bxor(v22, v39)
	v35 = tbl4[3]
	bit32.bxor(6533, v35)
	local v48 = bit32.bxor(n4, 2288455370)
	fn4(v35, v48)
	v36 = tbl4[20]
	bit32.bxor(6536, v36)
	fn4(v36, n6 - 4045807978)
	v37 = tbl3[19]
	bit32.bxor(6634, v37)
	v38 = v46
end

local v39 = bit32.bxor(v34, 134833364)
fn4(v37, v39)
local v40
v40 = tbl3[18]
bit32.bxor(12605, v40)
fn4(v40, n4 + 2006779338)
local v41
v41 = tbl3[7]
bit32.bxor(12652, v41)
fn4(v41, n6 + 249159318)
local v42
v42 = tbl4[53]
bit32.bxor(12571, v42)
local v43 = bit32.bxor(v34, 134833364)
fn4(v42, v43)

do
	local v44 = tbl4[47]
	bit32.bxor(12798, v44)
	local v45 = bit32.bxor(n4, 2288455370)
	fn4(v44, v45)
end

local v44
v44 = tbl4[25]
bit32.bxor(6737, v44)
fn4(v44, n6 + 249159318)
local v45
v45 = tbl4[33]
bit32.bxor(6764, v45)

do
	local n7 = bit32.bxor(v34, 134833364) + 3212061550
	local v46 = table.pack(bit32.band(n, 4294967295))
	local v47 = table.pack(bit32.band(v46[1], 65535))
	local v48 = bit32.band(11118 * v47[1] + bit32.lshift(bit32.band(11118 * bit32.rshift(v46[1], 16) + 49012 * v47[1], 65535), 16), 4294967295)
	local v49 = table.pack(bit32.band(bit32.bnot(n), 4294967295))
	local v50 = table.pack(bit32.band(v49[1], 65535))
	fn4(v45, n7 + (v48 + bit32.band(11118 * v50[1] + bit32.lshift(bit32.band(11118 * bit32.rshift(v49[1], 16) + 49012 * v50[1], 65535), 16), 4294967295)))
end

local v46
v46 = tbl4[60]
bit32.bxor(6752, v46)
fn4(v46, n4 + 2006779338)
local v47, v48, v49, v50, v51

do
	local v52 = tbl3[21]
	bit32.bxor(12048, v52)
	local v53 = bit32.bor(n4, v23)
	local v54 = bit32.bxor(n6, 287973790)
	fn4(v52, v54)
	v47 = tbl4[51]
	bit32.bxor(12048, v47)
	local v55 = bit32.bxor(v34, 134833364)
	fn4(v47, v55)
	v48 = tbl4[58]
	bit32.bxor(12103, v48)
	fn4(v48, v53 + 2006779336)
	v49 = tbl4[41]
	bit32.bxor(12069, v49)
	v50 = v52
	fn4(v49, n6 - 4045807978)
	local v56 = tbl4[46]
	bit32.bxor(1539, v56)
	local v57 = bit32.bxor(v34, 134833364)
	fn4(v56, v57)
	local v58 = tbl4[1]
	bit32.bxor(1545, v58)
	local v59 = bit32.bxor(v53, 2288455368)
	fn4(v58, v59)
	v51 = bit32.bxor(v53, v24)
end

local v52
v52 = tbl4[30]
bit32.bxor(1922, v52)
fn4(v52, n6 - 4045807978)
local v53
v53 = tbl4[16]
bit32.bxor(1556, v53)
local v54 = bit32.bxor(v34, 134833364)
fn4(v53, v54)
local v55
v55 = tbl3[12]
bit32.bxor(11722, v55)
fn4(v55, v51 + 2006779433)
local v56
v56 = tbl4[4]
bit32.bxor(11703, v56)
fn4(v56, n6 + 249159318)

do
	local v57 = tbl4[61]
	bit32.bxor(11651, v57)
	local v58 = bit32.bxor(v34, 134833364)
	fn4(v57, v58)
end

local v57
v57 = tbl4[56]
bit32.bxor(11756, v57)
fn4(v57, v51 + 2006779433)
local v58
v58 = tbl4[64]
bit32.bxor(8451, v58)
local v59 = bit32.bxor(n6, 287973790)
fn4(v58, v59)
local v60
v60 = tbl4[34]
bit32.bxor(8655, v60)
local v61 = bit32.bxor(v34, 134833364)
fn4(v60, v61)

do
	local v62 = tbl4[28]
	bit32.bxor(8205, v62)
	local v63 = bit32.bxor(v51, 2288455209)
	fn4(v62, v63)
end

local v62
v62 = tbl3[17]
bit32.bxor(8634, v62)
local v63 = bit32.bxor(n6, 287973790)
fn4(v62, v63)
local v64
v64 = tbl4[38]
bit32.bxor(8669, v64)
local v65 = bit32.bxor(v34, 134833364)
fn4(v64, v65)
local v66, v67, v68, v69, n7

do
	local v70 = tbl4[31]
	bit32.bxor(6213, v70)
	local v71 = bit32.bxor(v51, 2288455209)
	fn4(v70, v71)
	v66 = tbl4[65]
	bit32.bxor(6266, v66)
	fn4(v66, n6 - 4045807978)
	v67 = tbl4[9]
	bit32.bxor(6254, v67)
	local v72 = bit32.bxor(v34, 134833364)
	fn4(v67, v72)
	v68 = tbl4[29]
	bit32.bxor(6191, v68)
	local v73 = bit32.bxor(v51, 2288455209)
	fn4(v68, v73)
	local v74 = v25
	v69 = v70
	n7 = n6 - v74
end

local v70, v71, v72, v73

do
	local v74 = tbl4[8]
	v70 = bit32.bxor(v34, v26)
	bit32.bxor(234, v74)
	fn4(v74, n7 + 249159463)
	v71 = tbl4[10]
	bit32.bxor(5428, v71)
	local v75 = bit32.bxor(v70, 134833252)
	fn4(v71, v75)
	v72 = tbl4[7]
	bit32.bxor(62, v72)
	fn4(v72, v51 - 2288187863)
	local v76 = tbl4[39]
	bit32.bxor(5543, v76)
	v73 = v74
	fn4(v76, n7 + 249159463)
end

do
	local v74 = tbl3[9]
	bit32.bxor(3252, v74)
	local v75 = bit32.bxor(v70, 134833252)
	fn4(v74, v75)
end

do
	local v74 = tbl4[63]
	bit32.bxor(3231, v74)
	local v75 = bit32.bxor(v51, 2288455209)
	fn4(v74, v75)
end

do
	local v74 = tbl4[5]
	bit32.bxor(3243, v74)
	local v75 = bit32.bxor(n7, 287973679)
	fn4(v74, v75)
end

do
	local v74 = tbl4[40]
	bit32.bxor(3294, v74)
	local v75 = bit32.bxor(v70, 134833252)
	fn4(v74, v75)
end

local v74 = tbl3[8]
bit32.bxor(12543, v74)
fn4(v74, v51 - 2288187863)
local v75 = tbl3[13]
bit32.bxor(12416, v75)
fn4(v75, n7 - 4045807833)

do
	local v76 = tbl3[5]
	bit32.bxor(12104, v76)
	local v77 = bit32.bxor(v70, 134833252)
	fn4(v76, v77)
end

local v76 = tbl4[36]
bit32.bxor(12112, v76)
fn4(v76, v51 - 2288187863)
local v77 = tbl4[12]
bit32.bxor(12340, v77)
fn4(v77, n7 + 249159463)

do
	local v78 = tbl4[52]
	bit32.bxor(11949, v78)
	local v79 = bit32.bxor(v70, 134833252)
	fn4(v78, v79)
end

local v78 = tbl4[17]
bit32.bxor(11354, v78)
fn4(v78, v51 + 2006779433)
local v79 = tbl3[1]
bit32.bxor(11275, v79)
fn4(v79, n7 + 249159463)

do
	local v80 = tbl4[27]
	bit32.bxor(11378, v80)
	local v81 = bit32.bxor(v70, 134833252)
	fn4(v80, v81)
end

local v80, v81

do
	local v82 = tbl3[2]
	bit32.bxor(11874, v82)
	fn4(v82, v51 - 2288187863)
	local v83 = tbl3[14]
	local v84 = table.pack(bit32.band(v51, 4294967295))
	local v85 = table.pack(bit32.band(v27, 4294967295))
	local v86 = table.pack(bit32.band(v84[1], 65535))
	local v87 = table.pack(bit32.rshift(v84[1], 16))
	local v88 = table.pack(bit32.band(v85[1], 65535))
	v80 = bit32.band(v86[1] * v88[1] + bit32.lshift(bit32.band(v86[1] * bit32.rshift(v85[1], 16) + v87[1] * v88[1], 65535), 16), 4294967295)
	bit32.bxor(12184, v83)
	local v89 = bit32.bxor(n7, 287973679)
	fn4(v83, v89)
	local v90 = tbl4[18]
	bit32.bxor(11852, v90)
	local v91 = bit32.bxor(v70, 134833252)
	fn4(v90, v91)
	v81 = bit32.bxor(v70, v28)
	local v92 = tbl4[66]
	bit32.bxor(11864, v92)
	local v93 = v82
	local v94 = bit32.bxor(v80, 2672295541)
	fn4(v92, v94)
end

local v82 = tbl4[35]
bit32.bxor(1297, v82)
fn4(v82, n7 + 249159463)

do
	local v83 = tbl4[2]
	bit32.bxor(1936, v83)
	local v84 = bit32.bxor(v81, 134833377)
	fn4(v83, v84)
end

do
	local v83 = tbl4[22]
	bit32.bxor(1992, v83)
	local v84 = bit32.bxor(v80, 2672295541)
	fn4(v83, v84)
end

local v83 = tbl4[26]
bit32.bxor(1958, v83)
fn4(v83, n7 - 4045807833)

do
	local v84 = tbl4[54]
	bit32.bxor(4338, v84)
	local v85 = bit32.bxor(v81, 134833377)
	fn4(v84, v85)
end

local v84 = tbl4[59]
bit32.bxor(4112, v84)
fn4(v84, v80 - 2135091603)
local v85 = tbl4[13]
bit32.bxor(4248, v85)
fn4(v85, n7 - 4045807833)
local v86 = tbl3[15]
bit32.bxor(4151, v86)
fn4(v86, 278039163)
local v87 = tbl4[14]
bit32.bxor(4096, v87)
fn4(v87, 278039163)
local v88 = tbl3[4]
bit32.bxor(1677, v88)
fn4(v88, 278039163)
local v89 = tbl3[11]
bit32.bxor(1580, v89)
fn4(v89, 278039163)
local v90 = tbl4[62]
bit32.bxor(1696, v90)
fn4(v90, 278039163)
local v91 = tbl4[21]
bit32.bxor(1779, v91)
fn4(v91, 278039163)
local v92 = tbl4[19]
bit32.bxor(1618, v92)
fn4(v92, 278039163)
local v93 = tbl3[3]
bit32.bxor(1725, v93)
fn4(v93, 278039163)
local v94 = tbl3[10]
bit32.bxor(10304, v94)
fn4(v94, 278039163)
local v95 = tbl4[49]
bit32.bxor(10621, v95)
fn4(v95, 278039163)
local v96 = tbl3[20]
bit32.bxor(9518, v96)
fn4(v96, 278039163)
local v97 = tbl4[6]
bit32.bxor(9488, v97)
fn4(v97, 278039163)
local v98 = tbl4[43]
bit32.bxor(9552, v98)
fn4(v98, 278039163)
local v99 = tbl4[32]
bit32.bxor(9541, v99)
fn4(v99, 278039163)
local v100
local v101 = tbl4[37]
bit32.bxor(10237, v101)
v100 = bit32.bor(n7, v29)
fn4(v101, 278039163)
fn12(new4, "new")
fn13(new4, nil)
local ScreenGui
ScreenGui = new("ScreenGui")
local v102

do
	local Frame = new("Frame")
	Frame.Position = udim2(0, 0, 0, 0)
	Frame.Size = udim2(0, 287, 0, 114)
	Frame.Parent = ScreenGui
	local Path2D = new("Path2D")
	Path2D.Parent = Frame
	v102 = Path2D
end

do
	local setControlPoints = v102.SetControlPoints
	local tbl5 = {}
	local v103 = new4(udim2(0, -6, 0.5, -9), udim2(0, 0, 0, 0), udim2(0.125, -3, 0, 1))
	local v104 = new4(udim2(0.125, -7, 0, -6), udim2(0.125, 6, 0, 6), udim2(0, 0, 0, 0))
	local v105 = new4(udim2(0, 0, 0, -8), udim2(0, -1, 0, -8), udim2(0, 6, 0, -5))
	local v106 = udim2(0.1875, 9, 0, 1)
	local v107 = udim2(0, -7, 0, -5)
	tbl5[1] = v103
	tbl5[2] = v104
	tbl5[3] = v105

	do
		local values = table.pack(new4(v106, v107, udim2(0, 0, 0, 0)))
		table.move(values, 1, values.n, 4, tbl5)
	end

	setControlPoints(v102, tbl5)
end

do
	local length = v102:GetLength()
	local unpack_ = string.unpack
	local pack = string.pack
	local v103 = bit32.band(length - length % 1, 536870911)
	bit32.bxor(10841, v103)
	fn5(unpack_("<I4", pack("<f", length)), 4)
end

local n8

do
	local positionOnCurve = v102:GetPositionOnCurve(0.125)
	local unpack_ = string.unpack
	local pack = string.pack
	local scale = positionOnCurve.X.Scale
	local v103 = bit32.band(scale - scale % 1, 536870911)
	bit32.bxor(8710, v103)
	fn5(unpack_("<I4", pack(">f", scale)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	n8 = v80 + v30
	local scale2 = positionOnCurve.Y.Scale
	local v104 = bit32.band(scale2 - scale2 % 1, 536870911)
	bit32.bxor(8721, v104)
	fn5(unpack_2("<I4", pack2("<f", scale2)), 4)
end

local v103, v104

do
	local positionOnCurve = v102:GetPositionOnCurve(0.78571426868438721)
	local unpack_ = string.unpack
	local pack = string.pack
	local scale = positionOnCurve.X.Scale
	local v105 = bit32.band(scale - scale % 1, 536870911)
	bit32.bxor(9012, v105)
	fn5(unpack_(">I4", pack(">f", scale)), 4)
	local unpack_2 = string.unpack
	v103 = bit32.bor(v100, v31)
	local pack2 = string.pack
	v104 = bit32.bxor(v81, v32)
	local scale2 = positionOnCurve.Y.Scale
	local v106 = bit32.band(scale2 - scale2 % 1, 536870911)
	bit32.bxor(536862269, v106)
	fn5(unpack_2(">I4", pack2("<f", scale2)), 4)
end

do
	local tangentOnCurve = v102:GetTangentOnCurve(0.1666666716337204)
	local unpack_ = string.unpack
	local pack = string.pack
	local x = tangentOnCurve.X
	local v105 = bit32.band(x - x % 1, 536870911)
	bit32.bxor(8670, v105)
	fn5(unpack_("<I4", pack(">f", x)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local y = tangentOnCurve.Y
	local v106 = bit32.band(y - y % 1, 536870911)
	bit32.bxor(536862214, v106)
	fn5(unpack_2("<I4", pack2(">f", y)), 4)
end

do
	local tangentOnCurve = v102:GetTangentOnCurve(0.80000001192092896)
	local unpack_ = string.unpack
	local pack = string.pack
	local x = tangentOnCurve.X
	local v105 = bit32.band(x - x % 1, 536870911)
	bit32.bxor(12966, v105)
	fn5(unpack_("<I4", pack("<f", x)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local y = tangentOnCurve.Y
	local v106 = bit32.band(y - y % 1, 536870911)
	bit32.bxor(13147, v106)
	fn5(unpack_2(">I4", pack2(">f", y)), 4)
end

do
	local positionOnCurveArcLength = v102:GetPositionOnCurveArcLength(0.60000002384185791)
	local unpack_ = string.unpack
	local pack = string.pack
	local scale = positionOnCurveArcLength.X.Scale
	local v105 = bit32.band(scale - scale % 1, 536870911)
	bit32.bxor(3490, v105)
	fn5(unpack_(">I4", pack(">f", scale)), 4)
	local unpack_2 = string.unpack
	local pack2 = string.pack
	local scale2 = positionOnCurveArcLength.Y.Scale
	local v106 = bit32.band(scale2 - scale2 % 1, 536870911)
	bit32.bxor(536867342, v106)
	fn5(unpack_2("<I4", pack2(">f", scale2)), 4)
end

local n9, v105, v106

do
	local v107, v108

	do
		local positionOnCurveArcLength = v102:GetPositionOnCurveArcLength(0.5)
		local unpack_ = string.unpack
		local pack = string.pack
		local scale = positionOnCurveArcLength.X.Scale
		local v109 = bit32.band(scale - scale % 1, 536870911)
		bit32.bxor(6038, v109)
		fn5(unpack_(">I4", pack(">f", scale)), 4)
		local unpack_2 = string.unpack
		v107 = bit32.bxor(n8, v33)
		local pack2 = string.pack
		local scale2 = positionOnCurveArcLength.Y.Scale
		local v110 = bit32.band(scale2 - scale2 % 1, 536870911)
		bit32.bxor(536864691, v110)
		local v111 = unpack_2(">I4", pack2(">f", scale2))
		v108 = bit32.bxor(v104, v38)
		fn5(v111, 4)
	end

	do
		local positionOnCurveArcLength = v102:GetPositionOnCurveArcLength(0.30769231915473938)
		local unpack_ = string.unpack
		local pack = string.pack
		local scale = positionOnCurveArcLength.X.Scale
		local v109 = bit32.band(scale - scale % 1, 536870911)
		bit32.bxor(412, v109)
		fn5(unpack_("<I4", pack(">f", scale)), 4)
		local unpack_2 = string.unpack
		local pack2 = string.pack
		n9 = v103 // v35
		local scale2 = positionOnCurveArcLength.Y.Scale
		local v110 = bit32.band(scale2 - scale2 % 1, 536870911)
		bit32.bxor(10922, v110)
		fn5(unpack_2(">I4", pack2(">f", scale2)), 4)
	end

	do
		local tangentOnCurveArcLength = v102:GetTangentOnCurveArcLength(0.25)
		local unpack_ = string.unpack
		local pack = string.pack
		local x = tangentOnCurveArcLength.X
		local v109 = bit32.band(x - x % 1, 536870911)
		bit32.bxor(10970, v109)
		fn5(unpack_(">I4", pack(">f", x)), 4)
		local unpack_2 = string.unpack
		local pack2 = string.pack
		local y = tangentOnCurveArcLength.Y
		local v110 = bit32.band(y - y % 1, 536870911)
		bit32.bxor(536859959, v110)
		fn5(unpack_2("<I4", pack2("<f", y)), 4)
	end

	do
		local tangentOnCurveArcLength = v102:GetTangentOnCurveArcLength(0.3125)
		local unpack_ = string.unpack
		local pack = string.pack
		local x = tangentOnCurveArcLength.X
		local v109 = bit32.band(x - x % 1, 536870911)
		bit32.bxor(11434, v109)
		fn5(unpack_("<I4", pack("<f", x)), 4)
		local unpack_2 = string.unpack
		local pack2 = string.pack
		local y = tangentOnCurveArcLength.Y
		local v110 = bit32.band(y - y % 1, 536870911)
		bit32.bxor(536859434, v110)
		fn5(unpack_2(">I4", pack2("<f", y)), 4)
	end

	ScreenGui:Destroy()
	fn11(math, { [3812484181] = 2057331212, [1948399079] = 645387610, [1956428105] = 834981963 }, 451740304)
	local tbl5 = { [3341776748] = 1677700625 }
	v105 = bit32.bor(v107, v36)
	tbl5[3334326392] = 894957371
	v106 = bit32.bxor(v108, v37)
	tbl5[839007316] = 78665835
	tbl5[1832104151] = 1027382934
	tbl5[1508866059] = 1900752825
	fn11(v18, tbl5, 451740304)
end

fn11(v13, { [749292034] = 735755774, [2649152023] = 2114820840 }, 451740304)
local v107
v107 = game
local fn14
local v108 = workspace

fn14 = function(arg, arg2, arg3)
	local n10 = 3037449533
	local n11 = 373081319
	local v109 = arg
	local v110 = arg2
	local v111 = arg3
	local kind = type(v110)
	fn8("userdata", kind)

	if not nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local kind2 = typeof(v110)
	fn8("Instance", kind2)

	if not nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local parent = v110.Parent
	local parent2 = v110.Parent

	if tbl2[not parent] then
		fn8(parent, parent2)

		if not nil then
			local v112 = fn5
			local v113 = bit32.bor(n10, v109)
			v112(122777852, 4)
			n2 = 177091294
			fn6()
			n10 = v113 + 4250918336
		end
	end

	local name = v110.Name
	local name2 = v110.Name
	local kind3 = type(name)
	fn8("string", kind3)

	if not nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	fn8(name, name2)

	if not nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local n12 = #name
	fn8(n12, #name2)
	local v112

	if nil then
		v112 = n12
	else
		v112 = n12
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local v113 = tostring
	local v114 = bit32.bxor(v109, 492030853)
	fn8(v113(v110), name)

	if not nil then
		local v115 = fn5
		local v116 = bit32.rshift(n11, 8)
		v115(122777852, 4)
		n2 = 177091294
		fn6()
		n11 = v116 + 371623971
	end

	fn8(v111, v110.ClassName)

	if not nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local changed = v110.Changed
	fn8(changed, v110.Changed)

	if nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local v115 = bit32.band(n10, v114)

	if not nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local connect = changed.Connect
	local connect2 = changed.Connect
	fn12(connect, "Connect")
	fn12(connect2, "Connect")
	local v116 = fn8
	local n13 = bit32.bxor(v114, v115) + 4230019148
	local v117 = table.pack(bit32.band(v112, 4294967295))
	local v118 = table.pack(bit32.band(v117[1], 65535))
	local v119 = bit32.band(63564 * v118[1] + bit32.lshift(bit32.band(63564 * bit32.rshift(v117[1], 16) + 64544 * v118[1], 65535), 16), 4294967295)
	local v120 = table.pack(bit32.band(bit32.bnot(v112), 4294967295))
	local v121 = table.pack(bit32.band(v120[1], 65535))
	local n14 = n13 + (v119 + bit32.band(63564 * v121[1] + bit32.lshift(bit32.band(63564 * bit32.rshift(v120[1], 16) + 64544 * v121[1], 65535), 16), 4294967295))
	v116(connect, connect2)

	if nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local flag = false
	local descendantRemoving = v110.DescendantRemoving
	local connect3 = descendantRemoving.Connect
	local v122 = bit32.bxor(v115, 396585705)

	local function fn15()
		bit32.bxor(v122, 497812661)
		v122 = bit32.bxor(v122, 3131598943)
		flag = true
	end

	v122 = bit32.bxor(v122, n11 + 4166891906)
	local v123 = connect3(descendantRemoving, fn15)

	if nil then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	else
	end

	local v124 = bit32.bor(n11, n14)

	if nil then
		local disconnect

		repeat
			disconnect = v123.Disconnect
		until v124 ~= 110686292

		fn12(disconnect, "Disconnect")
		fn13(disconnect, nil)
		disconnect(v123)

		if nil then
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		local wait2 = changed.Wait
		fn12(wait2, "Wait")
		local create = coroutine.create
		local v125 = bit32.bxor(n14, 371584744)

		local function fn16()
			local v126 = wait2
			local v127 = changed

			if nil then
				v125 = bit32.bxor(v125, 428517177)
			end

			return (v126(v127))
		end

		v125 = bit32.bxor(v125, v115 + 163534927)
		local v126 = create(fn16)
		local v127, v128 = coroutine.resume(v126)
		local v129 = tbl2[not v127]
		local flag2 = not v129
		local flag3

		if v129 then
			flag3 = tbl2[not v128]
		else
			flag3 = flag2
		end

		if not flag3 then
			local v130 = coroutine.status(v126)
			flag3 = not fn8("suspended", v130)
		end

		if flag3 then
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		local ok, result = pcall(coroutine.close, v126)
		local v130 = tbl2[not ok]
		local flag4 = not v130
		local flag5

		if v130 then
			flag5 = not tbl2[not result]
		else
			flag5 = flag4
		end

		if not flag5 then
			local v131 = coroutine.status(v126)
			flag5 = not fn8("dead", v131)
		end

		if flag5 then
			fn5(122777852, 4)
			n2 = 177091294

			if v124 + 143879589 == 186064595 then
				error("devirt: symbolic value store into proto array (at 248:1146)")
			end

			error("devirt: symbolic value store into proto array (at 248:915)")
		end

		local v131 = getmetatable(v110)
		fn8("The metatable is locked", v131)

		if not nil then
			repeat
				fn5(122777852, 4)
				n2 = 177091294
			until n14 ~= 331062788

			fn6()
		end

		local flag6 = bit32.bxor(v115, 206642325) == 139645116
		return
	end

	error("devirt: symbolic value store into proto array (at 248:1015)")
end

fn14(329262956, v107, "DataModel")
fn14(329262956, v108, "Workspace")

if fn8(v107, v108.Parent) then
	fn4(226, 278039163)
	n2 = v20
else
	fn5(122777852, 4)
	n2 = 177091294
	fn6()
	n9 = n9 // v40 + 196684
end

local v109

do
	local Folder = new("Folder")
	fn14(329262956, Folder, "Folder")
	local ok, result = pcall(Folder.FindFirstAncestor, UDim.new(0.21046352386474609, -13), 1611185326)
	local flag = not ok

	if not tbl2[flag] then
		fn5(fn10(127686172, result), 4)
	end

	local v110 = n2

	if tbl2[flag] then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	else
		fn4(175, 278039163)
		n2 = v110
	end

	local children, v111, v112 = Folder:GetChildren()

	local v113 = (function(iterator, state, control)
		local yield = coroutine.yield

		local step = coroutine.wrap(function()
			yield()

			for key, value in iterator, state, control do
				yield(true, key, value)
			end
		end)

		step()
		return step
	end)(children, v111, v112)

	local v114 = table.pack(v113())

	if v114[1] then
		repeat
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
			local v115 = table.pack(v113())
		until not v115[1]
	end

	v109 = nil
	Folder:Destroy()
	local v115 = n2
	local v116 = Folder
	local Folder2 = new("Folder", v116)
	fn14(329262956, Folder2, "Folder")
	local v117

	if fn8(v116, Folder2.Parent) then
		v117 = v115
		fn4(178, 278039163)
		n2 = v117
	else
		v117 = v115
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	if fn8(Folder2.Parent, Folder2.Parent) then
		fn4(252, 278039163)
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local waitForChild = v116.WaitForChild
	fn12(waitForChild, "WaitForChild")
	fn13(waitForChild, nil)
	local name = tostring(363104490)
	Folder2.Name = name
	local v118 = waitForChild(v116, name)

	if fn8(Folder2, v118) then
		fn4(24, 278039163)
	else
		fn5(122777852, 4)
		local v119 = bit32.bor(n9, v41)
		n2 = 177091294
		fn6()
		n9 = bit32.bxor(v119, 64)
	end

	v116:Destroy()
	Folder2:Destroy()

	if tbl2[not Folder2.Parent] then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	else
		fn4(57, 278039163)
	end

	if tbl2[not pcall(function()
		Folder2.Parent = v116
	end)] then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	else
		fn4(10, 278039163)
	end

	n2 = v117
end

local n10

do
	local HttpService = v107:GetService("HttpService")
	fn14(329262956, HttpService, "HttpService")
	local v110 = n2
	local v111

	if fn8(v107, HttpService.Parent) then
		fn4(253, 278039163)
		n2 = v110
		v111 = v110
	else
		v111 = v110
		local v112 = bit32.bxor(v106, v42)
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
		v106 = bit32.bxor(v112, 135)
	end

	local RunService = v107:GetService("RunService")
	fn14(329262956, RunService, "RunService")
	local v112 = fn8(v107, RunService.Parent)
	local v113 = bit32.band(v105, v44)

	if v112 then
		fn4(128, 278039163)
		n2 = v111
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	fn12(RunService.IsStudio, "IsStudio")
	fn12(RunService.IsClient, "IsClient")
	fn12(RunService.IsServer, "IsServer")
	fn13(RunService.IsStudio)
	fn13(RunService.IsClient)
	n10 = v113 * v45
	fn13(RunService.IsServer)
	RunService:IsServer()

	if nil then
		local StarterPlayer = v107:GetService("StarterPlayer")
		fn14(329262956, StarterPlayer, "StarterPlayer")
		fn8(v107, StarterPlayer.Parent)
		local v114

		if nil then
			v114 = StarterPlayer
		else
			v114 = StarterPlayer
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		local children, v115, v116 = v114:GetChildren()
		local n11 = 0

		local v117 = (function(iterator, state, control)
			local yield = coroutine.yield

			local step = coroutine.wrap(function()
				yield()

				for key, value in iterator, state, control do
					yield(true, key, value)
				end
			end)

			step()
			return step
		end)(children, v115, v116)

		local v118 = table.pack(v117())

		if v118[1] then
			repeat
				n11 += 1
				local v119 = table.pack(v117())
			until not v119[1]
		end

		v109 = nil

		if nil then
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end
	end

	if tbl2[not pcall(v107.GetChildren)] then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	else
		fn4(211, 278039163)
		n2 = v111
	end
end

local v110, v111, v112, n11

do
	local viewer

	do
		local v113 = Enum
		local v114 = n2

		if fn8(type(v113), "userdata") then
			fn4(179, 278039163)
			n2 = v114
			v110 = v114
		else
			v110 = v114
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		if fn8(typeof(v113), "Enums") then
			fn4(217, 278039163)
		else
			fn5(122777852, 4)
			local v115 = bit32.bxor(n9, v46)
			n2 = 177091294
			fn6()
			n9 = v115 + 168
		end

		local v115 = getmetatable(v113)

		if fn8("The metatable is locked", v115) then
			fn4(242, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		viewer = v113.HumanoidDisplayDistanceType.Viewer
	end

	if fn8(type(viewer), "userdata") then
		fn4(176, 278039163)
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	if fn8(typeof(viewer), "EnumItem") then
		fn4(94, 278039163)
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	local v113 = getmetatable(viewer)

	if fn8("The metatable is locked", v113) then
		fn4(97, 278039163)
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	fn12(viewer.IsA, "IsA")
	fn13(viewer.IsA)
	local n12, v114

	do
		local name = viewer.Name
		local value = viewer.Value

		if fn8(type(name), "string") then
			fn4(253, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
			n10 = n10 + v50 - 160
		end

		local v115 = fn8(type(value), "number")
		local v116 = bit32.bxor(v106, v47)

		if v115 then
			fn4(254, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		local enumType = viewer.EnumType

		if fn8(viewer, enumType[name]) then
			fn4(4, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		if fn8(type(enumType), "userdata") then
			fn4(118, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
			n9 = n9 - v48 + 225
		end

		if fn8(typeof(enumType), "Enum") then
			fn4(113, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		local n13 = bit32.bxor(v116, v49) + 2853280007
		local v117 = table.pack(bit32.band(n5, 4294967295))
		local v118 = table.pack(bit32.band(v117[1], 65535))
		local v119 = bit32.band(39175 * v118[1] + bit32.lshift(bit32.band(39175 * bit32.rshift(v117[1], 16) + 43537 * v118[1], 65535), 16), 4294967295)
		local v120 = table.pack(bit32.band(bit32.bnot(n5), 4294967295))
		local v121 = table.pack(bit32.band(v120[1], 65535))
		local n14 = n13 + (v119 + bit32.band(39175 * v121[1] + bit32.lshift(bit32.band(39175 * bit32.rshift(v120[1], 16) + 43537 * v121[1], 65535), 16), 4294967295))
		local v122 = getmetatable(enumType)

		if fn8("The metatable is locked", v122) then
			fn4(83, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		fn12(enumType.FromName, "FromName")
		fn12(enumType.FromValue, "FromValue")
		fn13(enumType.FromName)
		fn13(enumType.FromValue)
		local v123 = enumType:FromName(name)

		if fn8(viewer, v123) then
			fn4(72, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		local v124 = enumType:FromValue(value)

		if fn8(viewer, v124) then
			fn4(22, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		n12 = n9 - v52
		local new5 = v16.new
		fn12(new5, "new")
		fn13(new5, {})
		local v125 = new5(781456580)

		if fn8(type(v125), "userdata") then
			fn4(114, 278039163)
			n2 = v110
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		if fn8(typeof(v125), "Random") then
			fn4(68, 278039163)
		else
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		fn12(v125.NextUnitVector, "NextUnitVector")
		fn12(v125.NextInteger, "NextInteger")
		local nextNumber = v125.NextNumber
		v111 = bit32.band(n10, v53)
		fn12(nextNumber, "NextNumber")
		v112 = bit32.bxor(n14, v55)
		fn12(v125.Shuffle, "Shuffle")
		fn12(v125.Clone, "Clone")
		v114 = new5(1407646542)
	end

	do
		local unpack_ = string.unpack
		local pack = string.pack
		local v115 = v114:NextNumber()
		local v116 = bit32.band(v115 - v115 % 1, 536870911)
		bit32.bxor(6528, v116)
		fn5(unpack_(">I4", pack("<f", v115)), 4)
	end

	local v115 = v114:NextInteger(634, 1472)
	bit32.bxor(7402, v115)
	fn5(v115, 4)
	local v116 = v114:NextInteger(95, 907)
	bit32.bxor(7070, v116)
	fn5(v116, 4)

	do
		local unpack_ = string.unpack
		local pack = string.pack
		local v117 = v114:NextNumber()
		local v118 = bit32.band(v117 - v117 % 1, 536870911)
		bit32.bxor(3651, v118)
		fn5(unpack_(">I4", pack("<f", v117)), 4)
	end

	do
		local unpack_ = string.unpack
		local pack = string.pack
		n11 = n12 + v56
		local v117 = v114:NextNumber()
		local v118 = bit32.band(v117 - v117 % 1, 536870911)
		bit32.bxor(3602, v118)
		fn5(unpack_(">I4", pack(">f", v117)), 4)
	end

	local v117 = v114:NextInteger(313, 1028)
	bit32.bxor(9753, v117)
	fn5(v117, 4)
	local v118 = v114:NextInteger(75, 867)
	bit32.bxor(9836, v118)
	fn5(v118, 4)
	local v119 = v114:NextInteger(242, 1206)
	bit32.bxor(9904, v119)
	fn5(v119, 4)

	do
		local clone = v114:Clone()
		local v120 = clone:NextInteger(324, 1199)
		bit32.bxor(6411, v120)
		fn5(v120, 4)
		local v121 = v114:NextInteger(377, 881)
		bit32.bxor(7757, v121)
		fn5(v121, 4)
		local unpack_ = string.unpack
		local pack = string.pack
		local v122 = clone:NextNumber()
		local v123 = bit32.band(v122 - v122 % 1, 536870911)
		bit32.bxor(7080, v123)
		fn5(unpack_(">I4", pack("<f", v122)), 4)
	end
end

local n12, v113, n13, v114

do
	local v115

	do
		local n14 = 284

		local tbl5 = {
			[3031045609] = 71,
			[3638070192] = n14,
			[2110336383] = 142,
			[1334072192] = 71,
			[3765866581] = n14,
			[3202761151] = n14,
			[1400160562] = 71,
			[276546227] = n14,
			[3954145169] = n14,
			[1349484671] = n14,
			[1541221731] = n14,
		}

		local v116 = bit32.band(v111, v57)
		tbl5[3522159585] = n14
		tbl5[2944104290] = 71
		tbl5[2759552103] = 71
		tbl5[2955973162] = n14
		tbl5[2725976793] = 71
		tbl5[3791117987] = n14
		tbl5[2046537887] = n14
		tbl5[420033566] = n14
		tbl5[3997414243] = n14
		tbl5[3333473580] = 71
		tbl5[48473125] = n14
		tbl5[530060672] = 71
		tbl5[3800208627] = 71
		tbl5[1190949753] = n14
		tbl5[2965681475] = n14
		tbl5[1376532701] = n14
		tbl5[1779081791] = 71
		tbl5[177690261] = n14
		tbl5[862213511] = 142
		tbl5[2508131515] = 71
		tbl5[2436577127] = 71
		local env = getfenv()
		local tbl6 = {}
		local tbl7 = {}
		local n15 = 0
		local tbl8 = { 0, 1, nil, v, 3 }

		while true do
			local v117 = tbl8[2]
			local v118 = tbl8[5]
			local n16 = tbl8[1] + v117
			local flag = v117 <= 0
			local flag2 = not flag
			local flag3 = n16 >= v118
			local flag4 = n16 <= v118

			if flag then
				if flag2 then
					flag3 = flag3 or flag4
				else
					flag4 = flag2
					flag3 = flag3 or flag4
				end
			else
				flag3 = flag

				if flag2 then
					flag3 = flag3 or flag4
				else
					flag3 = flag3 or flag2
				end
			end

			tbl8[1] = n16

			if flag3 then
				type(env)

				if not nil then
					if not nil then
						do
							tbl6[env] = true
							local n17 = 0

							for k in env, nil, nil do
								n17 += 1
								local kind = type(k)

								if fn8("string", kind) then
									if #k < 20 then
										local v119 = fn10(127686172, k)

										if not tbl7[v119] then
											n15 += tbl5[v119] or 0
											tbl7[v119] = true
											if n17 > 50 then
												break
											end
											continue
										end
									end
								end

								if n17 > 50 then
									break
								end
							end
						end

						do
							local v119 = n15
							v109 = nil
							local v120 = getmetatable(env)
							local flag5 = type(v120) == "table"
							local v121, value

							if flag5 then
								v121 = v119
								value = rawget(v120, "__index")
							else
								v121 = v119
								value = flag5
							end

							if value then
								local v122 = v121
								env = value
								n15 = v122
							else
								n15 = v121
								env = nil
							end
						end

						continue
					end
				end
			end

			break
		end

		v115 = tbl8[4]
		fn4(n15 < n14 and 71 or 92, 278039163)

		if nil then
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end

		local ok, result = pcall(assert, false)
		n12 = v116 * v58

		if ok or not result or type(result) ~= "string" then
			fn5(122777852, 4)
			n2 = 177091294
			fn6()
		end
	end

	local ok, result = pcall(function(Y,...)(...)[...]=nil;end)
	local ok2, result2 = pcall(function(Y,...)return(...)[...];end)
	local ok3, result3 = pcall(function(Y,...)return(...)();end)

	if ok or ok2 or ok3 then
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
		v112 = bit32.bxor(bit32.bxor(v112, v60), 225)
	end

	local function fn15(arg, arg2, arg3)
		local n14 = 1441214650
		local n15 = 120579448
		local v116 = arg
		local v117 = arg2
		local v118 = arg3
		local v119 = nil
		local v120, n16, n17 = string.find(v116, "%:[^%s%S]*([0-9]+)[:\r\n][^%s%S]*")
		local flag = not v120
		local flag2

		if v120 then
			flag2 = not n16
		else
			flag2 = flag
		end

		local flag3, v121, v122, n18, v123, v124, n19, v125, v126, str, v127, v128, v129, tbl5, n20, v130, v131, v132, n21, flag4, v133, n22, gsub, n23, v134, v135, v136, v137

		if flag2 then
			while true do
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				flag3 = bit32.bxor(n15, 287235234) ~= 428302548
				fn5(v120, 2)
				fn5(n16, 2)
				v121 = string.match(v116, "[:][^%w%W]*(%d%d*)[^%a%A]?[\n\r:][^%x%X]-")
				v122 = fn5

				if n17 then
					n18 = v121
				else
					n18 = v121
					n17 = 0
				end

				v122(n17 + 0, 2)
				v123 = fn5
				n18 = n18 or 0
				v123(n18 + 0, 2)
				v124 = string.gmatch(v116, "[%:][^%c%C]?([%d]+)[\n\r%:][^%a%A]?")
				n19 = v124()
				fn8(v124(), nil)

				if not nil then
					fn5(122777852, 4)
					n2 = 177091294
					fn6()
					n15 = v118 - 207690178
				end

				v125 = fn5

				if n19 then
					v126 = v125
				else
					v126 = v125
					n19 = 0
				end

				v126(n19 + 0, 2)
				str = string.sub(v116, v120 + 1, n16 - 1)
				v127 = string.char(string.byte(v116, v120 + 1, n16 - 1))
				v128 = string.byte(v116, v120 + 1, v120 + 1)
				fn5(str + 0, 2)
				fn5(v127 + 0, 2)
				fn4(v128, 278039163)
				v129 = bit32.bxor(n14, v118)
				tbl5 = { nil, v119, 1, v120 + 1 - 1, n16 - 1 + 0 }
				n20 = 0
				v130 = tbl5

				while true do
					v131 = v130[3]
					v132 = v130[5]
					n21 = v130[4] + v131
					flag4 = v131 <= 0
					v130[4] = n21

					if n21 <= v132 then
						n20 = n20 * 10 + string.byte(v116, n21, n21) - 48
					else
						break
					end
				end

				v119 = v130[2]
				fn5(n20, 2)
				v133 = nil
				n22 = 0
				gsub = string.gsub
				n23 = n15 - 3985038323

				n17 = function(arg4)
					v133 = arg4
					local v138 = n22
					bit32.bxor(n23, 66462023)
					n23 = bit32.bxor(n23, 3201989905)
					n22 = v138 + 1
				end

				n23 = bit32.bxor(n23, v129 - 1069225928)
				v134, v135 = gsub(v116, ":([%d]%d*)[%:\r\n]", n17, 1)
				n14 = v129 + v118
				fn8(n22, 1)

				if nil then
					v136 = v135
				else
					v136 = v135
					fn5(122777852, 4)
					n2 = 177091294
					fn6()
				end

				fn8(v136, 1)

				if not nil then
					fn5(122777852, 4)
					n2 = 177091294
					fn6()
				end

				v120 = fn5
				n16 = v133 or 0
				v120(n16 + 0, 2)
				fn8(string.sub(v116, 2, 2), v117)

				if not nil then
					fn5(122777852, 4)
					n2 = 177091294
					fn6()
				end

				v137 = fn4
				if not v137 then
					continue
				end
				break
			end
		else
			fn5(v120, 2)
			fn5(n16, 2)
			v121 = string.match(v116, "[:][^%w%W]*(%d%d*)[^%a%A]?[\n\r:][^%x%X]-")
			v122 = fn5

			if n17 then
				n18 = v121
			else
				n18 = v121
				n17 = 0
			end

			v122(n17 + 0, 2)
			v123 = fn5
			n18 = n18 or 0
			v123(n18 + 0, 2)
			v124 = string.gmatch(v116, "[%:][^%c%C]?([%d]+)[\n\r%:][^%a%A]?")
			n19 = v124()
			fn8(v124(), nil)

			if not nil then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				n15 = v118 - 207690178
			end

			v125 = fn5

			if n19 then
				v126 = v125
			else
				v126 = v125
				n19 = 0
			end

			v126(n19 + 0, 2)
			str = string.sub(v116, v120 + 1, n16 - 1)
			v127 = string.char(string.byte(v116, v120 + 1, n16 - 1))
			v128 = string.byte(v116, v120 + 1, v120 + 1)
			fn5(str + 0, 2)
			fn5(v127 + 0, 2)
			fn4(v128, 278039163)
			v129 = bit32.bxor(n14, v118)
			tbl5 = { nil, v119, 1, v120 + 1 - 1, n16 - 1 + 0 }
			n20 = 0
			v130 = tbl5

			while true do
				v131 = v130[3]
				v132 = v130[5]
				n21 = v130[4] + v131
				flag4 = v131 <= 0
				v130[4] = n21

				if n21 <= v132 then
					n20 = n20 * 10 + string.byte(v116, n21, n21) - 48
				else
					break
				end
			end

			v119 = v130[2]
			fn5(n20, 2)
			v133 = nil
			n22 = 0
			gsub = string.gsub
			n23 = n15 - 3985038323

			n17 = function(arg4)
				v133 = arg4
				local v138 = n22
				bit32.bxor(n23, 66462023)
				n23 = bit32.bxor(n23, 3201989905)
				n22 = v138 + 1
			end

			n23 = bit32.bxor(n23, v129 - 1069225928)
			v134, v135 = gsub(v116, ":([%d]%d*)[%:\r\n]", n17, 1)
			n14 = v129 + v118
			fn8(n22, 1)

			if nil then
				v136 = v135
			else
				v136 = v135
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
			end

			fn8(v136, 1)

			if not nil then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
			end

			v120 = fn5
			n16 = v133 or 0
			v120(n16 + 0, 2)
			fn8(string.sub(v116, 2, 2), v117)

			if not nil then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
			end

			v137 = fn4

			if not v137 then
				while true do
					fn5(122777852, 4)
					n2 = 177091294
					fn6()
					flag3 = bit32.bxor(n15, 287235234) ~= 428302548
					fn5(v120, 2)
					fn5(n16, 2)
					v121 = string.match(v116, "[:][^%w%W]*(%d%d*)[^%a%A]?[\n\r:][^%x%X]-")
					v122 = fn5

					if n17 then
						n18 = v121
					else
						n18 = v121
						n17 = 0
					end

					v122(n17 + 0, 2)
					v123 = fn5
					n18 = n18 or 0
					v123(n18 + 0, 2)
					v124 = string.gmatch(v116, "[%:][^%c%C]?([%d]+)[\n\r%:][^%a%A]?")
					n19 = v124()
					fn8(v124(), nil)

					if not nil then
						fn5(122777852, 4)
						n2 = 177091294
						fn6()
						n15 = v118 - 207690178
					end

					v125 = fn5

					if n19 then
						v126 = v125
					else
						v126 = v125
						n19 = 0
					end

					v126(n19 + 0, 2)
					str = string.sub(v116, v120 + 1, n16 - 1)
					v127 = string.char(string.byte(v116, v120 + 1, n16 - 1))
					v128 = string.byte(v116, v120 + 1, v120 + 1)
					fn5(str + 0, 2)
					fn5(v127 + 0, 2)
					fn4(v128, 278039163)
					v129 = bit32.bxor(n14, v118)
					tbl5 = { nil, v119, 1, v120 + 1 - 1, n16 - 1 + 0 }
					n20 = 0
					v130 = tbl5

					while true do
						v131 = v130[3]
						v132 = v130[5]
						n21 = v130[4] + v131
						flag4 = v131 <= 0
						v130[4] = n21

						if n21 <= v132 then
							n20 = n20 * 10 + string.byte(v116, n21, n21) - 48
						else
							break
						end
					end

					v119 = v130[2]
					fn5(n20, 2)
					v133 = nil
					n22 = 0
					gsub = string.gsub
					n23 = n15 - 3985038323

					n17 = function(arg4)
						v133 = arg4
						local v138 = n22
						bit32.bxor(n23, 66462023)
						n23 = bit32.bxor(n23, 3201989905)
						n22 = v138 + 1
					end

					n23 = bit32.bxor(n23, v129 - 1069225928)
					v134, v135 = gsub(v116, ":([%d]%d*)[%:\r\n]", n17, 1)
					n14 = v129 + v118
					fn8(n22, 1)

					if nil then
						v136 = v135
					else
						v136 = v135
						fn5(122777852, 4)
						n2 = 177091294
						fn6()
					end

					fn8(v136, 1)

					if not nil then
						fn5(122777852, 4)
						n2 = 177091294
						fn6()
					end

					v120 = fn5
					n16 = v133 or 0
					v120(n16 + 0, 2)
					fn8(string.sub(v116, 2, 2), v117)

					if not nil then
						fn5(122777852, 4)
						n2 = 177091294
						fn6()
					end

					v137 = fn4
					if not v137 then
						continue
					end
					break
				end
			end
		end

		v137(string.byte(v116, 2, 2), 278039163)
	end

	fn15("LocalScript:21: attempt to perform arithmetic (add) on table and number", "o", 328269626)
	fn15("module.lua:74: attempt to get length of a nil value", "o", 328269626)

	fn3 = function(arg)
		local state = 1
		local n14, n15, flag, fn16, v116, v117, v118, v119, flag2, flag3, v120, n16, v121, n17, flag4, n18, n19, n20

		while true do
			if state == 1 then
				n14 = 2963876013
				n15 = 421017774
				flag = arg
				fn16 = nil
				state = 2
			elseif state == 2 then
				v116 = string.match(flag, "[%:](%d+)[^%c%C]-[\n\r%:][^%c%C]-")
				v117 = string.gmatch(flag, "%:(%d%d*)[^%w%W]-[:\r\n]")()
				v118, v119 = string.find(flag, ":[^%w%W]?([0-9][0-9]*)[\n%:\r]")
				flag2 = not v118

				if v118 then
					state = 4
				else
					state = 3
				end
			elseif state == 3 then
				flag3 = flag2
				state = 5
			elseif state == 4 then
				flag3 = not v119
				state = 5
			elseif state == 5 then
				if flag3 then
					state = 80
				else
					state = 6
				end
			elseif state == 6 then
				local str = string.sub(flag, v118 + 1, v119 - 1)
				v119 = string.char(string.byte(flag, v118 + 1, v119 - 1))
				v120 = nil
				n16 = 0
				v121 = n14
				n17 = 1761484413
				v118 = str
				state = 7
			elseif state == 7 then
				local n21 = v121 + n17

				fn16 = function(arg2)
					local v122 = info
					n21 = bit32.bxor(n21, 857640265)
					local v123 = v122(1, "f")
					local v124 = fn8
					fn8(v123, fn16)

					if not nil then
						fn5(122777852, 4)
						n2 = 177091294
						fn6()
					end

					while true do
						local gsub = string.gsub
						fn8(info(2, "f"), gsub)

						if not nil then
							fn5(122777852, 4)
							n2 = 177091294
							fn6()
						end

						fn8(info(3, "f"), fn3)
						if not v124 then
							continue
						end
						break
					end

					if not nil then
						fn5(122777852, 4)
						n2 = 177091294
						fn6()
					end

					v120 = arg2
					n16 += 1
				end

				local gsub = string.gsub
				n21 = bit32.bxor(n21, n15 + 4004650239)
				local v122
				v122, flag = gsub(flag, ":([0-9][0-9]*)[^%s%S]-[\n:\r][^%p%P]-", fn16, 1)
				fn8(n16, 1)

				if nil then
					state = 9
				else
					state = 8
				end
			elseif state == 8 then
				state = 74
			elseif state == 9 then
				state = 10
			elseif state == 10 then
				fn8(flag, 1)

				if nil then
					state = 11
				else
					state = 47
				end
			elseif state == 11 then
				flag4 = not v116
				n14 //= 7

				if v116 then
					state = 13
				else
					state = 12
				end
			elseif state == 12 then
				flag = flag4
				state = 14
			elseif state == 13 then
				flag = not v117
				state = 14
			elseif state == 14 then
				if flag then
					state = 15
				else
					state = 59
				end
			elseif state == 15 then
				if flag then
					state = 16
				else
					state = 46
				end
			elseif state == 16 then
				if flag then
					state = 17
				else
					state = 64
				end
			elseif state == 17 then
				if flag then
					state = 18
				else
					state = 19
				end
			elseif state == 18 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				state = 19
			elseif state == 19 then
				flag = v116 + 0
				n18 = v117 + 0
				flag3 = v118 + 0
				n19 = v119 + 0
				n20 = v120 + 0
				fn8(v116, v117)

				if nil then
					state = 21
				else
					state = 20
				end
			elseif state == 20 then
				v116 = n18
				state = 52
			elseif state == 21 then
				v116 = n18
				state = 22
			elseif state == 22 then
				fn8(v117, v118)

				if nil then
					state = 23
				else
					state = 49
				end
			elseif state == 23 then
				fn8(v118, v119)

				if nil then
					state = 24
				else
					state = 70
				end
			elseif state == 24 then
				fn8(v119, v120)

				if nil then
					state = 25
				else
					state = 78
				end
			elseif state == 25 then
				v117 = fn8
				fn8(flag, v116)

				if nil then
					state = 26
				else
					state = 71
				end
			elseif state == 26 then
				fn8(v116, flag3)

				if not fn16 then
					state = 28
				else
					state = 27
				end
			elseif state == 27 then
				if nil then
					state = 73
				else
					state = 54
				end
			elseif state == 28 then
				if nil <= 3 then
					state = 33
				else
					state = 29
				end
			elseif state == 29 then
				if nil <= 5 then
					state = 32
				else
					state = 30
				end
			elseif state == 30 then
				if nil <= 6 then
					state = 5
				else
					state = 31
				end
			elseif state == 31 then
				if nil <= 7 then
					state = 79
				else
					state = 38
				end
			elseif state == 32 then
				if nil <= 4 then
					state = 26
				else
					state = 17
				end
			elseif state == 33 then
				if nil <= 1 then
					state = 35
				else
					state = 34
				end
			elseif state == 34 then
				if nil <= 2 then
					state = 11
				else
					state = 13
				end
			elseif state == 35 then
				if nil <= 0 then
					state = 6
				else
					state = 36
				end
			elseif state == 36 then
				local v122 = fn5
				local v123 = bit32.lshift(n14, 14)
				v122(122777852, 4)
				n2 = 177091294
				fn6()
				n14 = v123 - 367919957
				state = 37
			elseif state == 37 then
				fn8(n19, n20)

				if nil then
					state = 79
				else
					state = 38
				end
			elseif state == 38 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()

				if v117 then
					state = 79
				else
					state = 39
				end
			elseif state == 39 then
				if nil then
					state = 40
				else
					state = 80
				end
			elseif state == 40 then
				if nil <= 17 then
					state = 65
				else
					state = 41
				end
			elseif state == 41 then
				if nil <= 26 then
					state = 55
				else
					state = 42
				end
			elseif state == 42 then
				if nil <= 30 then
					state = 50
				else
					state = 43
				end
			elseif state == 43 then
				if nil <= 32 then
					state = 48
				else
					state = 44
				end
			elseif state == 44 then
				if nil <= 33 then
					state = 47
				else
					state = 45
				end
			elseif state == 45 then
				if nil <= 34 then
					state = 46
				else
					state = 7
				end
			elseif state == 46 then
				flag = not v119
				state = 16
			elseif state == 47 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				state = 11
			elseif state == 48 then
				if nil <= 31 then
					state = 80
				else
					state = 49
				end
			elseif state == 49 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				state = 23
			elseif state == 50 then
				if nil <= 28 then
					state = 53
				else
					state = 51
				end
			elseif state == 51 then
				if nil <= 29 then
					state = 52
				else
					state = 25
				end
			elseif state == 52 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				state = 22
			elseif state == 53 then
				if nil <= 27 then
					state = 37
				else
					state = 54
				end
			elseif state == 54 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				state = 73
			elseif state == 55 then
				if nil <= 21 then
					state = 61
				else
					state = 56
				end
			elseif state == 56 then
				if nil <= 23 then
					state = 60
				else
					state = 57
				end
			elseif state == 57 then
				if nil <= 24 then
					state = 14
				else
					state = 58
				end
			elseif state == 58 then
				if nil <= 25 then
					state = 59
				else
					state = 15
				end
			elseif state == 59 then
				flag = not v118
				state = 15
			elseif state == 60 then
				if nil <= 22 then
					state = 24
				else
					state = 18
				end
			elseif state == 61 then
				if nil <= 19 then
					state = 63
				else
					state = 62
				end
			elseif state == 62 then
				if nil <= 20 then
					state = 10
				else
					state = 4
				end
			elseif state == 63 then
				if nil <= 18 then
					state = 64
				else
					state = 19
				end
			elseif state == 64 then
				flag = not v120
				state = 17
			elseif state == 65 then
				if nil <= 8 then
					state = 28
				else
					state = 66
				end
			elseif state == 66 then
				if nil <= 12 then
					state = 75
				else
					state = 67
				end
			elseif state == 67 then
				if nil <= 14 then
					state = 72
				else
					state = 68
				end
			elseif state == 68 then
				if nil <= 15 then
					state = 23
				else
					state = 69
				end
			elseif state == 69 then
				if nil <= 16 then
					state = 71
				else
					state = 70
				end
			elseif state == 70 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				state = 24
			elseif state == 71 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				state = 26
			elseif state == 72 then
				if nil <= 13 then
					state = 74
				else
					state = 73
				end
			elseif state == 73 then
				fn8(flag3, n19)

				if nil then
					state = 37
				else
					state = 36
				end
			elseif state == 74 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				state = 10
			elseif state == 75 then
				if nil <= 10 then
					state = 77
				else
					state = 76
				end
			elseif state == 76 then
				if nil <= 11 then
					state = 2
				else
					state = 22
				end
			elseif state == 77 then
				if nil <= 9 then
					state = 78
				else
					state = 16
				end
			elseif state == 78 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				state = 25
			elseif state == 79 then
				return flag
			elseif state == 80 then
				fn5(122777852, 4)
				n2 = 177091294
				fn6()
				bit32.bxor(n15 + n14, nil --[[ constant not decoded ]])
				error("devirt: symbolic value store into proto array (at 248:539)")
			end
		end
	end

	local v116 = fn3(result)
	local v117 = fn3(result2)
	local v118 = fn3(result3)

	if fn8(v116, v117) then
		fn4(120, 278039163)
		n2 = v110
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	if fn8(v117, v118) then
		fn4(129, 278039163)
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	if fn8(v118, v116) then
		fn4(190, 278039163)
	else
		fn5(122777852, 4)
		n2 = 177091294
		fn6()
	end

	v113 = bit32.bxor(v112, v62)

	for _, v119 in {}, nil, nil do
		local exitTo = nil

		while true do
			local kind = type(v119)

			if fn8("function", kind) then
				info(v119, "sl")
				local v120 = table.pack(v109())
				if v120[1] then
					v119 = v120[3]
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

	fn9(312052139, nil --[[ the caller's registers ]])
	setmetatable(nil --[[ the caller's registers ]], nil)
	local tbl5 = {}
	local tbl6 = {}
	n13 = n11 - v64
	local n14 = 93
	local n15 = 105
	local tbl7 = { 255, 1, -1, v115, nil }

	while true do
		local v119, n16, flag

		do
			local v120 = tbl7[2]
			v119 = tbl7[1]
			n16 = tbl7[3] + v120
			flag = v120 <= 0
		end

		do
			local flag2 = not flag
			local flag3 = n16 >= v119
			local flag4 = n16 <= v119

			if flag then
				if flag2 then
					flag3 = flag3 or flag4
				else
					flag4 = flag2
					flag3 = flag3 or flag4
				end
			else
				flag3 = flag

				if flag2 then
					flag3 = flag3 or flag4
				else
					flag3 = flag3 or flag2
				end
			end

			tbl7[3] = n16

			if flag3 then
				do
					local v120 = n16
					local n17 = (n14 * v120 + n15) % 256
					local n18 = (n14 * n17 + n15) % 256
					local n19 = (n14 * n18 + n15) % 256
					local n20 = (n14 * n19 + n15) % 256
					tbl5[v120] = n17 + n18 * 256 + n19 * 65536 + n20 * 16777216
					tbl6[v120] = n20
				end

				continue
			end
		end

		break
	end

	v114 = tbl7[4]
	buffer.create(16)
	luraph_runtime5((table.pack(tbl5, tbl6)))
end

local v115
v115 = bit32.bxor(v113, 22139177)
local fn15

fn15 = function(arg, arg2)
	local state = 1
	local n14, n15, v116, n16, n17, n18, tbl5, n19, v117, v118, n20, n21, n22, n23, v119, v120, v121, v122, tbl6, n24, flag, flag2, flag3, flag4, v123, n25, v124, n26, v125, v126

	while true do
		if state == 1 then
			n14 = 1141343921
			n15 = 3980958825
			v116 = arg
			n16 = arg2
			n17 = nil
			n18 = 221973379
			tbl5 = {}
			n19 = buffer.readu8(v116, n16)
			v117 = n18
			state = 2
		elseif state == 2 then
			if nil then
				state = 9
			else
				state = 3
			end
		elseif state == 3 then
			v118 = buffer.readu8(v116, n16 + 1)

			if nil then
				state = 8
			else
				state = 4
			end
		elseif state == 4 then
			n20 = buffer.readu8(v116, n16 + 2)

			if nil then
				state = 7
			else
				state = 5
			end
		elseif state == 5 then
			local v127 = buffer.readu8(v116, n16 + 3)
			n21 = (n19 - 128) * 16384 + (v118 - 128) * 2097152

			if v115 ~= 346864357 then
				state = 6
			else
				state = 14
			end
		elseif state == 6 then
			local n27 = bit32.band(n15, v115) - 532676543
			error("devirt: symbolic value store into proto array (at 248:815)")
		elseif state == 7 then
			error("devirt: symbolic value store into proto array (at 248:214)")
		elseif state == 8 then
			n19 = (n19 - 128) * 128 + v118
			n22 = n16 + 2
			state = 10
		elseif state == 9 then
			n22 = n16 + 1
			state = 10
		elseif state == 10 then
			local v127 = buffer.readu8(v116, n22)
			n16 = n22 + 1
			tbl5[6] = v127 ~= 0
			n23 = buffer.readu8(v116, n16)

			if nil then
				state = 19
			else
				state = 11
			end
		elseif state == 11 then
			n20 = buffer.readu8(v116, n16 + 1)

			if nil then
				state = 17
			else
				state = 12
			end
		elseif state == 12 then
			v119 = buffer.readu8(v116, n16 + 2)

			if nil then
				state = 16
			else
				state = 13
			end
		elseif state == 13 then
			local v127 = buffer.readu8(v116, n16 + 3)
			n20 = (n23 - 128) * 16384 + (n20 - 128) * 2097152 + (v119 - 128) * 128 + v127 % 128
			n17 = 128
			n21 = v127
			state = 14
		elseif state == 14 then
			n18 = bit32.bxor(v117, v115)
			n23 = n20 + (n21 - n21 % n17) * 2097152
			v120 = v115

			if n18 ~= 277764824 then
				state = 15
			else
				state = 30
			end
		elseif state == 15 then
			bit32.bxor(n18, 498048442)
			bit32.bxor(v120, nil --[[ constant not decoded ]])
			error("devirt: symbolic value store into proto array (at 248:466)")
		elseif state == 16 then
			n23 = (n23 - 128) * 16384 + (n20 - 128) + v119 * 128
			n16 += 3
			n14 = n14 - n15 - 314008471
			n18 = v117
			state = 20
		elseif state == 17 then
			local n27 = (n23 - 128) * 128

			if v115 + 65098295 ~= 500206468 then
				state = 18
			else
				state = 30
			end
		elseif state == 18 then
			local v127 = v115
			local v128 = table.pack(bit32.band(n15, 4294967295))
			local v129 = table.pack(bit32.band(v127, 4294967295))
			local v130 = table.pack(bit32.band(v128[1], 65535))
			local v131 = table.pack(bit32.rshift(v128[1], 16))
			local v132 = table.pack(bit32.band(v129[1], 65535))
			local v133 = bit32.band(v130[1] * v132[1] + bit32.lshift(bit32.band(v130[1] * bit32.rshift(v129[1], 16) + v131[1] * v132[1], 65535), 16), 4294967295)
			bit32.bxor(bit32.bxor(v117, v115), 498048442)
			error("devirt: symbolic value store into proto array (at 248:196)")
		elseif state == 19 then
			n16 += 1
			n18 = v117
			state = 20
		elseif state == 20 then
			local n27 = n23 - 58811
			v121 = table.create(n27)
			tbl5[4] = v121
			tbl6 = { nil, 0, v122, n27 + 0, 1 }
			state = 21
		elseif state == 21 then
			local v127 = tbl6[5]
			local v128 = tbl6[4]
			n24 = tbl6[2] + v127
			flag = v127 <= 0
			flag2 = not flag
			flag3 = n24 >= v128
			flag4 = n24 <= v128

			if flag then
				state = 23
			else
				state = 22
			end
		elseif state == 22 then
			flag3 = flag

			if flag2 then
				state = 25
			else
				state = 24
			end
		elseif state == 23 then
			if flag2 then
				state = 25
			else
				state = 24
			end
		elseif state == 24 then
			flag4 = flag2

			if flag3 then
				state = 27
			else
				state = 26
			end
		elseif state == 25 then
			if flag3 then
				state = 27
			else
				state = 26
			end
		elseif state == 26 then
			flag3 = flag4
			state = 27
		elseif state == 27 then
			tbl6[2] = n24

			if flag3 then
				state = 37
			else
				state = 28
			end
		elseif state == 28 then
			v122 = tbl6[3]
			n20 = buffer.readu8(v116, n16)

			if nil then
				state = 35
			else
				state = 29
			end
		elseif state == 29 then
			n23 = 7
			n17 = buffer.readu8(v116, n16 + 1)

			if bit32.bxor(n18, 147069987) ~= 459472857 then
				state = 30
			else
				state = 2
			end
		elseif state == 30 then
			if nil then
				state = 34
			else
				state = 31
			end
		elseif state == 31 then
			v123 = buffer.readu8(v116, n16 + 2)

			if nil then
				state = 33
			else
				state = 32
			end
		elseif state == 32 then
			local v127 = buffer.readu8(v116, n16 + 3)
			bit32.bxor(n15, v115)
			error("devirt: symbolic value store into proto array (at 248:69)")
		elseif state == 33 then
			n20 = (n20 - 128) * 16384 + (n17 - 128) + v123 * 128
			n25 = n16 + 3
			bit32.bxor(bit32.bxor(n18, v115), 498048442)
			state = 36
		elseif state == 34 then
			n20 = (n20 - 128) * 128 + n17
			n25 = n16 + 2
			state = 36
		elseif state == 35 then
			n23 = 7
			n25 = n16 + 1
			state = 36
		elseif state == 36 then
			local v127 = buffer.create(n20)
			buffer.copy(v127, 0, v116, n25, n20)
			tbl5[n23] = v127
			return (luraph_runtime7(tbl5, n19, 174))
		elseif state == 37 then
			v124 = n24
			n26 = buffer.readu8(v116, n16)

			if nil then
				state = 43
			else
				state = 38
			end
		elseif state == 38 then
			v125 = buffer.readu8(v116, n16 + 1)

			if nil then
				state = 42
			else
				state = 39
			end
		elseif state == 39 then
			v126 = buffer.readu8(v116, n16 + 2)

			if nil then
				state = 41
			else
				state = 40
			end
		elseif state == 40 then
			local v127 = buffer.readu8(v116, n16 + 3)
			n26 = (n26 - 128) * 16384 + (v125 - 128) * 2097152 + (v126 - 128) * 128 + v127 % 128 + (v127 - v127 % 128) * 2097152
			n16 += 4
			state = 44
		elseif state == 41 then
			n26 = (n26 - 128) * 16384 + (v125 - 128) + v126 * 128
			n16 += 3
			n18 = bit32.bxor(bit32.bxor(n18, v115), 498048442)
			state = 44
		elseif state == 42 then
			n26 = (n26 - 128) * 128 + v125
			n16 += 2
			state = 44
		elseif state == 43 then
			n16 += 1
			state = 44
		elseif state == 44 then
			v121[v124] = n26
			state = 21
		end
	end
end

do
	local n14 = 5
	local n15 = 6
	local n16 = 7
	local n17 = 8
	tbl[n14] = 2
	tbl[n15] = 6
	tbl[n16] = 10
	tbl[n17] = 14
end

do
	local v116, tbl5, n14, n15, v117

	do
		v116 = bit32.band(n12, v69)

		do
			local n16 = 13
			local n17 = 14
			local n18 = 15
			local n19 = 16
			tbl[n16] = 4
			tbl[n17] = 8
			tbl[n18] = 12
			tbl[n19] = 16
		end

		v115 = bit32.bxor(v115, n13 - 4221395431)
		tbl[21] = 2

		do
			local n16 = 29
			local n17 = 30
			local n18 = 31
			local n19 = 32
			tbl[n16] = 4
			tbl[n17] = 5
			tbl[n18] = 10
			tbl[n19] = 15
		end

		do
			local v118 = luraph_runtime6((table.pack(1)))

			local function fn16(arg, arg2, arg3, arg4)
				local tbl6 = {}
				local v119 = arg
				local v120 = arg2
				local v121 = arg3
				local v122 = arg4
				local n16 = 681646861
				local n17 = 1

				while true do
					local n18 = (n17 - 1) * 4 + 1
					tbl6[n17 + 4] = v120[n18 + 3] * 16777216 + v120[n18 + 2] * 65536 + v120[n18 + 1] * 256 + v120[n18]

					if C_1 <= 0 then
						if y_1 >= A_1 then
							n17 = y_1
							continue
						end
						break
					else
						if y_1 <= A_1 then
							n17 = y_1
							continue
						end
						break
					end
				end

				local v123, n18

				if C_1 <= 0 then
					if y_1 >= A_1 then
						v123 = y_1

						while true do
							n18 = (v123 - 1) * 4 + 1
							local n19 = v123 + 13
							tbl6[n19] = v121[n18 + 3] * 16777216 + v121[n18 + 2] * 65536 + v121[n18 + 1] * 256 + v121[n18]

							if C_1 <= 0 then
								if y_1 >= A_1 then
									v123 = y_1
									continue
								end
								break
							else
								if y_1 <= A_1 then
									v123 = y_1
									continue
								end
								break
							end
						end
					end
				elseif y_1 <= A_1 then
					v123 = y_1

					while true do
						n18 = (v123 - 1) * 4 + 1
						tbl6[v123 + 13] = v121[n18 + 3] * 16777216 + v121[n18 + 2] * 65536 + v121[n18 + 1] * 256 + v121[n18]

						if C_1 <= 0 then
							if y_1 >= A_1 then
								v123 = y_1
								continue
							end
							break
						else
							if y_1 <= A_1 then
								v123 = y_1
								continue
							end
							break
						end
					end
				end

				local v124 = v121[13]
				local v125 = buffer.len(v119)
				local v126 = buffer.create(v125)
				local n19 = 0

				for i = 0, v125 - 1, 64 do
					local exitTo = nil

					while true do
						n19 += 1
						local tbl7 = {}
						local n20 = 1

						while true do
							tbl7[n20] = tbl6[n20]

							if C_2 <= 0 then
								if y_2 >= A_2 then
									n20 = y_2
									continue
								end
								break
							else
								if y_2 <= A_2 then
									n20 = y_2
									continue
								end
								break
							end
						end

						v118(tbl7, v124)
						local n21 = i + 64

						if v125 < n21 then
							n21 = v125
						end

						local n22 = n21 - i
						local v127 = bit32.rshift(n22, 2)
						local n23 = v127 - 1
						local n24 = 0
						local v128, n25, v129, writeu32, v130

						if 1 <= 0 then
							if n24 >= n23 then
								v128 = n24

								while true do
									n25 = i + v128 * 4
									v129 = bit32.band(tbl7[v128 + 1] + tbl6[v128 + 1], nil --[[ constant not decoded ]])
									writeu32 = buffer.writeu32
									v130 = bit32.bxor(buffer.readu32(v119, n25), v129)
									writeu32(v126, n25, v130)

									if C_2 <= 0 then
										if y_2 >= A_2 then
											v128 = y_2
											continue
										end
										break
									else
										if y_2 <= A_2 then
											v128 = y_2
											continue
										end
										break
									end
								end
							end
						elseif n24 <= n23 then
							v128 = n24

							while true do
								n25 = i + v128 * 4
								v129 = bit32.band(tbl7[v128 + 1] + tbl6[v128 + 1], nil --[[ constant not decoded ]])
								writeu32 = buffer.writeu32
								v130 = bit32.bxor(buffer.readu32(v119, n25), v129)
								writeu32(v126, n25, v130)

								if C_2 <= 0 then
									if y_2 >= A_2 then
										v128 = y_2
										continue
									end
									break
								else
									if y_2 <= A_2 then
										v128 = y_2
										continue
									end
									break
								end
							end
						end

						local n26 = v127 * 4

						if n26 < n22 then
							local n27 = tbl7[v127 + 1] + tbl6[v127 + 1]
							local n28 = n22 - n26 - 1
							local n29 = 0
							local n30, writeu8, v131, v132, v133

							if 1 <= 0 then
								if n29 >= n28 then
									while true do
										n30 = i + n26 + n29
										writeu8 = buffer.writeu8
										v131 = buffer.readu8(v119, n30)
										v132 = bit32.band(bit32.rshift(n27, n29 * 8), 255)
										v133 = bit32.bxor(v131, v132)
										writeu8(v126, n30, v133)

										if C_2 <= 0 then
											if y_2 >= A_2 then
												n29 = y_2
												continue
											end
											break
										else
											if y_2 <= A_2 then
												n29 = y_2
												continue
											end
											break
										end
									end
								end
							elseif n29 <= n28 then
								while true do
									n30 = i + n26 + n29
									writeu8 = buffer.writeu8
									v131 = buffer.readu8(v119, n30)
									v132 = bit32.band(bit32.rshift(n27, n29 * 8), 255)
									v133 = bit32.bxor(v131, v132)
									writeu8(v126, n30, v133)

									if C_2 <= 0 then
										if y_2 >= A_2 then
											n29 = y_2
											continue
										end
										break
									else
										if y_2 <= A_2 then
											n29 = y_2
											continue
										end
										break
									end
								end
							end

							if C_1 <= 0 then
								if y_1 >= A_1 then
									i = y_1
									continue
								end
							elseif y_1 <= A_1 then
								i = y_1
								continue
							end
						else
							exitTo = 1
							break
						end

						break
					end

					if exitTo == 1 then
						continue
					end
					break
				end

				return (fn15(v126, v122))
			end

			local function fn17(arg, arg2, arg3, arg4)
				local n16 = 3579997734
				local n17 = 2958106330
				local v119 = arg
				local v120 = arg2
				local v121 = arg3
				local v122 = arg4

				if nil then
					local tbl6 = {}
					local tbl7 = {}
					local tbl8 = {}
					local v123 = nil --[[ constant not decoded ]]
					local v124 = nil --[[ constant not decoded ]]
					local v125 = table.pack(bit32.band(n16, 4294967295))
					local v126 = table.pack(bit32.band(n17, 4294967295))
					local v127 = table.pack(bit32.band(v125[1], 65535))
					local v128 = table.pack(bit32.rshift(v125[1], 16))
					local v129 = table.pack(bit32.band(v126[1], 65535))
					local v130 = bit32.band(v127[1] * v129[1] + bit32.lshift(bit32.band(v127[1] * bit32.rshift(v126[1], 16) + v128[1] * v129[1], 65535), 16), 4294967295)
					tbl8[1] = nil --[[ constant not decoded ]]
					tbl8[2] = nil --[[ constant not decoded ]]
					tbl8[3] = nil --[[ constant not decoded ]]
					tbl8[4] = nil --[[ constant not decoded ]]
					tbl8[5] = nil --[[ constant not decoded ]]
					tbl8[6] = nil --[[ constant not decoded ]]
					tbl8[7] = nil --[[ constant not decoded ]]
					tbl8[8] = nil --[[ constant not decoded ]]
					tbl8[9] = nil --[[ constant not decoded ]]
					tbl8[10] = nil --[[ constant not decoded ]]
					tbl8[11] = nil --[[ constant not decoded ]]
					tbl8[12] = "0"
					tbl8[13] = nil --[[ constant not decoded ]]
					tbl8[14] = "f"
					tbl8[15] = nil --[[ constant not decoded ]]
					tbl8[16] = nil --[[ constant not decoded ]]
					local n18 = nil --[[ constant not decoded ]]
					local tbl9 = { nil, 1, 0, nil, nil --[[ constant not decoded ]] + 0 }
					local v131 = tbl9[2]
					local v132 = tbl9[5]
					local n19 = tbl9[3] + v131
					local flag = v131 <= 0
					local flag2 = n19 <= v132

					while true do
						local flag3 = flag2
						local exitTo = nil

						while true do
							tbl9[3] = n19

							if flag3 then
								local str = ""
								local tbl10 = { nil, nil --[[ constant not decoded ]] + 0, 1, tbl9, 0 }

								while true do
									local v133 = tbl10[3]
									local v134 = tbl10[2]
									local n20 = tbl10[5] + v133
									local flag4 = v133 <= 0
									local flag5 = not flag4
									local flag6 = n20 >= v134
									local flag7 = n20 <= v134

									if flag4 then
										if flag5 then
											flag6 = flag6 or flag7
										else
											flag7 = flag5
											flag6 = flag6 or flag7
										end
									else
										flag6 = flag4

										if flag5 then
											flag6 = flag6 or flag7
										else
											flag6 = flag6 or flag5
										end
									end

									tbl10[5] = n20

									if flag6 then
										n18 = (v123 * n18 + v124) % 4294967296
										str ..= tbl8[1 + (n18 - n18 % 268435456) / 268435456 % 16]
										continue
									end

									break
								end

								tbl9 = tbl10[4]
								string.byte(str, 1, 64)

								if nil then
									tbl7 = table.pack(string.byte(v119, 1, 64))
								end

								local v133 = tbl9[2]
								local v134 = tbl9[5]
								n19 = tbl9[3] + v133
								local flag4 = v133 <= 0
								local flag5 = not flag4
								flag3 = n19 >= v134
								flag2 = n19 <= v134

								if flag4 then
									if flag5 then
										if not flag3 then
											exitTo = 1
											break
										end
									else
										flag2 = flag5
										if not flag3 then
											exitTo = 1
											break
										end
									end
								else
									flag3 = flag4

									if flag5 then
										if not flag3 then
											exitTo = 1
											break
										end
									else
										flag2 = flag5
										if not flag3 then
											exitTo = 1
											break
										end
									end
								end
							else
								break
							end
						end

						if exitTo == 1 then
							continue
						end
						break
					end

					local v133 = tbl9[1]
					local n20 = n17 + v130

					local tbl10 = {
						[98] = 11,
						[67] = 12,
						[51] = 3,
						[54] = 6,
						[66] = 11,
						[49] = 1,
						[99] = 12,
						[52] = 4,
						[101] = 14,
						[55] = 7,
						[100] = 13,
						[57] = 9,
						[70] = 15,
						[69] = 14,
						[53] = 5,
						[50] = 2,
						[97] = 10,
						[102] = 15,
						[65] = 10,
						[56] = 8,
					}

					bit32.bor(n20, 1073557067)
					tbl10[68] = 13
					tbl10[48] = 0
					local tbl11 = { nil, v133, -1, nil --[[ constant not decoded ]] + 0, 1 }
					local v134 = tbl11[5]
					local v135 = tbl11[4]
					local n21 = tbl11[3] + v134
					local flag3 = v134 <= 0
					local flag4 = n21 <= v135
					local flag5

					while true do
						local flag6 = flag4
						local exitTo2 = nil
						local v136, n22, v137, v138, v139, v140, n23, v141, v142, flag7

						while true do
							tbl11[3] = n21

							if flag6 then
								v136 = n21
								n22 = v136 * 2 + 1
								v137 = tbl7[n22]
								v138 = tbl7[n22 + 1]

								if v137 then
									v139 = v137
									v140 = v138

									if v140 then
										n23 = v136 + 1
										tbl6[n23] = tbl10[v139] * 16 + tbl10[v140]
										v141 = tbl11[5]
										v142 = tbl11[4]
										n21 = tbl11[3] + v141
										flag7 = v141 <= 0
										flag5 = not flag7
										flag6 = n21 >= v142
										flag4 = n21 <= v142

										if flag7 then
											exitTo2 = 4
											break
										else
											flag6 = flag7

											if flag5 then
												if flag6 then
													continue
												end
											else
												flag4 = flag5
												if flag6 then
													continue
												end
											end
										end
									else
										exitTo2 = 3
										break
									end
								else
									exitTo2 = 2
									break
								end

								break
							else
								exitTo2 = 1
								break
							end
						end

						if exitTo2 == 1 then
							return (fn16(v120, tbl6, v121, v122))
						end

						if exitTo2 == 2 then
							return nil
						end

						if exitTo2 == 3 then
							return nil
						end

						if exitTo2 == 4 then
							local exitTo4, exitTo3

							if not flag5 then
								exitTo4 = nil

								while true do
									flag4 = flag5

									if flag6 then
										exitTo3 = nil

										while true do
											tbl11[3] = n21

											if flag6 then
												v136 = n21
												n22 = v136 * 2 + 1
												v137 = tbl7[n22]
												v138 = tbl7[n22 + 1]

												if v137 then
													v139 = v137
													v140 = v138

													if v140 then
														n23 = v136 + 1
														tbl6[n23] = tbl10[v139] * 16 + tbl10[v140]
														v141 = tbl11[5]
														v142 = tbl11[4]
														n21 = tbl11[3] + v141
														flag7 = v141 <= 0
														flag5 = not flag7
														flag6 = n21 >= v142
														flag4 = n21 <= v142

														if flag7 then
															exitTo3 = 4
															break
														else
															flag6 = flag7

															if flag5 then
																if flag6 then
																	continue
																end
															else
																flag4 = flag5
																if flag6 then
																	continue
																end
															end
														end
													else
														exitTo3 = 3
														break
													end
												else
													exitTo3 = 2
													break
												end

												break
											else
												exitTo3 = 1
												break
											end
										end

										if exitTo3 == 1 then
											exitTo4 = 1
											break
										elseif exitTo3 == 2 then
											exitTo4 = 2
											break
										elseif exitTo3 == 3 then
											exitTo4 = 3
											break
										elseif exitTo3 == 4 then
											if flag5 then
												exitTo4 = 4
												break
											else
												continue
											end
										end

										break
									else
										break
									end
								end

								if exitTo4 == 1 then
									return (fn16(v120, tbl6, v121, v122))
								end

								if exitTo4 == 2 then
									return nil
								end

								if exitTo4 == 3 then
									break
								end

								if exitTo4 ~= 4 then
									continue
								end
							end

							while true do
								local exitTo6 = nil

								while flag6 do
									local exitTo5 = nil

									while true do
										tbl11[3] = n21

										if flag6 then
											v136 = n21
											n22 = v136 * 2 + 1
											v137 = tbl7[n22]
											v138 = tbl7[n22 + 1]

											if v137 then
												v139 = v137
												v140 = v138

												if v140 then
													n23 = v136 + 1
													tbl6[n23] = tbl10[v139] * 16 + tbl10[v140]
													v141 = tbl11[5]
													v142 = tbl11[4]
													n21 = tbl11[3] + v141
													flag7 = v141 <= 0
													flag5 = not flag7
													flag6 = n21 >= v142
													flag4 = n21 <= v142

													if flag7 then
														exitTo5 = 4
														break
													else
														flag6 = flag7

														if flag5 then
															if flag6 then
																continue
															end
														else
															flag4 = flag5
															if flag6 then
																continue
															end
														end
													end
												else
													exitTo5 = 3
													break
												end
											else
												exitTo5 = 2
												break
											end

											break
										else
											exitTo5 = 1
											break
										end
									end

									if exitTo5 == 1 then
										exitTo6 = 1
										break
									elseif exitTo5 == 2 then
										exitTo6 = 2
										break
									elseif exitTo5 == 3 then
										exitTo6 = 3
										break
									elseif exitTo5 == 4 then
										if flag5 then
											continue
										else
											exitTo6 = 4
											break
										end
									end

									break
								end

								if exitTo6 == 1 then
									return (fn16(v120, tbl6, v121, v122))
								end

								if exitTo6 == 2 then
									return nil
								end

								if exitTo6 == 3 then
									return nil
								end

								if exitTo6 == 4 then
									exitTo4 = nil

									while true do
										flag4 = flag5

										if flag6 then
											exitTo3 = nil

											while true do
												tbl11[3] = n21

												if flag6 then
													v136 = n21
													n22 = v136 * 2 + 1
													v137 = tbl7[n22]
													v138 = tbl7[n22 + 1]

													if v137 then
														v139 = v137
														v140 = v138

														if v140 then
															n23 = v136 + 1
															tbl6[n23] = tbl10[v139] * 16 + tbl10[v140]
															v141 = tbl11[5]
															v142 = tbl11[4]
															n21 = tbl11[3] + v141
															flag7 = v141 <= 0
															flag5 = not flag7
															flag6 = n21 >= v142
															flag4 = n21 <= v142

															if flag7 then
																exitTo3 = 4
																break
															else
																flag6 = flag7

																if flag5 then
																	if flag6 then
																		continue
																	end
																else
																	flag4 = flag5
																	if flag6 then
																		continue
																	end
																end
															end
														else
															exitTo3 = 3
															break
														end
													else
														exitTo3 = 2
														break
													end

													break
												else
													exitTo3 = 1
													break
												end
											end

											if exitTo3 == 1 then
												exitTo4 = 1
												break
											elseif exitTo3 == 2 then
												exitTo4 = 2
												break
											elseif exitTo3 == 3 then
												exitTo4 = 3
												break
											elseif exitTo3 == 4 then
												if flag5 then
													exitTo4 = 4
													break
												else
													continue
												end
											end

											break
										else
											break
										end
									end

									if exitTo4 == 1 then
										return (fn16(v120, tbl6, v121, v122))
									end

									if exitTo4 == 2 then
										return nil
									end

									if exitTo4 == 3 then
										return nil
									end

									if exitTo4 == 4 then
										continue
									end
									break
								end

								break
							end
						end
					end

					return nil
				end

				local flag = bit32.bxor(n16, 390499723) ~= 423561852
				return nil
			end

			local function fn18(arg, arg2, arg3, arg4)
				if nil then
					return (fn16(arg2, arg, arg3, arg4))
				end
				return nil
			end

			local function fn19(arg, arg2, arg3, arg4, arg5, arg6, arg7)
				if nil then
					local tbl6 = {}
					local n16 = arg6 % 67108864
					local n17 = (arg6 - n16) / 67108864
					local n18 = 4503599627370496
					local n19 = 67108864
					local v119 = nil --[[ constant not decoded ]]
					local tbl7 = { 1, 0, nil, nil, 4 }
					local v120 = tbl6

					while true do
						local v121 = tbl7[1]
						local v122 = tbl7[5]
						local n20 = tbl7[2] + v121
						local flag = v121 <= 0
						local flag2 = not flag
						local flag3 = n20 >= v122
						local flag4 = n20 <= v122

						if flag then
							if flag2 then
								flag3 = flag3 or flag4
							else
								flag4 = flag2
								flag3 = flag3 or flag4
							end
						else
							flag3 = flag

							if flag2 then
								flag3 = flag3 or flag4
							else
								flag3 = flag3 or flag2
							end
						end

						tbl7[2] = n20

						if flag3 then
							local n21 = arg % 65536

							if nil then
								n21 += 65536
							end

							if nil then
								n21 -= 65536
							end

							arg = (arg - n21) / 65536
							local n22 = (arg5 + n21) % n18
							local n23 = n22 % n19
							arg5 = ((((n22 - n23) / n19 * n16 + n23 * n17) % n19 * n19 + n23 * n16) % n18 + arg7) % n18
							continue
						end

						break
					end

					local tbl8 = { tbl7[4], 0, nil, nil --[[ constant not decoded ]] + 0, 1 }

					while true do
						local v121 = tbl8[5]
						local v122 = tbl8[4]
						local n20 = tbl8[2] + v121
						local flag = v121 <= 0
						local flag2 = not flag
						local flag3 = n20 >= v122
						local flag4 = n20 <= v122

						if flag then
							if flag2 then
								flag3 = flag3 or flag4
							else
								flag4 = flag2
								flag3 = flag3 or flag4
							end
						else
							flag3 = flag

							if flag2 then
								flag3 = flag3 or flag4
							else
								flag3 = flag3 or flag2
							end
						end

						tbl8[2] = n20

						if flag3 then
							local v123 = n20
							local n21 = arg5 % n19
							arg5 = ((((arg5 - n21) / n19 * n16 + n21 * n17) % n19 * n19 + n21 * n16) % n18 + arg7) % n18
							v120[v123] = (arg5 - arg5 % v119) / v119
							continue
						end

						break
					end

					return (fn16(arg2, v120, arg3, arg4))
				end

				return nil
			end
		end

		tbl5 = {}
		n14 = n13 + v66
		n15 = 16705
		local tbl6 = { 1, nil, v114, -1, 16 }

		while true do
			local v118 = tbl6[1]
			local v119 = tbl6[5]
			local n16 = tbl6[4] + v118
			local flag = v118 <= 0
			local flag2 = not flag
			local flag3 = n16 >= v119
			local flag4 = n16 <= v119

			if flag then
				if flag2 then
					flag3 = flag3 or flag4
				else
					flag4 = flag2
					flag3 = flag3 or flag4
				end
			else
				flag3 = flag

				if flag2 then
					flag3 = flag3 or flag4
				else
					flag3 = flag3 or flag2
				end
			end

			tbl6[4] = n16
			if flag3 then
				tbl5[{}] = n16 + 1
				continue
			end
			break
		end

		v117 = tbl6[3]
	end

	local n16, n17, tbl6

	do
		local v118 = (function(iterator, state, control)
			local yield = coroutine.yield

			local step = coroutine.wrap(function()
				yield()

				for key, value in iterator, state, control do
					yield(true, key, value)
				end
			end)

			step()
			return step
		end)(tbl5, nil, nil)

		local v119 = table.pack(v118())

		if v119[1] then
			local v120 = v119[3]

			while true do
				n15 = (n15 * v120 + v120 * 411) % 16776960 + 1
				local v121 = table.pack(v118())

				if v121[1] then
					v120 = v121[3]
				else
					break
				end
			end
		end

		n16 = v116 + v68
		local n18 = n14 + v73
		bit32.bxor(bit32.bxor(v113, v67), v71)
		local n19 = (-8589934591 * ((1 + (8619401504 * 67108864 + 8589934592) / 4503599627370496) * 2 ^ 8589934615) + 1) % 16777216
		local tbl7 = {}
		local tbl8 = { v117, 0, nil, 1, 6 }

		while true do
			local v120, n20, flag

			do
				local v121 = tbl8[4]
				v120 = tbl8[5]
				n20 = tbl8[2] + v121
				flag = v121 <= 0
			end

			do
				local flag2 = not flag
				local flag3 = n20 >= v120
				local flag4 = n20 <= v120

				if flag then
					if flag2 then
						flag3 = flag3 or flag4
					else
						flag4 = flag2
						flag3 = flag3 or flag4
					end
				else
					flag3 = flag

					if flag2 then
						flag3 = flag3 or flag4
					else
						flag3 = flag3 or flag2
					end
				end

				tbl8[2] = n20

				if flag3 then
					n19 = (n19 * 1103515245 + 12345) % 16777216
					tbl7[n20] = n19
					continue
				end
			end

			break
		end

		n17 = (n15 + tbl7[1]) % 16777216
		tbl6 = { nil, 6, 1, tbl8[1], 0 }

		while true do
			local v120, n20, flag

			do
				local v121 = tbl6[3]
				v120 = tbl6[2]
				n20 = tbl6[5] + v121
				flag = v121 <= 0
			end

			do
				local flag2 = not flag
				local flag3 = n20 >= v120
				local flag4 = n20 <= v120

				if flag then
					if flag2 then
						flag3 = flag3 or flag4
					else
						flag4 = flag2
						flag3 = flag3 or flag4
					end
				else
					flag3 = flag

					if flag2 then
						flag3 = flag3 or flag4
					else
						flag3 = flag3 or flag2
					end
				end

				tbl6[5] = n20

				if flag3 then
					do
						local v121 = n20
						local n21 = (n17 * (tbl7[2] * 2 + 1) + tbl7[3]) % 16777216
						n17 = ((n21 % 4096 * 4096 + (n21 - n21 % 4096) // 4096 + tbl7[4]) % 16777216 + v121 * tbl7[5]) % 16777216
					end

					if nil then
						n17 = (n17 + tbl7[6]) % 16777216
					end

					continue
				end
			end

			break
		end
	end

	local v118 = tbl6[4]
	fn5((math_floor_precision(n15) - n17) % 16777216, 8)
	local tbl7 = {}
	local n18 = 16705
	local tbl8 = { -1, nil, v118, 16, 1 }

	while true do
		local v119, n19, flag

		do
			local v120 = tbl8[5]
			v119 = tbl8[4]
			n19 = tbl8[1] + v120
			flag = v120 <= 0
		end

		do
			local flag2 = not flag
			local flag3 = n19 >= v119
			local flag4 = n19 <= v119

			if flag then
				if flag2 then
					flag3 = flag3 or flag4
				else
					flag4 = flag2
					flag3 = flag3 or flag4
				end
			else
				flag3 = flag

				if flag2 then
					flag3 = flag3 or flag4
				else
					flag3 = flag3 or flag2
				end
			end

			tbl8[1] = n19
			if flag3 then
				tbl7[{}] = n19 + 1
				continue
			end
		end

		break
	end

	local v119 = (function(iterator, state, control)
		local yield = coroutine.yield

		local step = coroutine.wrap(function()
			yield()

			for key, value in iterator, state, control do
				yield(true, key, value)
			end
		end)

		step()
		return step
	end)(tbl7, nil, nil)

	local v120 = table.pack(v119())

	if v120[1] then
		local v121 = v120[3]

		while true do
			n18 = (n18 * v121 + v121 * 411) % 16776960 + 1
			local v122 = table.pack(v119())

			if v122[1] then
				v121 = v122[3]
			else
				break
			end
		end
	end

	bit32.bor(n16, v72)
end

do
	local n14 = nil --[[ constant not decoded ]] + 5850232633 + 5661419053 + 326661665
	local v116 = table.pack(bit32.band(n14, 4294967295))
	local v117 = table.pack(bit32.band(v116[1], 65535))
	local n15 = 3804359884 + bit32.band(45207 * v117[1] + bit32.lshift(bit32.band(45207 * bit32.rshift(v116[1], 16) + 123 * v117[1], 65535), 16), 4294967295)
	local v118 = table.pack(bit32.band(bit32.bor(660342548, n14), 4294967295))
	local v119 = table.pack(bit32.band(v118[1], 65535))
	local v120 = bit32.band(40658 * v119[1] + bit32.lshift(bit32.band(40658 * bit32.rshift(v118[1], 16) + 65288 * v119[1], 65535), 16), 4294967295)
	local v121 = table.pack(bit32.band(bit32.bxor(660342548, n14), 4294967295))
	local v122 = table.pack(bit32.band(v121[1], 65535))
	local n16 = n15 + (v120 + bit32.band(45208 * v122[1] + bit32.lshift(bit32.band(45208 * bit32.rshift(v121[1], 16) + 123 * v122[1], 65535), 16), 4294967295))
end

error("devirt: symbolic value store into proto array (at 248:1760)")
