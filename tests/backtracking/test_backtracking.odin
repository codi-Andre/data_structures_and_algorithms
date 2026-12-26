package test_backtracking

import "../../src/backtracking"
import "core:slice"
import "core:testing"
import "core:time"

@(test)
test_subsets :: proc(t: ^testing.T) {
	testing.set_fail_timeout(t, 5 * time.Second)

	sets1 := backtracking.subsets({1, 2, 3})
	defer {
		for set in sets1 {
			delete(set)
		}
		delete(sets1)
	}
	expected_output := [][]int{{}, {1}, {2}, {1, 2}, {3}, {1, 3}, {2, 3}, {1, 2, 3}}

	testing.expect_value(t, len(sets1), len(expected_output))
	match := 0
	for set, i in sets1 {
		if slice.equal(set[:], expected_output[i]) {
			match += 1
		}
	}
	testing.expect(
		t,
		match == len(expected_output),
		"Expect output1 to return the same sets as expected_output",
	)

	sets2 := backtracking.subsets({7})
	defer {
		for set in sets2 {
			delete(set)
		}
		delete(sets2)
	}
	expected_output = {{}, {7}}

	testing.expect_value(t, len(sets2), len(expected_output))
	match = 0
	for set, i in sets2 {
		if slice.equal(set[:], expected_output[i]) {
			match += 1
		}
	}
	testing.expect(
		t,
		match == len(expected_output),
		"Expect output2 to return the same sets as expected_output",
	)
}
