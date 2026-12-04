#!/usr/bin/env bash

MAP=()

while read -r ID
do
	((MAP[ID]++))
done

declare -p MAP				# print repr
# echo -n "ids   : "
# printf '%d ' ${!MAP[@]}		# print all non-empty indexes of array
# echo
# echo -n "counts: "
# printf '%d ' ${MAP[@]}		# print all non-empty values of array
echo

SORTED_MAP=()
for id in "${!MAP[@]}"
do
	# echo "id: $id"
	count=${MAP[id]}
	# echo "count: $count"
	SORTED_MAP[count]="${SORTED_MAP[count]} $id"
	# echo "SORTED_MAP[$count]: ${SORTED_MAP[count]}"
done
declare -p SORTED_MAP

NUMS=()
for ((i=${#SORTED_MAP[@]}; i>=0; i--))
do
	# echo "${SORTED_MAP[i]}"
	read -ra FOUND <<< "${SORTED_MAP[i]}"
	# NUMS+=("${FOUND[@]}")
	for num in "${FOUND[@]}"
	do
		NUMS+=("$num")
		[ ${#NUMS[@]} = 3  ] && break 2
	done
done
declare -p NUMS

RESULT=$((${NUMS[0]} * ${NUMS[1]} * ${NUMS[2]}))
echo $RESULT

