# Undergraduate reading pilot

Use the built site with undergraduate readers who have encountered basic algebra. Offer them the language they would normally use for study. If they read both languages, ask them to switch once and note any mathematical terms that appear to change the meaning. Invite readers to participate voluntarily and record only anonymous observations and responses.

## Tasks and scoring

Allow about 25 minutes. Ask participants to attempt each checkpoint independently before showing the solution. Record whether they answered independently, with a hint, or after reading the solution. Also record where they looked for help and which terms they needed clarified.

| Task | English prompt | คำถามภาษาไทย | Evidence of understanding |
|---|---|---|---|
| Find the starting point | From the homepage, find the first article and change to the other language. | จากหน้าแรก ให้เปิดบทความแรกแล้วสลับภาษา | Reaches the same post in the other language |
| Count overlapping windows | In the lab, compare block length 1 and 2 for alternating binary. Why do the results differ? | ในหน้า “ลองนับหลัก” เลือกตัวอย่างเลข 0 กับ 1 สลับกัน เปรียบเทียบผลเมื่อนับกลุ่มละหนึ่งหลักกับกลุ่มละสองหลัก แล้วอธิบายว่าต่างกันอย่างไร | Finds balanced single digits and identifies absent pairs 00 and 11 |
| Translate a block to an interval | Where should a number beginning with 37 after the decimal point lie? Are both ends included? | จำนวนที่ขึ้นต้นด้วย 37 หลังจุดทศนิยมอยู่ในช่วงใดบ้าง? รวมปลายทั้งสองข้างหรือไม่? | Gives [0.37, 0.38) and explains the endpoint convention |
| Distinguish proof from evidence | What would proving that π is normal in base 16 tell us about bases 2 and 10? | หากพิสูจน์ว่า π ปกติในฐานสิบหก จะบอกอะไรเกี่ยวกับฐานสองและฐานสิบ? | Transfers to base 2 and identifies the need for a separate base-10 argument |
| Reason about every prefix | Why can checking balanced prefixes at the end of each group miss an imbalance? | เหตุใดการตรวจเฉพาะปลายกลุ่มที่สมดุลจึงพลาดความเอนเอียงระหว่างทางได้? | Describes a length in the middle of a group with substantial bias |

Afterward ask, “Which example helped you most, and where did you get stuck?” or “ตัวอย่างใดช่วยให้เข้าใจมากที่สุด และติดขัดตรงไหน?” Separate mathematical misunderstandings, translation issues, and navigation issues in the review notes. Record the article version and sample size. Prioritize repeated obstacles, revise both languages if needed, and try the revised checkpoint with a new reader.

## Observation sheet

Use one copy per reader. Start all readers from the same site version. For each task, choose **independent**, **with a hint**, **after the solution**, or **unanswered**. Summarize what the reader did or said before providing a hint.

- Anonymous reader code, language and device
- Site revision and session date

| Task | Outcome | What the reader tried or said | Page, wording or control that caused difficulty |
|---|---|---|---|
| Find the starting point | | | |
| Count overlapping windows | | | |
| Translate a block to an interval | | | |
| Distinguish proof from evidence | | | |
| Reason about every prefix | | | |

After reviewing all sheets, record how many readers completed each task independently and the total who attempted it. Link any resulting article or interface revision from [LOGS.md](LOGS.md).

## Terminology decisions for review

| English | Thai used in the site |
|---|---|
| Simply normal | ปกติอย่างง่าย |
| Absolutely normal | ปกติสัมบูรณ์ |
| Block | กลุ่มเลข |
| Fractional part | ส่วนเศษ |
| Equidistributed | กระจายสม่ำเสมอ |
| Prefix | ช่วงนำหน้า |
| Empirical distribution | การแจกแจงเชิงประจักษ์ |

## Live Pages check

1. Build the same revision locally and run `python3 learning/check_jekyll.py --site-url "<published-site-url>" --baseurl "<project-path-or-empty>"`. Use the same Jekyll `--baseurl` at build and check time, and the full project URL if the site is served under a subpath; see [build instructions](README.md#build-and-preview). The command compares every public page, stylesheet and JavaScript file with the local build.
2. Open the published root and Thai homepage. Reload one English and one Thai article directly by URL. Check the illustrations, checkpoint disclosure and counterpart links.
3. Run the digit lab in both languages using `000`, base 2 and block length 2. Expect two complete starts and two hits for `00`.
4. Record the deployed URL, workflow run, revision and outcome in [LOGS.md](LOGS.md).
