# Field Operations Implementation Plan

Build the agreed Flutter workflow on the existing Clean Architecture foundation. Firebase Auth identifies a demo session by UID. Firestore stores shared interventions and queues offline writes. Future administrative permissions belong to protected Firebase claims and rules. The mobile role selector controls the presentation mode.

1. Add Firebase providers and anonymous session restoration. Support the dedicated local demo project and public Firebase options supplied per build. Check configuration with Dart tests and run the existing app smoke tests. Commit the Firebase foundation.
2. Model intervention status and synchronization state. Read Firestore snapshots with metadata changes, record the validating UID and operation ID, and expose pending and failed attempts. Write restrictive Firestore rules and seed reproducible demonstration data. Verify an authenticated client can complete a demo intervention and cannot modify its assignment or coordinates. Commit the intervention workflow.
3. Build the technician list, map, and details, plus the manager dashboard and map. Derive the completion rate and status breakdown from the same stream. Verify role switching, queued validation feedback, and the dashboard on both platform shells. Commit the mobile experience.
4. Run format, analysis, unit and widget tests, and the emulator scenario with separate technician and manager clients. Document setup, visibility of pending writes, and the two-device demo. Publish the verified history.
