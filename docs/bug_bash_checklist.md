# PetNet — Bug Bash Checklist (Section 8.2)

End-to-end verification scenario for **two phones** and **three accounts**, run on **Days 5, 9, and 10**.

---

## Pre-Flight List

- [ ] **Devices:** Two physical Android phones (or one phone + one Android emulator).
- [ ] **Release/test build:** Same APK installed on both devices (signed release candidate on Day 9 / final signed APK on Day 10).
- [ ] **Three accounts ready:**
  - Owner **O** (Phone 1)
  - Adopter **D** (Phone 2)
  - Shelter **S** (Phone 1 later, or Phone 2 after Step 3)
- [ ] **Throwaway account:** Extra account prepared specifically for the delete-account step (Step 15) — or confirm O can be deleted last.
- [ ] **Firebase Console open** (Authentication, Firestore Database, and Rules Playground tabs ready).
- [ ] **Airplane mode** tested and reachable on both devices (Step 14).
- [ ] **Three languages** ready to switch and inspect: English (`en`), French (`fr`), and Arabic (`ar` RTL) (Step 13).

---

## End-to-End Scenario (15 Steps)

| Step | Expected result | Phone | Result | Defect id | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1. Create accounts: owner O (phone 1), adopter D (phone 2), shelter S (phone 1 later) | Three users in Authentication and Firestore, each with a public and a private document | Phone 1 & Phone 2 | | | |
| 2. O posts "Bella" with 3 photos | D sees Bella with her thumbnail in the list; the full photos load on the details page | Phone 1 → Phone 2 | | | |
| 3. D saves Bella, signs out, S signs in on phone 2 | S sees no saved animals | Phone 2 | | | |
| 4. D sends an adoption request for Bella | O receives a notification and sees it in Received | Phone 2 → Phone 1 | | | |
| 5. D tries a second request for Bella | Refused with a clear message | Phone 2 | | | |
| 6. O accepts | D receives a notification, "My requests" shows Accepted, D can open the chat | Phone 1 → Phone 2 | | | |
| 7. D and O exchange messages | Real time, unread counters, history after a restart | Phone 1 & Phone 2 | | | |
| 8. O marks Bella adopted | She leaves search on D's phone, counters change, the slot is free, D (a requester) gets "adopted" | Phone 1 → Phone 2 | | | |
| 9. O deletes another animal while D's app is closed, then D opens the app | The animal is gone from D's list (soft delete synced) | Phone 1 → Phone 2 | | | |
| 10. O posts until 5 active listings, then a 6th | Limit message appears | Phone 1 | | | |
| 11. S posts 2 animals, a 3rd is blocked; S subscribes with a receipt; admin approves in the console; later set `planUntil` to a past date | Phone shows Plus without restart and the 3rd animal posts; after the date passes the limit is back and existing listings stay | Phone 1 + Console | | | |
| 12. In the Rules Playground and from the app: D reads O's private document, D sets `verified` or `plan` on their own document | Both refused | Console + Phone 2 | | | |
| 13. Switch to Arabic, then French. Check Welcome | Right-to-left layout, no English text, no overflow, three language cards | Phone 1 or Phone 2 | | | |
| 14. Airplane mode, then restart the app | Offline banner, cached lists, no crash | Phone 1 or Phone 2 | | | |
| 15. D reports a listing; O deletes the account | Report in the console; O's data gone; D no longer sees Bella | Phone 2 & Phone 1 + Console | | | |

---

## Defects Table Template

| Id | Step | What happened | Expected | Owner (A or B) | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| D-01 | | | | | Open |
| D-02 | | | | | Open |
| D-03 | | | | | Open |
| D-04 | | | | | Open |
| D-05 | | | | | Open |

---

## Regression After the Fixes (Steps 1–8)

Re-run Steps 1 to 8 on the rebuilt APK after fixing defects above.

| Step | Expected result | Phone | Result | Defect id | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1. Create accounts: owner O (phone 1), adopter D (phone 2), shelter S (phone 1 later) | Three users in Authentication and Firestore, each with a public and a private document | Phone 1 & Phone 2 | | | |
| 2. O posts "Bella" with 3 photos | D sees Bella with her thumbnail in the list; the full photos load on the details page | Phone 1 → Phone 2 | | | |
| 3. D saves Bella, signs out, S signs in on phone 2 | S sees no saved animals | Phone 2 | | | |
| 4. D sends an adoption request for Bella | O receives a notification and sees it in Received | Phone 2 → Phone 1 | | | |
| 5. D tries a second request for Bella | Refused with a clear message | Phone 2 | | | |
| 6. O accepts | D receives a notification, "My requests" shows Accepted, D can open the chat | Phone 1 → Phone 2 | | | |
| 7. D and O exchange messages | Real time, unread counters, history after a restart | Phone 1 & Phone 2 | | | |
| 8. O marks Bella adopted | She leaves search on D's phone, counters change, the slot is free, D (a requester) gets "adopted" | Phone 1 → Phone 2 | | | |
