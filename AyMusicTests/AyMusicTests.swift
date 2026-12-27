//
//  AyMusicTests.swift
//  AyMusicTests
//
//  Created by Shiyukine on 8/10/25.
//

import Testing
@testable import AyMusic

struct AyMusicTests {

    @Test func example() async throws {
        // Write your test here and use APIs like `#expect(...)` to check expected conditions.
    }

    @Test func parsesDebugEnv() {
        let env = DebugEnv.parse("""
        # comment
        CUSTOM_SERV_URL=https://192.168.0.33/?a=b#c

          SPACED = value \r
        QUOTED="with spaces"
        EMPTY=
        not a variable
        =no key
        """)
        #expect(env == [
            "CUSTOM_SERV_URL": "https://192.168.0.33/?a=b#c",
            "SPACED": "value",
            "QUOTED": "with spaces",
            "EMPTY": "",
        ])
    }

}
