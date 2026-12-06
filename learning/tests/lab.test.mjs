import { deepEqual, equal, throws } from "node:assert/strict";
import { test } from "node:test";
import { blockProfile } from "../assets/lab.mjs";

test("overlapping windows count both occurrences of 00 in 000", () => {
  const { counts, windows, target } = blockProfile("000", 2, 2);
  deepEqual([...counts], [2, 0, 0, 0]);
  equal(windows, 2);
  equal(target, 0.25);
});

test("alternating binary is balanced for single digits but misses two pairs", () => {
  deepEqual([...blockProfile("010101", 2, 1).counts], [3, 3]);
  deepEqual([...blockProfile("010101", 2, 2).counts], [0, 3, 2, 0]);
});

test("normalizes whitespace and hexadecimal letters without losing leading zeros", () => {
  const { counts, digits, target } = blockProfile("0a\naF", 16, 2);
  equal(digits, 4);
  equal(counts[0x0a], 1);
  equal(counts[0xaa], 1);
  equal(counts[0xaf], 1);
  equal(counts.reduce((sum, count) => sum + count, 0), 3);
  equal(target, 1 / 256);
});

test("rejects a partial block, invalid digit and unsupported settings", () => {
  throws(() => blockProfile("1", 2, 2), /short/);
  throws(() => blockProfile("0102", 2, 1), /digits/);
  throws(() => blockProfile("0.5", 10, 1), /digits/);
  throws(() => blockProfile("000", 3, 2), /settings/);
});
